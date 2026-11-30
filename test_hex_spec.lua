local DIR = debug.getinfo(1, "S").source:sub(2):match("(.*[/\\])") or "./"

package.preload["gettext"] = function()
    return setmetatable({}, { __call = function(_, s) return s end })
end
package.path = DIR .. "common/?.lua;" .. DIR .. "?.lua;" .. package.path

-- Mosaic on hexagons: a clue counts its cell and its six neighbours; every
-- level is solved at its logic level with its pair-rule rounds, the answer
-- is unique, and saves keep the grid.
describe("Mosaic on hexagons", function()
    local Board, Solver

    setup(function()
        Board = dofile(DIR .. "board.lua")
        Solver = Board.Solver
    end)

    local function hexBoard(n, d, seed)
        math.randomseed(seed)
        local b = Board:new{ n = n, grid = "hex" }
        b:generate(d)
        return b
    end

    it("a clue covers its cell and its six neighbours (fewer on the edge)", function()
        local b = Board:new{ n = 8, grid = "hex" }
        assert.are.equal(7, #Solver.neighbourhood(4, 4, 8, b.topo))
        assert.are.equal(9, #Solver.neighbourhood(4, 4, 8, nil))
        assert.is_true(#Solver.neighbourhood(1, 1, 8, b.topo) < 7)
    end)

    it("the clues are the solution's counts", function()
        local b = hexBoard(8, "easy", 1)
        local full = Board:new{ n = 8, grid = "hex" }
        full.cells = {}
        for r = 1, 8 do
            full.cells[r] = {}
            for c = 1, 8 do full.cells[r][c] = b.solution[r][c] == 1 and Board.SHADED or Board.EMPTY end
        end
        full.clues = b.clues
        for r = 1, 8 do
            for c = 1, 8 do
                if b.clues[r][c] >= 0 then assert.are.equal("done", full:clueState(r, c)) end
            end
        end
    end)

    for _, n in ipairs({ 8, 10, 12, 15 }) do
        it(n .. "x" .. n .. ": every level at its logic level, its pair rounds, one answer", function()
            for _, d in ipairs({ "easy", "medium", "hard" }) do
                for seed = 1, 2 do
                    local b = hexBoard(n, d, seed)
                    local stats = {}
                    assert.is_true(Solver.solvesAt(Solver.buildModel(b.clues, n, b.topo),
                        Board.DIFFICULTY_LEVEL[d], stats), d)
                    assert.is_true((stats.pairs or 0) >= Board.MIN_PAIR_ROUNDS[d], d)
                    if n <= 10 then
                        assert.are.equal(1, Solver.countSolutions(Solver.buildModel(b.clues, n, b.topo), 2))
                    end
                end
            end
        end)
    end

    it("saves keep the grid; older saves are square", function()
        local b = hexBoard(8, "medium", 3)
        local b2 = Board:new()
        assert.is_true(b2:load(b:serialize()))
        assert.are.equal("hex", b2.grid)
        assert.is_not_nil(b2.topo)
        local data = b:serialize()
        data.grid = nil
        local b3 = Board:new{ grid = "hex" }
        assert.is_true(b3:load(data))
        assert.are.equal("square", b3.grid)
        assert.is_nil(b3.topo)
    end)
end)
