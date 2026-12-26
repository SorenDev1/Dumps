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
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local JellyfishItemTimerApp = RuntimeLib.import(script, script.Parent, "ui", "jellyfish-item-timer").JellyfishItemTimerApp
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 22
        return "JellyfishKitController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 28
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 32
    -- upvalues: BedwarsKit (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.JELLYFISH)
    p1.Name = "JellyfishKitController"
    p1.isPreloaded = false
end

function self.onKitLocalActivated(p2, p3) -- line: 37
    -- upvalues: KnitClient (copy), src (copy), Players (copy), AnimationType (copy), BedwarsKitSkin (copy), BedwarsImageId (copy), GameSound (copy), JellyfishItemTimerApp (copy)
    if not p2.isPreloaded then
        KnitClient.Controllers.PreloadController:runPreload({
            imageIds = { BedwarsImageId.ELECTRIFY_JELLYFISH_ICON },
            sounds = {
                GameSound.JELLYFISH_DEPLOY_1,
                GameSound.JELLYFISH_DEPLOY_2,
                GameSound.JELLYFISH_DEPLOY_3,
                GameSound.JELLYFISH_PULSE_1,
                GameSound.JELLYFISH_PULSE_2,
                GameSound.JELLYFISH_PULSE_3,
                GameSound.JELLYFISH_PULSE_4,
                GameSound.JELLYFISH_PULSE_5,
                GameSound.JELLYFISH_ZAP_1,
                GameSound.JELLYFISH_ZAP_2
            },
            animations = {
                AnimationType.JELLYFISH_ATTACK,
                AnimationType.JELLYFISH_IDLE,
                AnimationType.JELLYFISH_SPAWN,
                AnimationType.JELLYFISH_MOUNT_IDLE
            }
        })

        local Character = Players.LocalPlayer.Character

        if Character then
            local v3 = KnitClient.Controllers.KitController:getKitSkin(Character)

            if v3 == BedwarsKitSkin.JELLYFISH_HOLIDAY then
                KnitClient.Controllers.PreloadController:runPreload({
                    sounds = {
                        GameSound.HOLIDAY_JELLYFISH_DEPLOY_1,
                        GameSound.HOLIDAY_JELLYFISH_DEPLOY_2,
                        GameSound.HOLIDAY_JELLYFISH_DEPLOY_3,
                        GameSound.HOLIDAY_JELLYFISH_PULSE_1,
                        GameSound.HOLIDAY_JELLYFISH_PULSE_2,
                        GameSound.HOLIDAY_JELLYFISH_PULSE_3,
                        GameSound.HOLIDAY_JELLYFISH_PULSE_4,
                        GameSound.HOLIDAY_JELLYFISH_PULSE_5,
                        GameSound.HOLIDAY_JELLYFISH_ZAP_1,
                        GameSound.HOLIDAY_JELLYFISH_ZAP_2
                    }
                })
            elseif v3 == BedwarsKitSkin.JELLYFISH_DESSERT then
                KnitClient.Controllers.PreloadController:runPreload({
                    sounds = {
                        GameSound.DESSERT_JELLYFISH_DEPLOY_1,
                        GameSound.DESSERT_JELLYFISH_DEPLOY_2,
                        GameSound.DESSERT_JELLYFISH_DEPLOY_3,
                        GameSound.DESSERT_JELLYFISH_PULSE_1,
                        GameSound.DESSERT_JELLYFISH_PULSE_2,
                        GameSound.DESSERT_JELLYFISH_PULSE_3,
                        GameSound.DESSERT_JELLYFISH_PULSE_4,
                        GameSound.DESSERT_JELLYFISH_PULSE_5,
                        GameSound.DESSERT_JELLYFISH_ZAP_1,
                        GameSound.DESSERT_JELLYFISH_ZAP_2
                    }
                })
            end
        end

        p2.isPreloaded = true
    end

    local v4 = KnitClient.Controllers.StatusInfoListController:waitForSetupAddElement(src.createElement(JellyfishItemTimerApp))

    p3:GiveTask(function() -- line: 60
        -- upvalues: v4 (copy), src (copy)
        src.unmount(v4)
    end)
end

function self.onAbilityUsed(_, _, p6) -- line: 64
    -- upvalues: AnimationUtil (copy), AudioManager (copy), Players (copy), AbilityId (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
    if p6.ability ~= AbilityId.ELECTRIFY_JELLYFISH then
        return nil
    end

    local v5 = p6.userCharacter == Players.LocalPlayer.Character

    AudioManager:playAudio(GameSound.JELLYFISH_PULSE_1, {
        position = if v5 then nil else p6.userCharacter:GetPivot().Position
    })
    AnimationUtil:playAnimation(p6.userCharacter, GameAnimationUtil:getAssetId(AnimationType.USE_GRAVESTONE), {
        looped = false
    })
end

function self.onKitLocalDeactivated(_) -- line: 77
end

function self.onKitReplicationActivated(_, _) -- line: 79
end

function self.onKitReplicationDeactivated(_) -- line: 81
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 83
end

KnitClient.CreateController(self.new())

return nil
