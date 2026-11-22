-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local ItemPopUp = RuntimeLib.import(script, script.Parent, "ui", "item-pop-up").ItemPopUp
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "MysteriousBoxController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 24
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 28
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "MysteriousBoxController"
end

function self.KnitStart(p2) -- line: 32
    -- upvalues: AudioManager (copy), src (copy), default (copy), Players (copy), ClientSyncEvents (copy), KnitController (copy), ItemType (copy), default2 (copy), GameSound (copy), ItemPopUp (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.StartConsuming:connect(function(p3) -- line: 34
        -- upvalues: AudioManager (copy), ItemType (copy), GameSound (copy)
        if p3:isCancelled() then
            return nil
        end

        if p3.itemType == ItemType.MYSTERIOUS_BOX then
            AudioManager:playAudio(GameSound.GIFT_BOX_UNWRAP, {
                volumeMultiplier = 0.4
            })
        end
    end)
    ClientSyncEvents.ItemConsumed:connect(function(p4) -- line: 44
        -- upvalues: AudioManager (copy), Players (copy), ItemType (copy), GameSound (copy)
        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p4.entity:getInstance())

        if p4.itemType == ItemType.MYSTERIOUS_BOX and PlayerFromCharacter == Players.LocalPlayer then
            AudioManager:playAudio(GameSound.GIFT_BOX_OPEN, {
                volumeMultiplier = 0.4
            })
        end
    end)
    default2.Client:Get("MysteriousBoxOpen"):Connect(function(p5) -- line: 52
        -- upvalues: p2 (copy), src (copy), default (copy), Players (copy), ItemPopUp (copy)
        if p2.popUpTree then
            src.unmount(p2.popUpTree)
        end

        local v3 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

        if not v3 then
            default.Warn("Timed out waiting for " .. Players.LocalPlayer:GetFullName() .. ".PlayerGui")

            return nil
        end

        p2.popUpTree = src.mount(src.createElement(ItemPopUp, {
            item = p5.item,
            tier = p5.tier
        }), v3)
    end)
end

function self.unmountItemPopup(p6) -- line: 67
    -- upvalues: src (copy)
    if p6.popUpTree then
        src.unmount(p6.popUpTree)
        p6.popUpTree = nil
    end
end

KnitClient.CreateController(self.new())

return nil
