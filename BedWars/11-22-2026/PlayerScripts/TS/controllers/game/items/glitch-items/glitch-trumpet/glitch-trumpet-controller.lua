-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, MobileButton, AudioManager = out.DeviceUtil, out.MobileButton, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ContextActionService, Players, ReplicatedStorage, Workspace = services.ContextActionService, services.Players, services.ReplicatedStorage, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local BedwarsUI = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "bedwars-ui").BedwarsUI
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 31
        return "GlitchTrumpetController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 37
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 41
    -- upvalues: Maid (copy), HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "GlitchTrumpetController"
    p1.maid = Maid.new()
    p1.effectCooldown = {}
end

function self.isRelevantItem(_, p3) -- line: 47
    -- upvalues: ItemType (copy)
    return p3.itemType == ItemType.GLITCH_TRUMPET
end

function self.onEnable(p4, _, _) -- line: 50
    -- upvalues: Flamework (copy), default (copy), DeviceUtil (copy), MobileButton (copy), src (copy), ContextActionService (copy), Players (copy), BedwarsUI (copy), AbilityId (copy), images (copy)
    p4:setupDestroyableYield(function() -- line: 52
        -- upvalues: Flamework (copy), AbilityId (copy)
        return Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.GLITCH_TRUMPET_PLAY, nil):expect()
    end)
    p4.maid:GiveTask(function() -- line: 55
        -- upvalues: ContextActionService (copy)
        ContextActionService:UnbindAction("use-glitch-trumpet")
    end)

    local v3 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        action = "Attack",
        actionId = "glitch-infernal-shield-click",
        boundFunction = function(_, p8, _) -- boundFunction | line: 63
            -- upvalues: Flamework (copy), AbilityId (copy)
            if p8 == Enum.UserInputState.Begin then
                if not Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):canUseAbility(AbilityId.GLITCH_TRUMPET_PLAY) then
                    return nil
                end

                Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):useAbility(AbilityId.GLITCH_TRUMPET_PLAY)
            end
        end
    })

    p4.maid:GiveTask(v3)

    if DeviceUtil.isMobileControls() then
        p4:setupYield(function() -- line: 74
            -- upvalues: Flamework (copy), default (copy), MobileButton (copy), src (copy), Players (copy), BedwarsUI (copy), AbilityId (copy), images (copy)
            local v4 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

            if v4 then
                local v5 = src.mount(src.createElement("ScreenGui", {
                    ResetOnSpawn = false
                }, {
                    src.createElement(MobileButton, {
                        Image = images.ui.abilities.sword_swing_ability_icon,
                        Position = BedwarsUI:getActionMobileButtonPosition(),
                        OnClick = function() -- OnClick | line: 86
                            -- upvalues: Flamework (copy), AbilityId (copy)
                            if not Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):canUseAbility(AbilityId.GLITCH_TRUMPET_PLAY) then
                                return nil
                            end

                            Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):useAbility(AbilityId.GLITCH_TRUMPET_PLAY)
                        end
                    })
                }), v4)

                return function() -- line: 94
                    -- upvalues: v5 (copy), src (copy)
                    src.unmount(v5)
                end
            end

            default.Warn("GlitchTrumpetController: \"PlayerGui\" did not appear under " .. Players.LocalPlayer:GetFullName())

            return function() -- line: 78
            end
        end)
    end
end

function self.onDisable(p10) -- line: 100
    p10.maid:DoCleaning()
end

function self.KnitStart(p11) -- line: 103
    -- upvalues: AudioManager (copy), KnitClient (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), ClientSyncEvents (copy), HandKnitController (copy), AbilityId (copy), InventoryUtil (copy), ItemType (copy), default2 (copy), GameSound (copy), EffectUtil (copy)
    HandKnitController.KnitStart(p11)
    KnitClient.Controllers.PreloadController:preloadForItemType(ItemType.GLITCH_TRUMPET, {
        sounds = { GameSound.TRUMPET_PLAY }
    })
    ClientSyncEvents.AbilityUsed:connect(function(p12) -- line: 110
        -- upvalues: AudioManager (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), AbilityId (copy), InventoryUtil (copy), ItemType (copy), default2 (copy), GameSound (copy), EffectUtil (copy)
        local v6 = p12.ability == AbilityId.GLITCH_TRUMPET_PLAY and p12.userCharacter == Players.LocalPlayer.Character

        if v6 then
            local v7 = InventoryUtil.getHandItem(Players.LocalPlayer)

            if v7 ~= nil then
                v7 = v7.itemType
            end

            v6 = v7 == ItemType.GLITCH_TRUMPET
        end

        if not v6 then
            return
        end

        AudioManager:playAudio(GameSound.TRUMPET_PLAY, {
            position = if p12.userCharacter == Players.LocalPlayer.Character then nil else p12.userCharacter:GetPivot().Position
        })

        local clone = ReplicatedStorage.Assets.Effects.Trumpet:Clone()

        clone.CFrame = p12.userCharacter:GetPivot()
        clone.Parent = Workspace
        EffectUtil:playEffects({
            clone
        }, nil)
        default2.Client:Get("GlitchTrumpetPlay"):CallServer()
    end)
end

KnitClient.CreateController(self.new())

return nil
