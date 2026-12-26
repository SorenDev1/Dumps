-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players = services.CollectionService, services.Players
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 21
        return "BeeNetController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 27
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 31
    -- upvalues: Maid (copy), HandKnitController (copy)
    HandKnitController.constructor(p1, ...)
    p1.Name = "BeeNetController"
    p1.maid = Maid.new()
end

function self.KnitStart(p2) -- line: 36
    -- upvalues: HandKnitController (copy)
    HandKnitController.KnitStart(p2)
end

function self.isRelevantItem(_, p4) -- line: 39
    -- upvalues: ItemType (copy)
    return p4.itemType == ItemType.BEE_NET
end

function self.trigger(_, p6, p7) -- line: 42
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), default (copy), GameSound (copy)
    if p6 ~= Players.LocalPlayer then
        return
    end

    GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.NET_CATCH)

    local v3 = KnitClient.Controllers.KitSkinController:getPlayerKitSkinMeta(Players.LocalPlayer)

    if v3 ~= nil then
        v3 = v3.beekeeper

        if v3 ~= nil then
            v3 = v3.sounds

            if v3 ~= nil then
                v3 = v3.beeNetSwing
            end
        end
    end

    if v3 == nil then
        v3 = { GameSound.BEE_NET_SWING }
    end

    AudioManager:playRandomAudio(v3, {
        category = AudioCategory.EFFECTS
    })
    default.Client:Get("PickUpBee"):SendToServer({
        beeId = p7:GetAttribute("BeeId")
    })
end

function self.onEnable(p8) -- line: 70
    -- upvalues: CollectionService (copy)
    for _, v4 in CollectionService:GetTagged("bee") do
        p8:toggleBeehivePrompts(v4, true)
    end

    p8.maid:GiveTask(CollectionService:GetInstanceAddedSignal("bee"):Connect(function(p9) -- line: 74
        -- upvalues: p8 (copy)
        p8:toggleBeehivePrompts(p9, true)
    end))
end

function self.onDisable(p10) -- line: 78
    -- upvalues: CollectionService (copy)
    for _, v5 in CollectionService:GetTagged("bee") do
        p10:toggleBeehivePrompts(v5, false)
    end

    p10.maid:DoCleaning()
end

function self.toggleBeehivePrompts(_, p12, p13) -- line: 84
    local ProximityPrompt = p12.Root:FindFirstChildOfClass("ProximityPrompt")

    if ProximityPrompt and ProximityPrompt.Enabled ~= p13 then
        ProximityPrompt.Enabled = p13
    end
end

KnitClient.CreateController(self.new())

return nil
