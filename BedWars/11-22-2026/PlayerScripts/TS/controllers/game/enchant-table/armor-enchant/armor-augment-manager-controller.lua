-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, TweenService = services.CollectionService, services.Players, services.ReplicatedStorage, services.TweenService
local Workspace = services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EnchantBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "enchant", "enchant-util").EnchantBalance
local InventoryEntity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entities", "inventory-entity").InventoryEntity
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local ArmorSlot = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "armor-slot").ArmorSlot
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 26
        return "ArmorAugmentManagerController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 32
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 36
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "ArmorAugmentManagerController"
end

function self.KnitStart(p2) -- line: 40
    -- upvalues: KnitController (copy)
    KnitController.KnitStart(p2)
end

function self.getCannotPurchaseArmorEnchantReason(_, p4) -- line: 43
    -- upvalues: KnitClient (copy), Players (copy), EnchantBalance (copy), BedwarsKit (copy)
    local CannotPurchaseArmorEnchants = p4:GetAttribute("CannotPurchaseArmorEnchants")

    if CannotPurchaseArmorEnchants == 0 or CannotPurchaseArmorEnchants ~= CannotPurchaseArmorEnchants or CannotPurchaseArmorEnchants == "" or not CannotPurchaseArmorEnchants then
        return nil
    end

    if KnitClient.Controllers.KitController:isUsingKit(Players.LocalPlayer, BedwarsKit.BIGMAN) then
        return "Requires " .. tostring(EnchantBalance.MIN_HP_ELDERTREE_REQUIREMENT) .. " Health"
    end

    if KnitClient.Controllers.KitController:isUsingKit(Players.LocalPlayer, BedwarsKit.VOID_KNIGHT) then
        return "Requires Empowered Form (KIT)"
    end

    if KnitClient.Controllers.KitController:isUsingKit(Players.LocalPlayer, BedwarsKit.TINKER) then
        return "Requires Diamond Mech"
    end

    if KnitClient.Controllers.KitController:isUsingKit(Players.LocalPlayer, BedwarsKit.WARRIOR) then
        return "Requires Warrior Armor"
    end

    return "Requires Diamond Armor"
end

function self.playVoidifyEffect(_, p6) -- line: 63
    -- upvalues: AudioManager (copy), make (copy), CollectionService (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), GameSound (copy)
    local Character = p6.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character then
        return nil
    end

    AudioManager:playAudio(GameSound.VOIDIFY_ARMOR, {
        position = p6.Character.PrimaryPart.Position
    })

    local clone = ReplicatedStorage.Assets.Effects.VoidifyEffect:Clone()

    clone.Parent = Workspace
    clone:PivotTo(p6.Character.PrimaryPart.CFrame)
    make("WeldConstraint", {
        Part0 = clone,
        Part1 = p6.Character.PrimaryPart,
        Parent = p6.Character
    })

    local Descendants = clone:GetDescendants()

    local function v4(p7) -- line: 83
        -- upvalues: CollectionService (copy)
        if p7.Name ~= "Pulse" and p7.Name ~= "Pulse2" then
            CollectionService:AddTag(p7, "FirstPersonHidden")
        end
    end

    for v5, v6 in Descendants do
        local _ = v5 - 1

        if v6.Name ~= "Pulse" and v6.Name ~= "Pulse2" then
            CollectionService:AddTag(v6, "FirstPersonHidden")
        end
    end

    local Descendants2 = clone:GetDescendants()

    local function v7(p8) -- line: 92
        return p8:IsA("Beam")
    end

    local t4 = {}
    local n1 = 0

    for v8, v9 in Descendants2 do
        local _ = v8 - 1

        if v9:IsA("Beam") == true then
            n1 += 1
            t4[n1] = v9
        end
    end

    local function v10(p9) -- line: 106
        -- upvalues: TweenService (copy)
        local v11 = if p9.CurveSize0 > 0 then p9.CurveSize0 - 2 else p9.CurveSize0 + 2
        local v12 = if p9.CurveSize1 > 0 then p9.CurveSize1 - 2 else p9.CurveSize1 + 2

        TweenService:Create(p9, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
            CurveSize0 = v11,
            CurveSize1 = v12
        }):Play()
    end

    for v13, v14 in t4 do
        v10(v14, v13 - 1, t4)
    end

    task.delay(0.5, function() -- line: 118
        -- upvalues: clone (copy), t4 (copy)
        local function v15(p10) -- line: 119
            p10:Destroy()
        end

        for v16, v17 in t4 do
            local _ = v16 - 1

            v17:Destroy()
        end

        clone.BuildupParticles:Destroy()
        clone.Specs.Enabled = false
        clone.SpecsInner.Enabled = false
        clone.ExplosionParticles.Pulse:Emit(1)
        clone.ExplosionParticles.Pulse2:Emit(1)
        clone.ExplosionParticles.Sparks.Enabled = true
    end)
    task.delay(1.5, function() -- line: 132
        -- upvalues: clone (copy)
        clone.ExplosionParticles.Sparks.Enabled = false
    end)
    task.delay(3.5, function() -- line: 135
        -- upvalues: clone (copy)
        clone:Destroy()
    end)
end

function self.refreshArmorModels(_, p12) -- line: 139
    -- upvalues: default (copy), KnitClient (copy), v1 (copy), Players (copy), InventoryEntity (copy), EntityUtil (copy), BedwarsKit (copy), ArmorSlot (copy)
    if KnitClient.Controllers.KitController:isUsingKit(Players.LocalPlayer, BedwarsKit.BIGMAN) or KnitClient.Controllers.KitController:isUsingKit(Players.LocalPlayer, BedwarsKit.VOID_KNIGHT) or KnitClient.Controllers.KitController:isUsingKit(Players.LocalPlayer, BedwarsKit.TINKER) then
        return nil
    end

    local v18 = EntityUtil:getEntity(p12)

    if v18 then
        local n2 = 0
        local v19 = false

        while true do
            if v19 then
                n2 += 1
            else
                v19 = true
            end

            if n2 < #v1.values(ArmorSlot) then
                local v20 = InventoryEntity:getEquippedValueName(v18:getInstance(), "ArmorInvItem_" .. tostring(n2))
                local v21 = v18:getInstance():WaitForChild(v20, 5)

                if v21 then
                    if KnitClient.Controllers.KitController:isUsingKit(Players.LocalPlayer, BedwarsKit.WARRIOR) then
                        local Value = v21.Value

                        if Value ~= nil then
                            Value = Value.Name
                        end

                        local diamond = string.find(Value, "diamond")

                        if diamond == 0 then
                            (function(p13, p14) -- line: 183
                                -- upvalues: v18 (copy)
                                if not p14 then
                                    v18:unequipArmorSlot(p13)

                                    return
                                end

                                local v23 = v18:getPlayer()

                                if v23 ~= nil then
                                    v23 = v23:GetAttribute("ArmorTrimType")
                                end

                                local v24 = v18:getPlayer()

                                if v24 ~= nil then
                                    v24 = v24:GetAttribute("ArmorTrimColor")
                                end

                                local v25 = v18:getPlayer()

                                if v25 ~= nil then
                                    v25 = v25:GetAttribute("ArmorTrimEffectRank")
                                end

                                v18:equipArmorItem(p14, p13, if v23 and v24 ~= nil and v25 ~= nil then {
                                    type = v23,
                                    color = v24,
                                    effectRank = v25
                                } else nil)
                            end)(n2, v21.Value)
                        elseif diamond == diamond and diamond then
                            break
                        else
                            (function(p15, p16) -- line: 183
                                -- upvalues: v18 (copy)
                                if not p16 then
                                    v18:unequipArmorSlot(p15)

                                    return
                                end

                                local v27 = v18:getPlayer()

                                if v27 ~= nil then
                                    v27 = v27:GetAttribute("ArmorTrimType")
                                end

                                local v28 = v18:getPlayer()

                                if v28 ~= nil then
                                    v28 = v28:GetAttribute("ArmorTrimColor")
                                end

                                local v29 = v18:getPlayer()

                                if v29 ~= nil then
                                    v29 = v29:GetAttribute("ArmorTrimEffectRank")
                                end

                                v18:equipArmorItem(p16, p15, if v27 and v28 ~= nil and v29 ~= nil then {
                                    type = v27,
                                    color = v28,
                                    effectRank = v29
                                } else nil)
                            end)(n2, v21.Value)
                        end
                    else
                        (function(p17, p18) -- line: 183
                            -- upvalues: v18 (copy)
                            if not p18 then
                                v18:unequipArmorSlot(p17)

                                return
                            end

                            local v31 = v18:getPlayer()

                            if v31 ~= nil then
                                v31 = v31:GetAttribute("ArmorTrimType")
                            end

                            local v32 = v18:getPlayer()

                            if v32 ~= nil then
                                v32 = v32:GetAttribute("ArmorTrimColor")
                            end

                            local v33 = v18:getPlayer()

                            if v33 ~= nil then
                                v33 = v33:GetAttribute("ArmorTrimEffectRank")
                            end

                            v18:equipArmorItem(p18, p17, if v31 and v32 ~= nil and v33 ~= nil then {
                                type = v31,
                                color = v32,
                                effectRank = v33
                            } else nil)
                        end)(n2, v21.Value)
                    end
                else
                    default.Warn("ArmorAugmentManagerController: \"" .. v20 .. "\" did not appear under " .. v18:getInstance():GetFullName())
                end

                continue
            end

            return
        end
    end

    return nil
end

KnitClient.CreateController(self.new())

return {
    AUGMENT_UPGRADE_EFFECT_DURATION = 0.5
}
