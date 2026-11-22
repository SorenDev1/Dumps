-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local GargoyleStatueBlockHandler = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-modules", "game", "block-engine", "handlers", "gargoyle-statue-block-handler").GargoyleStatueBlockHandler
local t1 = {}

function t1.getPositions(p1, p2, p3) -- line: 10
    -- upvalues: RuntimeLib (copy), BlockEngine (copy), GargoyleStatueBlockHandler (copy)
    local v1 = BlockEngine:getHandlerRegistry():getHandler(p1)

    if RuntimeLib.instanceof(v1, GargoyleStatueBlockHandler) then
        return v1:getFootprint(p2, p3)
    end

    return { p2 }
end

function t1.getPlayerPlacementRotation(p4, p5) -- line: 23
    -- upvalues: BlockEngine (copy)
    if not p5 then
        return 0
    end

    local v2 = BlockEngine:snapPosition(p4)
    local v3 = BlockEngine:getBlockPosition(p5:GetPivot().Position)

    if v2 == v3 then
        return 0
    end

    local _, v4 = CFrame.new(v2, v3):ToOrientation()

    return BlockEngine:snapBlockRotation((math.deg(v4)))
end

function t1.isFree(p6) -- line: 37
    -- upvalues: BlockEngine (copy)
    local v5 = BlockEngine:getStore()

    for _, v6 in p6 do
        local v7 = v5:getBlockAt(v6)

        if v7 and v7:GetAttribute("CanReplace") ~= true then
            return false
        end
    end

    return true
end

return {
    GargoyleStatueFootprint = t1
}
