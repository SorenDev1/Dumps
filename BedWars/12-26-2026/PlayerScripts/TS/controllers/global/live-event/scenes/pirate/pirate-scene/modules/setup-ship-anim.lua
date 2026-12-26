-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil

return {
    setupShipAnim = RuntimeLib.async(function(p1) -- line: 6
        -- upvalues: default (copy), AnimationType (copy), GameAnimationUtil (copy)
        local v1 = p1.AnimationController:WaitForChild("Animator", 5)

        if if v1 == nil then v1 else v1:IsA("Animator") then
            local track = v1:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.PIRATE_SHIP_FLY))

            track:Play()
            track:AdjustSpeed(0.3)

            return track
        end

        default.Warn("[setupShipAnim] Animator was not available for " .. p1.Name .. " after 5 seconds.")

        return nil
    end)
}
