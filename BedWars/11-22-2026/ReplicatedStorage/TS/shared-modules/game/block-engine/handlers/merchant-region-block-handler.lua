-- https://lua.expert

local out = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out")
local BlockEngine, PrefabBlockHandler = out.BlockEngine, out.PrefabBlockHandler
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 15
        return "MerchantRegionBlockHandler"
    end,
    __index = PrefabBlockHandler
})

self.__index = self

function self.new(...) -- line: 21
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 25
    -- upvalues: PrefabBlockHandler (copy)
    PrefabBlockHandler.constructor(p1, ...)
end

function self.getPlacementPositions(_, p3, _) -- line: 28
    local t4 = {}
    local n1 = 0
    local v3 = false

    while true do
        if v3 then
            n1 += 1
        else
            v3 = true
        end

        if n1 < 7 then
            local n2 = 0
            local v4 = false

            while true do
                if v4 then
                    n2 += 1
                else
                    v4 = true
                end

                if n2 < 5 then
                    local n3 = 0
                    local v5 = false

                    while true do
                        if v5 then
                            n3 += 1
                        else
                            v5 = true
                        end

                        if n3 < 8 then
                            table.insert(t4, p3 + Vector3.new(n1, n2, n3))
                            continue
                        end

                        break
                    end

                    continue
                end

                break
            end

            continue
        end

        break
    end

    return t4
end

function self.getContainedPositions(_, p6) -- line: 78
    -- upvalues: BlockEngine (copy)
    local v7 = BlockEngine:getBlockPosition(p6.Position)
    local t5 = {}
    local n4 = 0
    local v8 = false

    while true do
        if v8 then
            n4 += 1
        else
            v8 = true
        end

        if n4 < 7 then
            local n5 = 0
            local v9 = false

            while true do
                if v9 then
                    n5 += 1
                else
                    v9 = true
                end

                if n5 < 5 then
                    local n6 = 0
                    local v10 = false

                    while true do
                        if v10 then
                            n6 += 1
                        else
                            v10 = true
                        end

                        if n6 < 8 then
                            table.insert(t5, v7 + Vector3.new(n4, n5, n6))
                            continue
                        end

                        break
                    end

                    continue
                end

                break
            end

            continue
        end

        break
    end

    return t5
end

return {
    MerchantRegionBlockHandler = self
}
