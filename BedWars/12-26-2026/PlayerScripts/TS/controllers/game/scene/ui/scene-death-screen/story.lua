-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local SceneDeathScreen = RuntimeLib.import(script, script.Parent, "scene-death-screen").SceneDeathScreen

return function(p1) -- line: 5
    -- upvalues: src (copy), SceneDeathScreen (copy)
    local v1 = src.mount(src.createElement(SceneDeathScreen, {
        hints = { "Don't Fall!", "Be hasty. The fog will catch up to you" }
    }), p1)

    return function() -- line: 9
        -- upvalues: v1 (copy), src (copy)
        return src.unmount(v1)
    end
end
