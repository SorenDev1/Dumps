-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out")
local default, Logger = out.default, out.Logger
local SceneManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "live-event", "live-event-system").SceneManager
local pirateBuildupScene = RuntimeLib.import(script, script.Parent).pirateBuildupScene

return function(_) -- line: 8
    -- upvalues: default (copy), Logger (copy), SceneManager (copy), pirateBuildupScene (copy)
    default.SetLogger(Logger:configure():WriteTo(default.RobloxOutput()):Create())

    local v1 = SceneManager.new()

    v1:loadScene(pirateBuildupScene)

    local v2 = v1:begin()

    return function() -- line: 13
        -- upvalues: v1 (copy), v2 (copy)
        v1:cleanAllState()
        v2:DoCleaning()
    end
end
