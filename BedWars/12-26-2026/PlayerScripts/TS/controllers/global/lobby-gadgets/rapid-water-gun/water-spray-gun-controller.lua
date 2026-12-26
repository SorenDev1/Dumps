-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, DeviceUtil, MobileButton, RandomUtil = out.AudioCategory, out.DeviceUtil, out.MobileButton, out.RandomUtil
local AudioManager = out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local WaterType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "items", "water-gun", "water-gun-util").WaterType
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local WaterBar = RuntimeLib.import(script, script.Parent, "ui", "water-bar").WaterBar
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local t1 = {
    GameSound.CONDIMENT_GUN_SHOT_1,
    GameSound.CONDIMENT_GUN_SHOT_2,
    GameSound.CONDIMENT_GUN_SHOT_3
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 32
        return "WaterSprayGunController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 38
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 42
    -- upvalues: Maid (copy), HandKnitController (copy), WaterType (copy), default2 (copy)
    HandKnitController.constructor(p1)
    p1.Name = "WaterSprayGunController"
    p1.maid = Maid.new()
    p1.condimentGunToggle = default2.Client:Get("WaterSprayGunToggle")
    p1.condimentGunToggleEffects = default2.Client:Get("WaterSprayGunToggleEffects")
    p1.condimentGunCycleModes = default2.Client:Get("WaterSprayGunCycleModes")
    p1.audioMaid = Maid.new()
    p1.waterType = WaterType.DEFAULT
end

function self.KnitStart(p2) -- line: 52
    -- upvalues: KnitClient (copy), Players (copy), HandKnitController (copy), AnimationType (copy), EntityUtil (copy), WaterType (copy), ItemType (copy), t1 (copy)
    HandKnitController.KnitStart(p2)
    KnitClient.Controllers.PreloadController:preloadForItemType(ItemType.CONDIMENT_GUN, {
        animations = { AnimationType.FLAMETHROWER_IDLE },
        sounds = t1
    })
    p2.condimentGunToggleEffects:Connect(function(p3, p4) -- line: 58
        -- upvalues: p2 (copy), KnitClient (copy), Players (copy), EntityUtil (copy), ItemType (copy)
        local v3 = EntityUtil:getEntity(p3)

        if v3 ~= nil then
            v3 = v3:getHandItemInstanceFromCharacter()
        end

        if (if v3 == nil then v3 else v3.Name) ~= ItemType.WATER_SPRAYING_GUN then
            return nil
        end

        p2:toggleEffects(v3, p4)

        if p3 ~= Players.LocalPlayer then
            p2:updateEffects(v3, p3)

            return
        end

        local clone = v3:Clone()

        p2:updateEffects(clone)
        KnitClient.Controllers.ViewmodelController:setHeldItem(clone)
    end)
    Players.LocalPlayer:GetAttributeChangedSignal("WaterType"):Connect(function() -- line: 80
        -- upvalues: p2 (copy), KnitClient (copy), Players (copy), EntityUtil (copy), WaterType (copy), ItemType (copy)
        local WaterType2 = Players.LocalPlayer:GetAttribute("WaterType")

        p2.waterType = if WaterType2 == nil then WaterType.DEFAULT else WaterType2

        local v4 = EntityUtil:getLocalPlayerEntity()

        if v4 ~= nil then
            v4 = v4:getHandItemInstanceFromCharacter()
        end

        if (if v4 == nil then v4 else v4.Name) ~= ItemType.WATER_SPRAYING_GUN then
            return
        end

        p2:updateEffects(v4)

        local v5 = KnitClient.Controllers.ViewmodelController:getFirstPersonHandItem()

        if (if v5 == nil then v5 else v5.Name) == ItemType.WATER_SPRAYING_GUN then
            p2:updateEffects(v5)
        end
    end)
end

function self.isRelevantItem(_, p6) -- line: 109
    -- upvalues: ItemType (copy)
    return p6.itemType == ItemType.WATER_SPRAYING_GUN
end

function self.onEnable(p7, p8, _) -- line: 112
    -- upvalues: Flamework (copy), default (copy), DeviceUtil (copy), MobileButton (copy), KnitClient2 (copy), src2 (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), WaterBar (copy), images (copy)
    p7:setupYield(function() -- line: 113
        -- upvalues: Players (copy), AnimationType (copy), GameAnimationUtil (copy)
        local v6 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.FLAMETHROWER_IDLE, {
            looped = true
        })

        return function() -- line: 117
            -- upvalues: v6 (copy)
            if v6 ~= nil then
                v6:Stop()
            end
        end
    end)
    p7.maid:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        action = "Attack",
        actionId = "use-water-gun",
        boundFunction = function(_, p11, _) -- boundFunction | line: 127
            -- upvalues: p7 (copy)
            if p11 == Enum.UserInputState.Begin then
                p7:toggleCondimentGun(true)
            elseif p11 == Enum.UserInputState.End or p11 == Enum.UserInputState.Cancel then
                p7:toggleCondimentGun(false)
            end
        end
    }))

    if DeviceUtil.isMobileControls() then
        p7:setupYield(function() -- line: 136
            -- upvalues: p7 (copy), Flamework (copy), default (copy), MobileButton (copy), KnitClient2 (copy), src2 (copy), Players (copy), images (copy)
            KnitClient2.Controllers.MobileLayoutLoadController:onMobileLayoutLoaded():await()

            local v8 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

            if v8 then
                local v9 = src2.mount(src2.createElement("ScreenGui", {
                    ResetOnSpawn = false
                }, {
                    src2.createElement(MobileButton, {
                        Image = images.weapons.water_spraying_gun_image,
                        Position = Flamework.resolveDependency("@easy-games/game-core:client/controllers/mobile-layout/mobile-layout-controller@MobileLayoutController"):getMobileButtonPosition("ItemSecondary"),
                        Size = Flamework.resolveDependency("@easy-games/game-core:client/controllers/mobile-layout/mobile-layout-controller@MobileLayoutController"):getMobileButtonSize("ItemSecondary"),
                        OnPressDown = function() -- OnPressDown | line: 152
                            -- upvalues: p7 (copy)
                            p7:toggleCondimentGun(true)
                        end,
                        OnPressUp = function() -- OnPressUp | line: 155
                            -- upvalues: p7 (copy)
                            p7:toggleCondimentGun(false)
                        end
                    })
                }), v8)

                return function() -- line: 160
                    -- upvalues: v9 (copy), src2 (copy)
                    src2.unmount(v9)
                end
            end

            default.Warn("[WaterSprayGunController] PlayerGui was not available after 5 seconds.")

            return function() -- line: 141
                return nil
            end
        end)
    end

    p7.maid:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src2.createElement(WaterBar)))
    p7:onHandItemModel(p8, function(p13) -- line: 166
        -- upvalues: p7 (copy)
        p7:updateEffects(p13)
    end)
end

function self.onDisable(p14) -- line: 170
    p14:toggleCondimentGun(false)
    p14.maid:DoCleaning()
end

function self.toggleCondimentGun(p15, p16) -- line: 174
    p15.condimentGunToggle:CallServerAsync({
        enabled = p16
    })
end

function self.updateEffects(p17, p18, p19) -- line: 179
    -- upvalues: KnitClient (copy), Players (copy), WaterType (copy)
    local Enabled = p18:GetAttribute("Enabled")

    for _, descendant in p18.Handle.Emitter:GetDescendants() do
        if descendant:IsA("Attachment") then
            local waterType = p17.waterType

            if p19 then
                waterType = p19:GetAttribute("WaterType")

                if waterType == nil then
                    waterType = WaterType.DEFAULT
                end
            end

            for _, descendant in descendant:GetDescendants() do
                if descendant:IsA("ParticleEmitter") then
                    local v10 = Color3.fromRGB(28, 99, 181)

                    if waterType == WaterType.SLIME then
                        v10 = Color3.fromRGB(43, 255, 0)
                    elseif waterType == WaterType.FROSTY then
                        v10 = Color3.fromRGB(0, 255, 235)
                    end

                    descendant.Color = ColorSequence.new(v10)
                end
            end
        end
    end

    p17:toggleEffects(p18, Enabled)

    if (not p19 or p19 == Players.LocalPlayer) and KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective() == 0 then
        local clone = p18:Clone()

        KnitClient.Controllers.ViewmodelController:setHeldItem(clone)
    end
end

function self.toggleEffects(p20, p21, p22) -- line: 215
    -- upvalues: AudioCategory (copy), RandomUtil (copy), AudioManager (copy), GameSound (copy), t1 (copy)
    AudioManager:playAudio(RandomUtil.fromList(unpack(t1)), {
        volumeMultiplier = 0.2,
        parent = p21.Handle,
        category = AudioCategory.COSMETICS
    })

    if p22 then
        local v12 = AudioManager:playAudio(GameSound.CONDIMENT_GUN_LOOP, {
            looped = true,
            volumeMultiplier = 0.2,
            parent = p21.Handle,
            category = AudioCategory.COSMETICS
        })

        if v12 then
            p20.audioMaid:GiveTask(v12)
        end
    else
        p20.audioMaid:DoCleaning()
    end

    for _, descendant in p21.Handle.Emitter:GetDescendants() do
        if descendant:IsA("Attachment") then
            for _, descendant in descendant:GetDescendants() do
                if descendant:IsA("ParticleEmitter") then
                    descendant.Enabled = p22
                end
            end
        end
    end
end

KnitClient.CreateController(self.new())

return nil
