-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local GameQueryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").GameQueryUtil
local CollectionService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").CollectionService
local t1 = {}

local function getBottomPosition(p1) -- line: 15
    local PrimaryPart = p1.PrimaryPart

    if not PrimaryPart then
        return nil
    end

    local Humanoid = p1:FindFirstChildWhichIsA("Humanoid")

    if Humanoid ~= nil then
        Humanoid = Humanoid.HipHeight
    end

    if Humanoid == nil then
        Humanoid = 0
    end

    return PrimaryPart.Position + Vector3.new(0, -(Humanoid + PrimaryPart.Size.Y / 2), 0)
end

local function getHeight(p2) -- line: 33
    local Humanoid = p2:FindFirstChildWhichIsA("Humanoid")

    if Humanoid ~= nil then
        Humanoid = Humanoid:FindFirstChild("BodyHeightScale")
    end

    if Humanoid ~= nil then
        Humanoid = Humanoid.Value
    end

    if Humanoid == nil then
        Humanoid = 1
    end

    return 5 * Humanoid * p2:GetScale()
end

local function isLineSegmentBlocked(p3, p4, p5) -- line: 50
    -- upvalues: GameQueryUtil (copy)
    return GameQueryUtil:raycast(p3, p4 - p3, p5) ~= nil or GameQueryUtil:raycast(p4, p3 - p4, p5) ~= nil
end

function t1.canSee(p6, p7, p8) -- line: 66
    -- upvalues: GameQueryUtil (copy), CollectionService (copy)
    local v2 = if p8 == nil then {} else p8
    local PrimaryPart = p6.PrimaryPart
    local v3

    if PrimaryPart then
        local Humanoid = p6:FindFirstChildWhichIsA("Humanoid")

        if Humanoid ~= nil then
            Humanoid = Humanoid.HipHeight
        end

        if Humanoid == nil then
            Humanoid = 0
        end

        v3 = PrimaryPart.Position + Vector3.new(0, -(Humanoid + PrimaryPart.Size.Y / 2), 0)
    end

    local PrimaryPart2 = p7.PrimaryPart
    local v5

    if PrimaryPart2 then
        local Humanoid = p7:FindFirstChildWhichIsA("Humanoid")

        if Humanoid ~= nil then
            Humanoid = Humanoid.HipHeight
        end

        if Humanoid == nil then
            Humanoid = 0
        end

        v5 = PrimaryPart2.Position + Vector3.new(0, -(Humanoid + PrimaryPart2.Size.Y / 2), 0)
    end

    if not (v3 and v5) then
        return false
    end

    local Humanoid = p6:FindFirstChildWhichIsA("Humanoid")

    if Humanoid ~= nil then
        Humanoid = Humanoid:FindFirstChild("BodyHeightScale")
    end

    if Humanoid ~= nil then
        Humanoid = Humanoid.Value
    end

    if Humanoid == nil then
        Humanoid = 1
    end

    local v8 = v3 + Vector3.new(0, 5 * Humanoid * p6:GetScale(), 0)
    local Humanoid2 = p7:FindFirstChildWhichIsA("Humanoid")

    if Humanoid2 ~= nil then
        Humanoid2 = Humanoid2:FindFirstChild("BodyHeightScale")
    end

    if Humanoid2 ~= nil then
        Humanoid2 = Humanoid2.Value
    end

    if Humanoid2 == nil then
        Humanoid2 = 1
    end

    local v10 = v5 + Vector3.new(0, 5 * Humanoid2 * p7:GetScale(), 0)
    local v11 = RaycastParams.new()

    v11.FilterType = Enum.RaycastFilterType.Exclude

    local t2 = {
        p6,
        p7
    }
    local v12 = #t2
    local v13 = #v2

    table.move(v2, 1, v13, v12 + 1, t2)

    local v14 = v12 + v13
    local DontBlockSwordRaycast = CollectionService:GetTagged("DontBlockSwordRaycast")

    table.move(DontBlockSwordRaycast, 1, #DontBlockSwordRaycast, v14 + 1, t2)
    v11.FilterDescendantsInstances = t2

    local v15 = not (GameQueryUtil:raycast(v3, v5 - v3, v11) ~= nil or GameQueryUtil:raycast(v5, v3 - v5, v11) ~= nil)

    if v15 then
        return v15
    end

    local v16 = not (GameQueryUtil:raycast(v8, v10 - v8, v11) ~= nil or GameQueryUtil:raycast(v10, v8 - v10, v11) ~= nil)

    if v16 then
        return v16
    end

    local v17 = (v3 + v8) / 2
    local v18 = (v5 + v10) / 2

    return not (GameQueryUtil:raycast(v17, v18 - v17, v11) ~= nil or GameQueryUtil:raycast(v18, v17 - v18, v11) ~= nil)
end

return {
    GargoyleLineOfSight = t1
}
