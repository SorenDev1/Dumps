-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local FinalKillPopup = RuntimeLib.import(script, script.Parent, "ui", "final-kill-popup").FinalKillPopup
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "FinalKillPopupController"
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
    p1.Name = "FinalKillPopupController"
end

function self.KnitStart(p2) -- line: 28
    -- upvalues: KnitClient (copy), Players (copy), KnitController (copy), default2 (copy)
    KnitController.KnitStart(p2)
    default2.Client:OnEvent("PlayerEliminated", function(p3, p4) -- line: 30
        -- upvalues: p2 (copy), KnitClient (copy), Players (copy)
        if KnitClient.Controllers.MatchController:getCustomMatchConfig() ~= nil or p3 ~= Players.LocalPlayer.UserId then
            return nil
        end

        if p4 == false then
            p2:showPopup()
            task.delay(20, function() -- line: 40
                -- upvalues: p2 (copy)
                p2:hidePopup()
            end)
        end
    end)
    default2.Client:OnEvent("PerformanceFinalized", function(p5) -- line: 45
        -- upvalues: p2 (copy), Players (copy)
        if p5 ~= Players.LocalPlayer.UserId then
            return nil
        end

        p2:hidePopup()
    end)
end

function self.showPopup(p6) -- line: 52
    -- upvalues: default (copy), src (copy), Players (copy), FinalKillPopup (copy)
    print("SHOWING FINAL KILL POPUP FOR PLAYER", Players.LocalPlayer.Name)

    local v3 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

    if not v3 then
        default.Warn("FinalKillPopupController: \"PlayerGui\" did not appear under " .. Players.LocalPlayer:GetFullName())

        return nil
    end

    p6.menuTree = src.mount(src.createElement(FinalKillPopup), v3, "FinalKillPopup")
end

function self.hidePopup(p7) -- line: 61
    -- upvalues: src (copy)
    if p7.menuTree then
        src.unmount(p7.menuTree)
    end
end

KnitClient.CreateController(self.new())

return nil
