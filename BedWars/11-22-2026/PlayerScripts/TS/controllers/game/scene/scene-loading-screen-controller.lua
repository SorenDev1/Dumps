-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local SceneLoadingScreen = RuntimeLib.import(script, script.Parent, "ui", "scene-loading-screen").SceneLoadingScreen
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "SceneLoadingScreenController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 23
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 27
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "SceneLoadingScreenController"
end

function self.KnitStart(p2) -- line: 31
    -- upvalues: KnitController (copy), default2 (copy)
    KnitController.KnitStart(p2)
    default2.Client:Get("DisplayLoadingScreen"):Connect(function(p3) -- line: 33
        -- upvalues: p2 (copy)
        p2:displayLoadingScreen(p3.sceneKey, p3.loadingScreen)
    end)
    default2.Client:Get("RemoveLoadingScreen"):Connect(function() -- line: 36
        -- upvalues: p2 (copy)
        p2:removeLoadingScreen()
    end)
end

function self.displayLoadingScreen(p4, p5, p6) -- line: 40
    -- upvalues: default (copy), src (copy), Players (copy), ClientSyncEvents (copy), SceneLoadingScreen (copy)
    local activeLoadingScreen = p4.activeLoadingScreen

    if activeLoadingScreen ~= nil then
        activeLoadingScreen = activeLoadingScreen.sceneKey
    end

    if activeLoadingScreen ~= p5 then
        local v3 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

        if v3 then
            local v4 = os.time()
            local t4 = {
                sceneKey = p5
            }
            local t5 = {}

            for v5, v6 in p6 do
                t5[v5] = v6
            end

            t4.tree = src.mount(src.createElement(SceneLoadingScreen, t5), v3)
            t4.props = p6
            t4.time = v4
            p4.activeLoadingScreen = t4

            local MaxDisplayTime = p6.MaxDisplayTime

            if MaxDisplayTime == nil then
                MaxDisplayTime = 15
            end

            if MaxDisplayTime ~= 0 and MaxDisplayTime == MaxDisplayTime and MaxDisplayTime then
                task.delay(MaxDisplayTime, function() -- line: 73
                    -- upvalues: p4 (copy), v4 (copy)
                    local activeLoadingScreen = p4.activeLoadingScreen

                    if activeLoadingScreen ~= nil then
                        activeLoadingScreen = activeLoadingScreen.time
                    end

                    if activeLoadingScreen ~= v4 then
                        return nil
                    end

                    p4:removeLoadingScreen()
                end)
            end

            ClientSyncEvents.SceneLoadingScreenStart:fire({
                props = p4.activeLoadingScreen.props,
                time = p4.activeLoadingScreen.time
            }, p4.activeLoadingScreen.sceneKey)

            return
        end

        default.Warn("SceneLoadingScreenController: \"PlayerGui\" did not appear under " .. Players.LocalPlayer:GetFullName())
    end

    return nil
end

function self.removeLoadingScreen(p7) -- line: 89
    -- upvalues: src (copy), ClientSyncEvents (copy)
    if not p7.activeLoadingScreen then
        return nil
    end

    local MinDisplayTime = p7.activeLoadingScreen.props.MinDisplayTime

    if MinDisplayTime == nil then
        MinDisplayTime = 6
    end

    if MinDisplayTime ~= 0 and MinDisplayTime == MinDisplayTime and MinDisplayTime then
        local v7 = os.time() - p7.activeLoadingScreen.time

        if v7 < MinDisplayTime then
            task.delay(v7 + 0.1, function() -- line: 102
                -- upvalues: p7 (copy)
                p7:removeLoadingScreen()
            end)

            return nil
        end
    end

    local v8 = ClientSyncEvents.SceneLoadingScreenEnd:fire({
        props = p7.activeLoadingScreen.props,
        time = p7.activeLoadingScreen.time
    }, p7.activeLoadingScreen.sceneKey)

    task.delay(v8.endAnimationSec, function() -- line: 113
        -- upvalues: p7 (copy), src (copy)
        if not p7.activeLoadingScreen then
            return nil
        end

        src.unmount(p7.activeLoadingScreen.tree)
        p7.activeLoadingScreen = nil
    end)
end

KnitClient.CreateController(self.new())

return nil
