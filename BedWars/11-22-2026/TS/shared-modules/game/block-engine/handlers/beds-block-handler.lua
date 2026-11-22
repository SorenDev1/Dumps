-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out")
local BlockEngine, PrefabBlockHandler = out.BlockEngine, out.PrefabBlockHandler
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local snapBlockRotation = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-util").snapBlockRotation
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "BedBlockHandler"
    end,
    __index = PrefabBlockHandler
})

self.__index = self

function self.new(...) -- line: 18
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 22
    -- upvalues: PrefabBlockHandler (copy)
    PrefabBlockHandler.constructor(p1, ...)
end

function self.place(p2, p3, p4, p5) -- line: 25
    -- upvalues: PrefabBlockHandler (copy), ColorUtil (copy)
    local v3 = PrefabBlockHandler.place(p2, p3, p4, p5)
    local Bed = v3:FindFirstChild("Bed")

    if Bed then
        Bed.Color = ColorUtil.hexColor(p4)
    end

    local Blanket = v3:FindFirstChild("Blanket")

    if Blanket then
        Blanket.Color = ColorUtil.brighten(ColorUtil.hexColor(p4), 0.2)
    end

    local Bed2 = v3:FindFirstChild("Bed")

    if Bed2 ~= nil then
        Bed2 = Bed2:FindFirstChildOfClass("SurfaceAppearance")
    end

    if Bed2 then
        Bed2.Color = ColorUtil.hexColor(p4)
    end

    local Carpet = v3:FindFirstChild("Carpet")

    if Carpet then
        Carpet.Color = ColorUtil.hexColor(p4)
    end

    return v3
end

function self.getContainedPositions(_, p7) -- line: 49
    -- upvalues: BlockEngine (copy), snapBlockRotation (copy)
    if not p7 then
        return {}
    end

    local Position = p7.Position
    local v5 = snapBlockRotation((math.deg((select(2, p7.CFrame:ToOrientation())))))
    local v6 = Vector3.new(0)

    if v5 == 0 or v5 == 360 then
        v6 = Vector3.new(0, 0, 1)
    elseif v5 == 270 then
        v6 = Vector3.new(-1, 0, 0)
    elseif v5 == 180 then
        v6 = Vector3.new(0, 0, -1)
    elseif v5 == 90 then
        v6 = Vector3.new(1, 0, 0)
    end

    local v7 = BlockEngine:getBlockPosition(Position)

    return {
        v7,
        v7 + v6
    }
end

return {
    BedBlockHandler = self
}
