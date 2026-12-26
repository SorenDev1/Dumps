-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local StatusEffectHudListScreen = RuntimeLib.import(script, script.Parent, "status-effect-hud-list").StatusEffectHudListScreen

return function(p1) -- line: 6
    -- upvalues: src (copy), StatusEffectType (copy), StatusEffectHudListScreen (copy)
    local v1 = src.mount(src.createElement(StatusEffectHudListScreen, {
        StatusEffects = {
            {
                expireTime = 90,
                stacks = 2,
                statusEffect = StatusEffectType.FORCEFIELD
            },
            {
                stacks = 0,
                statusEffect = StatusEffectType.ENCHANT_FIRE
            },
            {
                expireTime = 15,
                stacks = 0,
                statusEffect = StatusEffectType.GIANT
            }
        },
        Position = UDim2.fromScale(0.5, 0.1)
    }), p1)

    return function() -- line: 22
        -- upvalues: v1 (copy), src (copy)
        return src.unmount(v1)
    end
end
