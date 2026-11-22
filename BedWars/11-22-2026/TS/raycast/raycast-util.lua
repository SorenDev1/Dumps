-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local GameQueryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").GameQueryUtil
local CollectionService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").CollectionService
local t1 = {}

function t1.isUnblocked(p1, p2) -- line: 9
    -- upvalues: GameQueryUtil (copy), CollectionService (copy)
    local function getBottomPosition(p3) -- line: 10
        if not p3.PrimaryPart then
            return nil
        end

        local Humanoid = p3:FindFirstChildWhichIsA("Humanoid")
        local v1 = if Humanoid then Humanoid.HipHeight else 0

        return p3.PrimaryPart.Position + Vector3.new(0, -1 * (v1 + p3.PrimaryPart.Size.Y / 2), 0)
    end

    if not p1 then
        return false
    end

    local v3

    if p1.PrimaryPart then
        local Humanoid = p1:FindFirstChildWhichIsA("Humanoid")
        local v4 = if Humanoid then Humanoid.HipHeight else 0

        v3 = p1.PrimaryPart.Position + Vector3.new(0, -1 * (v4 + p1.PrimaryPart.Size.Y / 2), 0)
    end

    local v6 = p2:getInstance()
    local v7

    if v6.PrimaryPart then
        local Humanoid = v6:FindFirstChildWhichIsA("Humanoid")
        local v8 = if Humanoid then Humanoid.HipHeight else 0

        v7 = v6.PrimaryPart.Position + Vector3.new(0, -1 * (v8 + v6.PrimaryPart.Size.Y / 2), 0)
    end

    if not (v3 and v7) then
        return false
    end

    local v10 = v3 + Vector3.new(0, 5, 0)
    local v11 = v7 + Vector3.new(0, 5, 0)
    local v12 = v10 - Vector3.new(0, 2.5, 0)
    local _ = v11 - Vector3.new(0, 2.5, 0)
    local v13 = RaycastParams.new()

    v13.FilterType = Enum.RaycastFilterType.Exclude

    local t2 = {}
    local v14 = #t2
    local entity = CollectionService:GetTagged("entity")
    local v15 = #entity

    table.move(entity, 1, v15, v14 + 1, t2)

    local v16 = v14 + v15
    local DontBlockAbilityRaycast = CollectionService:GetTagged("DontBlockAbilityRaycast")

    table.move(DontBlockAbilityRaycast, 1, #DontBlockAbilityRaycast, v16 + 1, t2)
    v13.FilterDescendantsInstances = t2

    local v17 = GameQueryUtil:raycast(v11, v10 - v11, v13)
    local v18 = GameQueryUtil:raycast(v7, v10 - v7, v13)
    local v19 = GameQueryUtil:raycast(v11, v12 - v11, v13)
    local v20 = GameQueryUtil:raycast(v7, v12 - v7, v13)

    if v17 ~= nil then
        v17 = v17.Instance
    end

    local v21

    if v17 then
        local v22 = if v18 == nil then v18 else v18.Instance

        if v22 then
            local v23 = if v19 == nil then v19 else v19.Instance

            v21 = v23 and (if v20 ~= nil then v20.Instance else v20)
        else
            v21 = v22
        end
    else
        v21 = v17
    end

    return not v21
end

return {
    RaycastUtil = t1
}
