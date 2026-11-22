-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local SceneDeathScreen = RuntimeLib.import(script, script.Parent, "ui", "scene-death-screen").SceneDeathScreen
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "SceneDeathScreenController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 20
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 24
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "SceneDeathScreenController"
end

function self.KnitStart(p2) -- line: 28
    -- upvalues: default (copy), src (copy), Players (copy), KnitController (copy), default2 (copy), SceneDeathScreen (copy)
    KnitController.KnitStart(p2)
    default2.Client:Get("DisplayDeathScreen"):Connect(function(p3) -- line: 30
        -- upvalues: p2 (copy), default (copy), src (copy), Players (copy), SceneDeathScreen (copy)
        local v3 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

        if not v3 then
            default.Warn("SceneDeathScreenController: \"PlayerGui\" did not appear under " .. Players.LocalPlayer:GetFullName())

            return nil
        end

        local t4 = {}
        local t5 = {}

        for v4, v5 in p3.deathScreen do
            t5[v4] = v5
        end

        t4.tree = src.mount(src.createElement(SceneDeathScreen, t5), v3)
        t4.props = p3.deathScreen
        t4.time = os.time()
        p2.activeDeathScreen = t4
    end)
end

function self.unmountActiveDeathScreen(p4) -- line: 49
    -- upvalues: src (copy)
    local activeDeathScreen = p4.activeDeathScreen

    if activeDeathScreen ~= nil then
        activeDeathScreen = activeDeathScreen.tree
    end

    if activeDeathScreen then
        src.unmount(activeDeathScreen)
    end
end

KnitClient.CreateController(self.new())

return nil
