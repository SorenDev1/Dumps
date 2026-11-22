-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out")
local default, Logger = out.default, out.Logger
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local pirateScene = RuntimeLib.import(script, script.Parent).pirateScene
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "live-event", "live-event-system")
local SceneManager, TimeConfig = v1.SceneManager, v1.TimeConfig
local pirateBuildupScene = RuntimeLib.import(script, script.Parent.Parent, "pirate-buildup-scene").pirateBuildupScene

return function(_) -- line: 12
    -- upvalues: default (copy), Logger (copy), RunService (copy), pirateScene (copy), SceneManager (copy), TimeConfig (copy), pirateBuildupScene (copy)
    default.SetLogger(Logger:configure():WriteTo(default.RobloxOutput()):Create())
    task.spawn(function() -- line: 14
        -- upvalues: RunService (copy)
        RunService:Run()
    end)

    local v2 = DateTime.fromUnixTimestamp(DateTime.now().UnixTimestamp + 2)
    local v3 = SceneManager.new()

    pirateBuildupScene:overrideTimeConfig(TimeConfig.betweenDates({
        startDate = DateTime.now(),
        endDate = v2
    }))
    pirateScene:overrideTimeConfig(TimeConfig.startDateAndLength({
        length = 145,
        startDate = v2
    }))
    v3:loadChainedScenes(pirateBuildupScene, pirateScene)

    local v4 = v3:begin()

    return function() -- line: 29
        -- upvalues: v3 (copy), v4 (copy), RunService (copy)
        v3:cleanAllState()
        v4:DoCleaning()
        task.spawn(function() -- line: 32
            -- upvalues: RunService (copy)
            RunService:Stop()
        end)
    end
end
