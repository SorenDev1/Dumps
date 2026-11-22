-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local MurderGameRole = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "murderer", "murder-game-roles").MurderGameRole
local MurdererRoleReveal = RuntimeLib.import(script, script.Parent, "murderer-role-reveal").MurdererRoleReveal

return function(p1) -- line: 6
    -- upvalues: src (copy), MurderGameRole (copy), MurdererRoleReveal (copy)
    local v1 = src.mount(src.createElement(MurdererRoleReveal, {
        Role = MurderGameRole.MURDERER
    }), p1)

    return function() -- line: 10
        -- upvalues: v1 (copy), src (copy)
        return src.unmount(v1)
    end
end
