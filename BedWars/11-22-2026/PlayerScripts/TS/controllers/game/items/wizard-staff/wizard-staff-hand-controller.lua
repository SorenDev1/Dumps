-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, MobileButton = out.ColorUtil, out.DeviceUtil, out.MobileButton
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players = services.CollectionService, services.Players
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local BedwarsUI = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "bedwars-ui").BedwarsUI
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local WizardUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "wizard", "wizard-util").WizardUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local WizardAbilityBarBase = RuntimeLib.import(script, script.Parent, "ui", "wizard-ability-bar-base").WizardAbilityBarBase
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 36
        return "WizardStaffHandController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 42
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 46
    -- upvalues: Maid (copy), HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "WizardStaffHandController"
    p1.abilitiesMaid = Maid.new()
    p1.uiMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 52
    -- upvalues: HandKnitController (copy)
    HandKnitController.KnitStart(p2)
end

function self.onDisable(p3) -- line: 55
    p3:setAbility(nil)
    p3.uiMaid:DoCleaning()
    p3.abilitiesMaid:DoCleaning()
end

function self.onEnable(p4, p5, _) -- line: 60
    -- upvalues: Flamework (copy), default (copy), DeviceUtil (copy), MobileButton (copy), KnitClient2 (copy), src2 (copy), Players (copy), BedwarsUI (copy), ClientStore (copy), AbilityId (copy), BedwarsKitSkin (copy), WizardUtil (copy), BedwarsImageId (copy), WizardAbilityBarBase (copy)
    p4.currentStaff = p5.itemType
    p4:setupDestroyableYield(function() -- line: 63
        -- upvalues: p5 (copy), Flamework (copy), AbilityId (copy), WizardUtil (copy)
        return Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(WizardUtil:getManaId(p5.itemType) or AbilityId.WIZARD_MANA, nil):expect()
    end)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
        appId = "WizardAbilityBar",
        app = WizardAbilityBarBase
    }, {
        ChangeAbility = function(p7) -- ChangeAbility | line: 71
            -- upvalues: p4 (copy)
            return p4:changeAbility(p7)
        end,
        ChangeNextAbility = function() -- ChangeNextAbility | line: 74
            -- upvalues: p4 (copy)
            return p4:changeNextAbility()
        end,
        Abilities = WizardUtil:getStaffAbilities(p5.itemType) or {},
        ExtraAbilities = WizardUtil:getStaffExtraAbilities(p5.itemType) or {}
    })
    p4.uiMaid:GiveTask(function() -- line: 80
        -- upvalues: Flamework (copy)
        return Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("WizardAbilityBar")
    end)

    if DeviceUtil.isMobileControls() then
        local v4 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

        if not v4 then
            default.Warn("WizardStaffHandController: \"PlayerGui\" did not appear under " .. Players.LocalPlayer:GetFullName())

            return nil
        end

        local v5 = src2.mount(src2.createElement("ScreenGui", {
            ResetOnSpawn = false
        }, {
            src2.createElement(MobileButton, {
                Image = BedwarsImageId.SWAP_MOBILE,
                Position = BedwarsUI:getActionMobileButtonPosition(),
                OnClick = function() -- OnClick | line: 98
                    -- upvalues: p4 (copy)
                    p4:changeNextAbility()
                end
            })
        }), v4)

        p4.uiMaid:GiveTask(function() -- line: 103
            -- upvalues: v5 (copy), src2 (copy)
            return src2.unmount(v5)
        end)
    end

    local v7 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        action = "ItemPrimary",
        actionId = "change-ability",
        boundFunction = function(_, p9, _) -- boundFunction | line: 111
            -- upvalues: p4 (copy)
            if p9 == Enum.UserInputState.Begin then
                p4:changeNextAbility()
            end
        end
    })

    p4.abilitiesMaid:GiveTask(function() -- line: 117
        -- upvalues: v7 (copy)
        return v7
    end)
    p4.abilitiesMaid:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal("WizardAbility"):Connect(function() -- line: 120
        -- upvalues: p4 (copy), ClientStore (copy)
        ClientStore:dispatch({
            type = "KitWizardSetAbility",
            ability = p4:getAbility()
        })
    end))

    local v8 = WizardUtil:getStaffAbilities(p5.itemType)

    p4:setAbility(if v8 then v8[1] else p4:getAbility())

    local LocalPlayer = Players.LocalPlayer

    if not LocalPlayer then
        return nil
    end

    if KnitClient2.Controllers.KitController:getKitSkin(LocalPlayer) == BedwarsKitSkin.DEFAULT then
        p4:onHandItemModel(p5, function(p11) -- line: 138
            -- upvalues: p4 (copy)
            p4:setTheme(p11, p4:getAbility())
        end)
    end
end

function self.changeAbility(p12, p13) -- line: 143
    -- upvalues: KnitClient (copy), KnitClient2 (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), BedwarsKitSkin (copy)
    if p13 == p12:getAbility() then
        return nil
    end

    GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.WIZARD_ABILITY_SWITCH)
    p12:setAbility(p13)

    local v10 = EntityUtil:getEntity(Players.LocalPlayer)

    if not v10 then
        return nil
    end

    local v11 = v10:getInstance()

    if KnitClient2.Controllers.KitController:getKitSkin(v11) ~= BedwarsKitSkin.DEFAULT then
        return
    end

    local v12 = v10:getHandItemInstanceFromCharacter()

    if v12 then
        p12:setTheme(v12, p13)
    end

    local v13 = KnitClient.Controllers.ViewmodelController:getViewModel()

    if v13 ~= nil then
        for v14, child in (v13:GetChildren()) do
            local _ = v14 - 1
            local wizard_staff = string.find(child.Name, "wizard_staff")

            if wizard_staff ~= 0 and wizard_staff == wizard_staff and wizard_staff then
                p12:setTheme(child, p13)
            end
        end
    end
end

function self.changeNextAbility(p14) -- line: 177
    p14:changeAbility(p14:getNextAbility())
end

function self.setAbility(_, p16) -- line: 180
    -- upvalues: Players (copy)
    Players.LocalPlayer:SetAttribute("WizardAbility", p16)
end

function self.getAbility(_) -- line: 183
    -- upvalues: Players (copy), AbilityId (copy)
    return Players.LocalPlayer:GetAttribute("WizardAbility") or AbilityId.LIGHTNING_STRIKE
end

function self.getNextAbility(p18) -- line: 187
    -- upvalues: WizardUtil (copy)
    local v15 = p18:getAbility()
    local v16 = WizardUtil:getStaffAbilities(p18.currentStaff)

    if not v16 then
        return v15
    end

    local n1 = -1

    for v17, v18 in v16 do
        local _ = v17 - 1

        if v18 == v15 == true then
            n1 = v17 - 1
            break
        end
    end

    local v19 = n1 + 1

    if #v16 <= v19 then
        v19 = 0
    end

    return v16[v19 + 1]
end

function self.getColorTheme(_, p20) -- line: 211
    -- upvalues: ColorUtil (copy), AbilityId (copy)
    if p20 ~= AbilityId.LIGHTNING_STRIKE and p20 == AbilityId.LIGHTNING_STORM then
        return {
            Neon = ColorUtil.hexColor(15191385),
            OuterOrb = ColorUtil.hexColor(15191385),
            CenterOrb = ColorUtil.hexColor(15191385),
            InnerOrb = ColorUtil.hexColor(15191385)
        }
    end

    return {
        Neon = ColorUtil.hexColor(6260671),
        OuterOrb = ColorUtil.hexColor(6260671),
        CenterOrb = ColorUtil.hexColor(6260671),
        InnerOrb = ColorUtil.hexColor(6260671)
    }
end

function self.setTheme(p21, p22, p23) -- line: 239
    -- upvalues: CollectionService (copy), ItemType (copy)
    local v20 = p21:getColorTheme(p23)

    for v21, child in (p22.Handle:GetChildren()) do
        local _ = v21 - 1

        if child:IsA("BasePart") and string.lower(child.Name) == "neon" then
            child.Color = v20.Neon
        end
    end

    if p22.Handle:FindFirstChild("Neon") then
        p22.Handle.Neon.Color = v20.Neon
    end

    if p21.currentStaff == ItemType.WIZARD_STAFF then
        return
    end

    if p22.Handle:FindFirstChild("OuterOrb") then
        p22.Handle.OuterOrb.Color = v20.OuterOrb
    end

    if p22.Handle:FindFirstChild("CenterOrb") then
        p22.Handle.CenterOrb.Color = v20.OuterOrb
    end

    if p22.Handle:FindFirstChild("InnerOrb") then
        p22.Handle.InnerOrb.Color = v20.OuterOrb
    end

    for v22, descendant in (p22:GetDescendants()) do
        local _ = v22 - 1

        if descendant:IsA("ParticleEmitter") then
            descendant.Color = ColorSequence.new(v20.OuterOrb)
            CollectionService:AddTag(descendant, "FirstPersonHidden")
        end
    end
end

function self.isRelevantItem(_, p25) -- line: 277
    -- upvalues: WizardUtil (copy)
    return WizardUtil:isWizardStaff(p25.itemType)
end

function self.onStartCharging(_) -- line: 280
end

function self.onStopCharging(_) -- line: 282
end

function self.onLaunch(_) -- line: 284
end

function self.onStartReload(_) -- line: 286
end

KnitClient.CreateController(self.new())

return nil
