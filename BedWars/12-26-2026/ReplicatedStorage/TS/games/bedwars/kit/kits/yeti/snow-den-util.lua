-- https://lua.expert

local BlockEngine = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine

local function getFeet(p1) -- line: 4
    local PrimaryPart = p1.PrimaryPart
    local Humanoid = p1:FindFirstChildOfClass("Humanoid")

    if PrimaryPart and Humanoid and not (Humanoid.Health <= 0) then
        local v1 = if Humanoid.RigType == Enum.HumanoidRigType.R6 then 2 else Humanoid.HipHeight

        return PrimaryPart.Position - Vector3.new(0, 1, 0) * (v1 + PrimaryPart.Size.Y / 2)
    end

    return nil
end

local function getSnowDenBase(p2) -- line: 16
    -- upvalues: BlockEngine (copy)
    local v2 = BlockEngine:getBlockPosition(p2 + Vector3.new(0, 0.5, 0))
    local v3 = BlockEngine:getStore():getBlockAt(v2 - Vector3.new(0, 1, 0))

    if v3 then
        local CanReplace = v3:GetAttribute("CanReplace")

        if CanReplace == 0 then
            CanReplace = false
        elseif CanReplace ~= CanReplace or CanReplace == "" then
            CanReplace = false
        end

        v3 = not CanReplace
    end

    return if v3 then v2 else nil
end

return {
    getFeet = getFeet,
    getSnowDenBase = getSnowDenBase,
    hasSnowDenGround = function(p3) -- hasSnowDenGround | line: 31
        -- upvalues: getFeet (copy), getSnowDenBase (copy)
        local v4 = getFeet(p3)
        local v5 = v4 ~= nil

        if not v5 then
            return v5
        end

        local Humanoid = p3:FindFirstChildOfClass("Humanoid")

        if Humanoid ~= nil then
            Humanoid = Humanoid.FloorMaterial
        end

        return Humanoid ~= Enum.Material.Air and getSnowDenBase(v4) ~= nil
    end
}
