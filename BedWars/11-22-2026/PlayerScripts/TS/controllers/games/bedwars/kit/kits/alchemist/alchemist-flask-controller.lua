-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AbilityState, AudioManager = out.AudioCategory, out.AbilityState, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "alchemist", "alchemist-flask-stage")
local ALCHEMIST_FLASK_BREW_SEQ_ATTR, ALCHEMIST_FLASK_STAGE_ATTR, countStagedIngredient, parseAlchemistFlaskStage = v1.ALCHEMIST_FLASK_BREW_SEQ_ATTR, v1.ALCHEMIST_FLASK_STAGE_ATTR, v1.countStagedIngredient, v1.parseAlchemistFlaskStage
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local AlchemistRecipeSidebar = RuntimeLib.import(script, script.Parent, "ui", "alchemist-recipe-sidebar").AlchemistRecipeSidebar
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 30
        return "AlchemistFlaskController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 36
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 40
    -- upvalues: Maid (copy), HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "AlchemistFlaskController"
    p1.maid = Maid.new()
end

function self.KnitStart(p2) -- line: 45
    -- upvalues: HandKnitController (copy)
    HandKnitController.KnitStart(p2)
end

function self.isRelevantItem(_, p4) -- line: 48
    -- upvalues: ItemType (copy)
    if p4.itemType == ItemType.ALCHEMIST_FLASK then
        return true
    end

    return p4.tool.Name == ItemType.ALCHEMIST_FLASK
end

function self.onEnable(p5, _, _) -- line: 51
    -- upvalues: Flamework (copy), AudioCategory (copy), AbilityState (copy), AudioManager (copy), src (copy), default (copy), Players (copy), ClientSyncEvents (copy), AbilityId (copy), ALCHEMIST_FLASK_BREW_SEQ_ATTR (copy), ALCHEMIST_FLASK_STAGE_ATTR (copy), countStagedIngredient (copy), parseAlchemistFlaskStage (copy), InventoryUtil (copy), getItemMeta (copy), ItemType (copy), GameSound (copy), AlchemistRecipeSidebar (copy)
    p5:setupYield(function() -- line: 52
        -- upvalues: p5 (copy), Flamework (copy), AudioCategory (copy), AbilityState (copy), AudioManager (copy), src (copy), default (copy), Players (copy), ClientSyncEvents (copy), AbilityId (copy), ALCHEMIST_FLASK_BREW_SEQ_ATTR (copy), ALCHEMIST_FLASK_STAGE_ATTR (copy), countStagedIngredient (copy), parseAlchemistFlaskStage (copy), InventoryUtil (copy), getItemMeta (copy), ItemType (copy), GameSound (copy), AlchemistRecipeSidebar (copy)
        local v4 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

        if v4 then
            local function v5() -- line: 58
                -- upvalues: Players (copy), ALCHEMIST_FLASK_STAGE_ATTR (copy), parseAlchemistFlaskStage (copy)
                return parseAlchemistFlaskStage(Players.LocalPlayer:GetAttribute(ALCHEMIST_FLASK_STAGE_ATTR))
            end

            local function v6() -- line: 61
                -- upvalues: Players (copy), ALCHEMIST_FLASK_BREW_SEQ_ATTR (copy)
                local Attribute = Players.LocalPlayer:GetAttribute(ALCHEMIST_FLASK_BREW_SEQ_ATTR)

                if type(Attribute) == "number" then
                    return Attribute
                end

                return 0
            end

            local function v7() -- line: 65
                -- upvalues: Players (copy), InventoryUtil (copy), ItemType (copy)
                return {
                    wildFlowerCount = InventoryUtil.getAmount(Players.LocalPlayer, ItemType.WILD_FLOWER),
                    mushroomsCount = InventoryUtil.getAmount(Players.LocalPlayer, ItemType.MUSHROOMS),
                    thornsCount = InventoryUtil.getAmount(Players.LocalPlayer, ItemType.THORNS)
                }
            end

            AudioManager:playAudio(GameSound.UI_OPEN)

            local v8 = #parseAlchemistFlaskStage(Players.LocalPlayer:GetAttribute(ALCHEMIST_FLASK_STAGE_ATTR))
            local Attribute = Players.LocalPlayer:GetAttribute(ALCHEMIST_FLASK_BREW_SEQ_ATTR)
            local v9 = if type(Attribute) == "number" then Attribute else 0
            local t4 = {
                stagedIngredients = parseAlchemistFlaskStage(Players.LocalPlayer:GetAttribute(ALCHEMIST_FLASK_STAGE_ATTR))
            }

            for v10, v11 in v7() do
                t4[v10] = v11
            end

            local v12 = src.mount(src.createElement(AlchemistRecipeSidebar, t4), v4)

            local function v13() -- line: 83
                -- upvalues: v7 (copy), v12 (copy), src (copy), Players (copy), ALCHEMIST_FLASK_STAGE_ATTR (copy), parseAlchemistFlaskStage (copy), AlchemistRecipeSidebar (copy)
                local t5 = {
                    stagedIngredients = parseAlchemistFlaskStage(Players.LocalPlayer:GetAttribute(ALCHEMIST_FLASK_STAGE_ATTR))
                }

                for v14, v15 in v7() do
                    t5[v14] = v15
                end

                src.update(v12, src.createElement(AlchemistRecipeSidebar, t5))
            end

            local connection = Players.LocalPlayer:GetAttributeChangedSignal(ALCHEMIST_FLASK_STAGE_ATTR):Connect(function() -- line: 93
                -- upvalues: v8 (ref), v13 (copy), AudioCategory (copy), AudioManager (copy), Players (copy), ALCHEMIST_FLASK_STAGE_ATTR (copy), parseAlchemistFlaskStage (copy), GameSound (copy)
                local v16 = parseAlchemistFlaskStage(Players.LocalPlayer:GetAttribute(ALCHEMIST_FLASK_STAGE_ATTR))

                if #v16 > v8 then
                    AudioManager:playAudio(GameSound.DEPOSIT_BEE, {
                        category = AudioCategory.EFFECTS
                    })
                end

                v8 = #v16
                v13()
            end)
            local connection2 = Players.LocalPlayer:GetAttributeChangedSignal(ALCHEMIST_FLASK_BREW_SEQ_ATTR):Connect(function() -- line: 103
                -- upvalues: v9 (ref), v13 (copy), AudioCategory (copy), AudioManager (copy), Players (copy), ALCHEMIST_FLASK_BREW_SEQ_ATTR (copy), GameSound (copy)
                local Attribute = Players.LocalPlayer:GetAttribute(ALCHEMIST_FLASK_BREW_SEQ_ATTR)

                if type(Attribute) ~= "number" then
                    Attribute = 0
                end

                if v9 < Attribute then
                    AudioManager:playAudio(GameSound.WAND_BUBBLE_SPAWN, {
                        category = AudioCategory.EFFECTS
                    })
                end

                v9 = Attribute
                v13()
            end)
            local v17 = ClientSyncEvents.ItemAdded:connect(function() -- line: 113
                -- upvalues: v13 (copy)
                return v13()
            end)
            local v18 = ClientSyncEvents.ItemRemoved:connect(function() -- line: 116
                -- upvalues: v13 (copy)
                return v13()
            end)
            local v19 = ClientSyncEvents.NewHandItem:connect(function() -- line: 119
                -- upvalues: v13 (copy)
                return v13()
            end)
            local image = getItemMeta(ItemType.WILD_FLOWER).image

            if image == nil then
                image = ""
            end

            local image2 = getItemMeta(ItemType.MUSHROOMS).image

            if image2 == nil then
                image2 = ""
            end

            local image3 = getItemMeta(ItemType.THORNS).image

            if image3 == nil then
                image3 = ""
            end

            p5.maid:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.ALCHEMIST_ADD_FLOWER, {
                abilityType = "KitPrimary",
                abilityButton = {
                    icon = image,
                    stateColors = {
                        [AbilityState.READY] = Color3.fromRGB(72, 120, 168)
                    }
                }
            }):expect())
            p5.maid:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.ALCHEMIST_ADD_MUSHROOMS, {
                abilityType = "KitSecondary",
                abilityButton = {
                    icon = image2,
                    stateColors = {
                        [AbilityState.READY] = Color3.fromRGB(72, 120, 168)
                    }
                }
            }):expect())
            p5.maid:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.ALCHEMIST_ADD_THORNS, {
                abilityType = "KitTertiary",
                abilityButton = {
                    icon = image3,
                    stateColors = {
                        [AbilityState.READY] = Color3.fromRGB(72, 120, 168)
                    }
                }
            }):expect())

            local function v20(p8) -- line: 164
                -- upvalues: AbilityId (copy), ItemType (copy)
                if p8 == AbilityId.ALCHEMIST_ADD_FLOWER then
                    return ItemType.WILD_FLOWER
                end

                if p8 == AbilityId.ALCHEMIST_ADD_MUSHROOMS then
                    return ItemType.MUSHROOMS
                end

                return if p8 == AbilityId.ALCHEMIST_ADD_THORNS then ItemType.THORNS else nil
            end

            p5.maid:GiveTask(ClientSyncEvents.CanUseLocalAbility:connect(function(p9) -- line: 178
                -- upvalues: v20 (copy), Players (copy), AbilityId (copy), ALCHEMIST_FLASK_STAGE_ATTR (copy), countStagedIngredient (copy), parseAlchemistFlaskStage (copy), InventoryUtil (copy), ItemType (copy)
                if p9.ability ~= AbilityId.ALCHEMIST_ADD_FLOWER and p9.ability ~= AbilityId.ALCHEMIST_ADD_MUSHROOMS and p9.ability ~= AbilityId.ALCHEMIST_ADD_THORNS then
                    return nil
                end

                if p9.userCharacter == Players.LocalPlayer.Character then
                    local v21 = v20(p9.ability)

                    if v21 ~= nil then
                        local hand = InventoryUtil.getInventory(Players.LocalPlayer).hand

                        if hand ~= nil then
                            hand = hand.itemType
                        end

                        if hand == ItemType.ALCHEMIST_FLASK then
                            local v23 = countStagedIngredient(parseAlchemistFlaskStage(Players.LocalPlayer:GetAttribute(ALCHEMIST_FLASK_STAGE_ATTR)), v21)

                            if not InventoryUtil.hasEnough(Players.LocalPlayer, v21, v23 + 1) then
                                p9:setCancelled(true)
                            end

                            return
                        end

                        p9:setCancelled(true)
                    end
                end

                return nil
            end))

            return function() -- line: 204
                -- upvalues: v12 (copy), connection (copy), connection2 (copy), v17 (copy), v18 (copy), v19 (copy), src (copy)
                connection:Disconnect()
                connection2:Disconnect()
                v17:Destroy()
                v18:Destroy()
                v19:Destroy()
                src.unmount(v12)
            end
        end

        default.Warn("Timed out waiting for " .. Players.LocalPlayer:GetFullName() .. ".PlayerGui")

        return function() -- line: 56
        end
    end)
end

function self.onDisable(p10) -- line: 214
    p10.maid:DoCleaning()
end

KnitClient.CreateController(self.new())

return nil
