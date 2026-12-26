-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, MobileButton, RandomUtil, AudioManager = out.DeviceUtil, out.MobileButton, out.RandomUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local CondimentGunConfigs = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "items", "condiment-gun", "condiment-gun-config").CondimentGunConfigs
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local CondimentAmmoComponent = RuntimeLib.import(script, script.Parent, "condiment-ammo-component").CondimentAmmoComponent
local t1 = {
    GameSound.CONDIMENT_GUN_SHOT_1,
    GameSound.CONDIMENT_GUN_SHOT_2,
    GameSound.CONDIMENT_GUN_SHOT_3
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 33
        return "CondimentGunController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 39
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 43
    -- upvalues: Maid (copy), HandKnitController (copy), default2 (copy)
    HandKnitController.constructor(p1)
    p1.Name = "CondimentGunController"
    p1.maid = Maid.new()
    p1.condimentGunToggle = default2.Client:Get("CondimentGunToggle")
    p1.condimentGunToggleEffects = default2.Client:Get("CondimentGunToggleEffects")
    p1.condimentGunCycleModes = default2.Client:Get("CondimentGunCycleModes")
    p1.audioMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 52
    -- upvalues: KnitClient (copy), Players (copy), HandKnitController (copy), AnimationType (copy), EntityUtil (copy), ItemType (copy), t1 (copy)
    HandKnitController.KnitStart(p2)
    KnitClient.Controllers.PreloadController:preloadForItemType(ItemType.CONDIMENT_GUN, {
        animations = { AnimationType.FLAMETHROWER_IDLE },
        sounds = t1
    })
    p2.condimentGunToggleEffects:Connect(function(p3, p4, p5) -- line: 58
        -- upvalues: p2 (copy), KnitClient (copy), Players (copy), EntityUtil (copy)
        local v3 = EntityUtil:getEntity(p3)

        if v3 ~= nil then
            v3 = v3:getHandItemInstanceFromCharacter()
        end

        if not v3 then
            return nil
        end

        p2:toggleEffects(v3, p4, p5)

        if p3 ~= Players.LocalPlayer then
            return
        end

        local clone = v3:Clone()

        p2:updateEffects(clone)
        KnitClient.Controllers.ViewmodelController:setHeldItem(clone)
    end)
end

function self.isRelevantItem(_, p7) -- line: 75
    -- upvalues: ItemType (copy)
    return p7.itemType == ItemType.CONDIMENT_GUN
end

function self.onEnable(p8, p9, _) -- line: 78
    -- upvalues: Flamework (copy), default (copy), DeviceUtil (copy), MobileButton (copy), KnitClient2 (copy), src2 (copy), Players (copy), ClientSyncEvents (copy), AbilityId (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), BedwarsImageId (copy), CondimentAmmoComponent (copy)
    p8:setupYield(function() -- line: 79
        -- upvalues: Players (copy), AnimationType (copy), GameAnimationUtil (copy)
        local v4 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.FLAMETHROWER_IDLE, {
            looped = true
        })

        return function() -- line: 83
            -- upvalues: v4 (copy)
            if v4 ~= nil then
                v4:Stop()
            end
        end
    end)
    p8.maid:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        action = "Attack",
        actionId = "use-condiment-gun",
        boundFunction = function(_, p12, _) -- boundFunction | line: 93
            -- upvalues: p8 (copy)
            if p12 == Enum.UserInputState.Begin then
                p8:toggleCondimentGun(true)
            elseif p12 == Enum.UserInputState.End or p12 == Enum.UserInputState.Cancel then
                p8:toggleCondimentGun(false)
            end
        end
    }))
    p8.maid:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.CONDIMENT_GUN_CYCLE, {
        abilityType = "ItemPrimary",
        abilityButton = {
            icon = BedwarsImageId.CONDIMENT_GUN_ICON
        }
    }):expect())
    p8.maid:GiveTask(ClientSyncEvents.AbilityUsed:connect(function(p14) -- line: 107
        -- upvalues: p8 (copy), Players (copy)
        if p14.userCharacter == Players.LocalPlayer.Character then
            p8:cycleCondimentGunMode()
        end
    end))

    if DeviceUtil.isMobileControls() then
        p8:setupYield(function() -- line: 113
            -- upvalues: p8 (copy), Flamework (copy), default (copy), MobileButton (copy), KnitClient2 (copy), src2 (copy), Players (copy), BedwarsImageId (copy)
            KnitClient2.Controllers.MobileLayoutLoadController:onMobileLayoutLoaded():await()

            local v6 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

            if v6 then
                local v7 = src2.mount(src2.createElement("ScreenGui", {
                    ResetOnSpawn = false
                }, {
                    src2.createElement(MobileButton, {
                        Image = BedwarsImageId.CONDIMENT_GUN_ICON,
                        Position = Flamework.resolveDependency("@easy-games/game-core:client/controllers/mobile-layout/mobile-layout-controller@MobileLayoutController"):getMobileButtonPosition("ItemSecondary"),
                        Size = Flamework.resolveDependency("@easy-games/game-core:client/controllers/mobile-layout/mobile-layout-controller@MobileLayoutController"):getMobileButtonSize("ItemSecondary"),
                        OnPressDown = function() -- OnPressDown | line: 127
                            -- upvalues: p8 (copy)
                            p8:toggleCondimentGun(true)
                        end,
                        OnPressUp = function() -- OnPressUp | line: 130
                            -- upvalues: p8 (copy)
                            p8:toggleCondimentGun(false)
                        end
                    })
                }), v6)

                return function() -- line: 135
                    -- upvalues: v7 (copy), src2 (copy)
                    src2.unmount(v7)
                end
            end

            default.Warn("CondimentGunController: \"PlayerGui\" did not appear under " .. Players.LocalPlayer:GetFullName())

            return function() -- line: 118
            end
        end)
    end

    p8.maid:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src2.createElement(CondimentAmmoComponent, {
        item = p9.tool
    })))

    local v8 = EntityUtil:getEntity(Players.LocalPlayer)

    if v8 ~= nil then
        v8 = v8:getHandItemInstanceFromCharacter()
    end

    if not v8 then
        return nil
    end

    p8:updateEffects(v8)
end

function self.onDisable(p15) -- line: 153
    p15.maid:DoCleaning()
end

function self.toggleCondimentGun(p16, p17) -- line: 156
    p16.condimentGunToggle:CallServerAsync({
        enabled = p17
    })
end

function self.cycleCondimentGunMode(p18) -- line: 161
    p18.condimentGunCycleModes:CallServerAsync()
end

function self.updateEffects(p19, p20) -- line: 164
    -- upvalues: KnitClient (copy)
    p19:toggleEffects(p20, p20:GetAttribute("Enabled"), (p20:GetAttribute("Mode")))

    if KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective() == 0 then
        local clone = p20:Clone()

        KnitClient.Controllers.ViewmodelController:setHeldItem(clone)
    end
end

function self.toggleEffects(p21, p22, p23, p24) -- line: 173
    -- upvalues: RandomUtil (copy), AudioManager (copy), CondimentGunConfigs (copy), GameSound (copy), t1 (copy)
    AudioManager:playAudio(RandomUtil.fromList(unpack(t1)), {
        volumeMultiplier = 0.2,
        parent = p22.Handle
    })

    if p23 then
        local v10 = AudioManager:playAudio(GameSound.CONDIMENT_GUN_LOOP, {
            looped = true,
            volumeMultiplier = 0.2,
            parent = p22.Handle
        })

        if v10 then
            p21.audioMaid:GiveTask(v10)
        end
    else
        p21.audioMaid:DoCleaning()
    end

    local Handle = p22.Handle

    for _, descendant in Handle.Emitter:GetDescendants() do
        if descendant:IsA("Attachment") then
            local v11 = descendant.Name == p24 and p23

            for _, descendant in descendant:GetDescendants() do
                if descendant:IsA("ParticleEmitter") then
                    descendant.Enabled = v11
                end
            end
        end
    end

    local color = CondimentGunConfigs.condiments[p24].color
    local light, dark = color.light, color.dark

    Handle.liquid.Color = light
    Handle.band.Color = dark
    Handle.bottle_cap.Color = dark
end

KnitClient.CreateController(self.new())

return nil
