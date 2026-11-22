-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local ScriptProgressContainer = RuntimeLib.import(script, script.Parent, "ui", "script-progress-container").ScriptProgressContainer
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "ScriptProgressBarController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 22
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 26
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "ScriptProgressBarController"
    p1.progressBars = {}
    p1.progressGUIMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 32
    -- upvalues: KnitController (copy), default2 (copy)
    KnitController.KnitStart(p2)
    default2.Client:OnEvent("UpdateScriptProgressBar", function(p3) -- line: 34
        -- upvalues: p2 (copy)
        p2.progressBars[p3.id] = p3.progressBar
        p2:mountProgressGUI()
    end)
    default2.Client:OnEvent("RemoveScriptProgressBar", function(p4) -- line: 41
        -- upvalues: p2 (copy)
        p2.progressBars[p4.id] = nil
        p2:mountProgressGUI()
    end)
end

function self.mountProgressGUI(p5) -- line: 48
    -- upvalues: default (copy), v1 (copy), src (copy), Players (copy), ScriptProgressContainer (copy)
    p5.progressGUIMaid:DoCleaning()

    local v4 = v1.values(p5.progressBars)
    local v5 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

    if not v5 then
        default.Warn("ScriptProgressBarController: \"PlayerGui\" did not appear under " .. Players.LocalPlayer:GetFullName())

        return nil
    end

    local v6 = src.mount(src.createElement(ScriptProgressContainer, {
        progressBars = v4
    }), v5)

    p5.progressGUIMaid:GiveTask(function() -- line: 59
        -- upvalues: v6 (copy), src (copy)
        src.unmount(v6)
    end)
end

KnitClient.CreateController(self.new())

return nil
