-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ServerStorage = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").ServerStorage
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local t1 = {
    SPAWNS_ENABLED = true,
    PATH_VISUALIZER_ENABLED = false
}

function t1.setupDefaultAnimations(p1, p2) -- line: 13
    -- upvalues: ServerStorage (copy), GameAnimationUtil (copy)
    local clone = ServerStorage.Assets.Misc.AnimateServerScript:Clone()

    clone.walk.WalkAnim.AnimationId = GameAnimationUtil:getAssetId(p2.walk)
    clone.run.RunAnim.AnimationId = GameAnimationUtil:getAssetId(p2.walk)
    clone.jump.JumpAnim.AnimationId = GameAnimationUtil:getAssetId(p2.jump)
    clone.fall.FallAnim.AnimationId = GameAnimationUtil:getAssetId(p2.jump)
    clone.idle.Animation1.AnimationId = GameAnimationUtil:getAssetId(p2.idle)
    clone.idle.Animation2.AnimationId = GameAnimationUtil:getAssetId(p2.idle)

    local attack = p2.attack

    if attack ~= 0 and attack == attack and attack then
        p1:SetAttribute("AttackAnimId", GameAnimationUtil:getAssetId(p2.attack))
    end

    clone.Parent = p1

    return {
        animateScript = clone,
        enable = function() -- enable | line: 28
            -- upvalues: clone (copy)
            clone.Disabled = false
        end
    }
end

return {
    MonsterUtil = t1
}
