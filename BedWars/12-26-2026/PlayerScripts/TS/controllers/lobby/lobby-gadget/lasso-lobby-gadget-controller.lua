-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local PlayerUtil, WatchPlayer = out.PlayerUtil, out.WatchPlayer
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local ReplicatedStorage = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").ReplicatedStorage
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local LobbyGadgetType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "lobby-gadget", "lobby-gadget-type").LobbyGadgetType
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "LassoLobbyGadgetController"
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
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "LassoLobbyGadgetController"
    p1.cowboyHatMaidMap = {}
end

function self.KnitStart(p2) -- line: 31
    -- upvalues: WatchPlayer (copy), KnitController (copy), LobbyGadgetType (copy)
    KnitController.KnitStart(p2)
    WatchPlayer(function(p3, p4) -- line: 33
        -- upvalues: p2 (copy), LobbyGadgetType (copy)
        if p3:GetAttribute("LobbyGadgetType") == LobbyGadgetType.LASSO then
            p2:equipCowboyHat(p3)
        else
            p2:unequipCowboyHat(p3)
        end

        p4:GiveTask(p3:GetAttributeChangedSignal("LobbyGadgetType"):Connect(function() -- line: 42
            -- upvalues: p3 (copy), p2 (copy), LobbyGadgetType (copy)
            if p3:GetAttribute("LobbyGadgetType") == LobbyGadgetType.LASSO then
                p2:equipCowboyHat(p3)
            else
                p2:unequipCowboyHat(p3)
            end
        end))
    end)
end

function self.equipCowboyHat(p5, p6) -- line: 52
    -- upvalues: PlayerUtil (copy), Maid (copy), ReplicatedStorage (copy), WeldUtil (copy)
    local v3 = p5.cowboyHatMaidMap[p6]

    if v3 ~= nil then
        v3:DoCleaning()
    end

    local v4 = PlayerUtil.waitForCharacter(p6)

    if not v4 then
        return nil
    end

    local v5 = Maid.new()
    local clone = ReplicatedStorage.Assets.Misc.CowboyHat:Clone()

    v5:GiveTask(clone)
    clone.Parent = v4
    WeldUtil:weldAccessory(v4, clone)
    p5.cowboyHatMaidMap[p6] = v5
end

function self.unequipCowboyHat(p7, p8) -- line: 72
    local v6 = p7.cowboyHatMaidMap[p8]

    if v6 ~= nil then
        v6:DoCleaning()
    end
end

KnitClient.CreateController(self.new())

return nil
