-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, AudioManager = out.AnimationUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local SteamEngineerDisplay = RuntimeLib.import(script, script.Parent, "ui", "steam-engineer-ui").SteamEngineerDisplay
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 20
        return "SteamEngineerController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 26
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 30
    -- upvalues: AnimationType (copy), BedwarsKit (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.STEAM_ENGINEER, {
        animations = { AnimationType.STEAM_ENGINEER_OVERCLOCK }
    })
    p1.Name = "SteamEngineerController"
    p1.settingUpGatherBotTextTree = false
end

function self.KnitStart(p2) -- line: 37
    -- upvalues: BaseKitController (copy)
    BaseKitController.KnitStart(p2)
end

function self.onKitLocalActivated(p3, p4) -- line: 40
    -- upvalues: KnitClient (copy), src (copy), Players (copy), SteamEngineerDisplay (copy)
    if p3.gatherBotAmountTree or p3.settingUpGatherBotTextTree then
        return
    end

    p3.settingUpGatherBotTextTree = true

    local GatherBotBasicOwned = Players.LocalPlayer:GetAttribute("GatherBotBasicOwned")
    local GatherBotProOwned = Players.LocalPlayer:GetAttribute("GatherBotProOwned")
    local StatusInfoListController = KnitClient.Controllers.StatusInfoListController

    if GatherBotBasicOwned == nil then
        GatherBotBasicOwned = 0
    end

    local t4 = {
        gatherBotBasicAmount = GatherBotBasicOwned,
        gatherBotProAmount = if GatherBotProOwned == nil then 0 else GatherBotProOwned
    }

    p3.gatherBotAmountTree = StatusInfoListController:waitForSetupAddElement(src.createElement(SteamEngineerDisplay, t4))
    p4:GiveTask(function() -- line: 58
        -- upvalues: p3 (copy), src (copy)
        if p3.gatherBotAmountTree then
            src.unmount(p3.gatherBotAmountTree)
        end
    end)
    p4:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal("GatherBotBasicOwned"):Connect(function(_) -- line: 63
        -- upvalues: p3 (copy)
        p3:updateTree()
    end))
    p4:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal("GatherBotProOwned"):Connect(function(_) -- line: 66
        -- upvalues: p3 (copy)
        p3:updateTree()
    end))
end

function self.onAbilityUsed(_, p8, p9) -- line: 71
    -- upvalues: AnimationUtil (copy), AudioManager (copy), Players (copy), AbilityId (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
    if p9.ability ~= AbilityId.STEAM_ENGINEER_OVERCLOCK or p8 ~= Players.LocalPlayer.Character then
        return
    end

    AnimationUtil:playAnimation(Players.LocalPlayer, GameAnimationUtil:getAssetId(AnimationType.STEAM_ENGINEER_OVERCLOCK))
    task.delay(0.2, function() -- line: 74
        -- upvalues: AudioManager (copy), Players (copy), GameSound (copy)
        local STEAM_ENGINEER_OVERCLOCK_ACTIVATE = GameSound.STEAM_ENGINEER_OVERCLOCK_ACTIVATE
        local Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character = Character:GetPivot().Position
        end

        AudioManager:playAudio(STEAM_ENGINEER_OVERCLOCK_ACTIVATE, {
            position = Character
        })
    end)
end

function self.onKitLocalDeactivated(_) -- line: 88
end

function self.onKitReplicationActivated(_, _) -- line: 90
end

function self.onKitReplicationDeactivated(_) -- line: 92
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 94
end

function self.updateTree(p17) -- line: 96
    -- upvalues: src (copy), Players (copy), SteamEngineerDisplay (copy)
    if p17.gatherBotAmountTree then
        local GatherBotBasicOwned = Players.LocalPlayer:GetAttribute("GatherBotBasicOwned")
        local GatherBotProOwned = Players.LocalPlayer:GetAttribute("GatherBotProOwned")
        local gatherBotAmountTree = p17.gatherBotAmountTree

        if GatherBotBasicOwned == nil then
            GatherBotBasicOwned = 0
        end

        local t6 = {
            gatherBotBasicAmount = GatherBotBasicOwned,
            gatherBotProAmount = if GatherBotProOwned == nil then 0 else GatherBotProOwned
        }

        src.update(gatherBotAmountTree, src.createElement(SteamEngineerDisplay, t6))
    end
end

KnitClient.CreateController(self.new())

return nil
