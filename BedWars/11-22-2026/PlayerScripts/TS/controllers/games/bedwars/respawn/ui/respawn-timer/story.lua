-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local DamageType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "damage", "damage-type").DamageType
local RespawnTimer = RuntimeLib.import(script, script.Parent, "respawn-timer").RespawnTimer

return function(p1) -- line: 6
    -- upvalues: src (copy), DamageType (copy), RespawnTimer (copy)
    local v1 = src.mount(src.createElement(RespawnTimer, {
        RespawnDuration = 5,
        DamageType = DamageType.VOID
    }), p1)

    return function() -- line: 11
        -- upvalues: v1 (copy), src (copy)
        src.unmount(v1)
    end
end
