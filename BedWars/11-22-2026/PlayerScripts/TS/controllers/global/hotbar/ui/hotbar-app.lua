-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, DeviceUtil, Empty, GamepadAbilityUIContainer = out.AudioCategory, out.DeviceUtil, out.Empty, out.GamepadAbilityUIContainer
local RandomUtil, AudioManager = out.RandomUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, UserInputService = services.Players, services.UserInputService
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local EventUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-utils").EventUtil
local QueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").QueueMeta
local ArmorSlot = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "armor-slot").ArmorSlot
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local KeybindDefaults = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "keybind", "keybind-defaults").KeybindDefaults
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local Setting = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "settings", "settings-types").Setting
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local HotbarCustomMatchSection = RuntimeLib.import(script, script.Parent.Parent.Parent, "creative", "custom-match", "hotbar-custom-match-section").HotbarCustomMatchSection
local ItemViewport = RuntimeLib.import(script, script.Parent.Parent.Parent, "inventory", "ui", "item-viewport").ItemViewport
local HotbarHealthbar = RuntimeLib.import(script, script.Parent, "healthbar", "hotbar-healthbar").HotbarHealthbar
local HotbarItemNameDisplay = RuntimeLib.import(script, script.Parent, "hotbar-item-name-display").HotbarItemNameDisplay
local HotbarOpenInventory = RuntimeLib.import(script, script.Parent, "hotbar-open-inventory").HotbarOpenInventory
local HotbarResourceDisplay = RuntimeLib.import(script, script.Parent, "hotbar-resource-display").HotbarResourceDisplay
local HotbarTeamEventCollectableDisplay = RuntimeLib.import(script, script.Parent, "hotbar-team-event-collectable-display").HotbarTeamEventCollectableDisplay
local HotbarTile = RuntimeLib.import(script, script.Parent, "hotbar-tile").HotbarTile
local HotbarPregame = RuntimeLib.import(script, script.Parent, "pregame", "hotbar-pregame").HotbarPregame
local HotbarSpectatorSection = RuntimeLib.import(script, script.Parent, "spectate", "hotbar-spectator-section").HotbarSpectatorSection
local t1 = {
    Enum.KeyCode.One,
    Enum.KeyCode.Two,
    Enum.KeyCode.Three,
    Enum.KeyCode.Four,
    Enum.KeyCode.Five,
    Enum.KeyCode.Six,
    Enum.KeyCode.Seven,
    Enum.KeyCode.Eight,
    Enum.KeyCode.Nine,
    Enum.KeyCode.Zero
}
local t2 = {}
local self = setmetatable({}, {
    __index = t2
})

self.PARTY = 0
t2[0] = "PARTY"
self.SPECTATOR = 1
t2[1] = "SPECTATOR"
self.HEALTHBAR = 2
t2[2] = "HEALTHBAR"
self.CUSTOM_MATCH_PREGAME = 3
t2[3] = "CUSTOM_MATCH_PREGAME"
self.POST_GAME = 4
t2[4] = "POST_GAME"
self.PRE_GAME = 5
t2[5] = "PRE_GAME"

local function v3(p1, p2) -- line: 62
    -- upvalues: Flamework (copy), AudioCategory (copy), DeviceUtil (copy), Empty (copy), GamepadAbilityUIContainer (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), v1 (copy), Maid (copy), src (copy), Players (copy), UserInputService (copy), ClientStore (copy), BedwarsAppIds (copy), EventUtil (copy), QueueMeta (copy), ArmorSlot (copy), getItemMeta (copy), KeybindDefaults (copy), MatchState (copy), default (copy), Setting (copy), GameSound (copy), PlaceUtil (copy), HotbarCustomMatchSection (copy), ItemViewport (copy), HotbarHealthbar (copy), HotbarItemNameDisplay (copy), HotbarOpenInventory (copy), HotbarResourceDisplay (copy), HotbarTeamEventCollectableDisplay (copy), HotbarTile (copy), HotbarPregame (copy), HotbarSpectatorSection (copy), t1 (copy), self (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v4, v5 = useState(ClientStore:getState().Settings[Setting.SHOW_RESOURCES_IN_HUD])
    local v6, v7 = useState(nil)

    useEffect(function() -- line: 67
        -- upvalues: v5 (copy), v7 (copy), DeviceUtil (copy), Maid (copy), Players (copy), ClientStore (copy), Setting (copy)
        local v8 = Maid.new()

        if DeviceUtil.isHoarceKat() then
            return nil
        end

        v7((Players.LocalPlayer:GetAttribute("TutorialHighlightedSlot")))
        v8:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal("TutorialHighlightedSlot"):Connect(function() -- line: 74
            -- upvalues: v7 (copy), Players (copy)
            local TutorialHighlightedSlot = Players.LocalPlayer:GetAttribute("TutorialHighlightedSlot")

            if TutorialHighlightedSlot == nil then
                TutorialHighlightedSlot = -1
            end

            v7(TutorialHighlightedSlot)
        end))

        local v9 = ClientStore.changed:connect(function(p3, p4) -- line: 82
            -- upvalues: v5 (copy), Setting (copy)
            if p3.Settings[Setting.SHOW_RESOURCES_IN_HUD] ~= p4.Settings[Setting.SHOW_RESOURCES_IN_HUD] then
                v5(p3.Settings[Setting.SHOW_RESOURCES_IN_HUD])
            end
        end)

        v8:GiveTask(function() -- line: 87
            -- upvalues: v9 (copy)
            return v9:disconnect()
        end)

        return function() -- line: 90
            -- upvalues: v8 (copy)
            v8:DoCleaning()
        end
    end, { v6 })

    local v10 = if p1.QueueType then QueueMeta[p1.QueueType] else nil
    local HEALTHBAR = self.HEALTHBAR

    if p1.store.App.showHotbarPartyControls then
        HEALTHBAR = self.PARTY
    elseif p1.store.Game.customMatch and p1.store.Game.matchState == MatchState.PRE and not p1.store.Game.pregameVotingEnabled then
        HEALTHBAR = self.CUSTOM_MATCH_PREGAME
    elseif p1.store.Game.spectating then
        HEALTHBAR = self.SPECTATOR
    elseif p1.store.Game.matchState == MatchState.PRE and PlaceUtil.isGameServer() and v10 and not v10.noKits then
        HEALTHBAR = self.PRE_GAME
    end

    if p1.store.Game.matchState == MatchState.POST then
        HEALTHBAR = self.POST_GAME
    end

    local armor = p1.store.Inventory.observedInventory.inventory.armor
    local v11 = if DeviceUtil.isHoarceKat() then nil else KnitClient.Controllers.InventoryController:getEquippedArmor(armor)
    local v12 = if DeviceUtil.isHoarceKat() then nil else KnitClient.Controllers.KeybindLoadController:getKeybinds()
    local keyboard

    if v12 ~= nil then
        keyboard = v12.keyboard

        if keyboard ~= nil then
            keyboard = keyboard.controlActions.HotbarSlot1
        end
    else
        keyboard = v12
    end

    if keyboard == nil then
        keyboard = KeybindDefaults.KEYBOARD_KEYBINDS.controlActions.HotbarSlot1
    end

    local keyboard2

    if v12 ~= nil then
        keyboard2 = v12.keyboard

        if keyboard2 ~= nil then
            keyboard2 = keyboard2.controlActions.HotbarSlot2
        end
    else
        keyboard2 = v12
    end

    if keyboard2 == nil then
        keyboard2 = KeybindDefaults.KEYBOARD_KEYBINDS.controlActions.HotbarSlot1
    end

    local keyboard3

    if v12 ~= nil then
        keyboard3 = v12.keyboard

        if keyboard3 ~= nil then
            keyboard3 = keyboard3.controlActions.HotbarSlot3
        end
    else
        keyboard3 = v12
    end

    if keyboard3 == nil then
        keyboard3 = KeybindDefaults.KEYBOARD_KEYBINDS.controlActions.HotbarSlot1
    end

    local keyboard4

    if v12 ~= nil then
        keyboard4 = v12.keyboard

        if keyboard4 ~= nil then
            keyboard4 = keyboard4.controlActions.HotbarSlot4
        end
    else
        keyboard4 = v12
    end

    if keyboard4 == nil then
        keyboard4 = KeybindDefaults.KEYBOARD_KEYBINDS.controlActions.HotbarSlot1
    end

    local keyboard5

    if v12 ~= nil then
        keyboard5 = v12.keyboard

        if keyboard5 ~= nil then
            keyboard5 = keyboard5.controlActions.HotbarSlot5
        end
    else
        keyboard5 = v12
    end

    if keyboard5 == nil then
        keyboard5 = KeybindDefaults.KEYBOARD_KEYBINDS.controlActions.HotbarSlot1
    end

    local keyboard6

    if v12 ~= nil then
        keyboard6 = v12.keyboard

        if keyboard6 ~= nil then
            keyboard6 = keyboard6.controlActions.HotbarSlot6
        end
    else
        keyboard6 = v12
    end

    if keyboard6 == nil then
        keyboard6 = KeybindDefaults.KEYBOARD_KEYBINDS.controlActions.HotbarSlot1
    end

    local keyboard7

    if v12 ~= nil then
        keyboard7 = v12.keyboard

        if keyboard7 ~= nil then
            keyboard7 = keyboard7.controlActions.HotbarSlot7
        end
    else
        keyboard7 = v12
    end

    if keyboard7 == nil then
        keyboard7 = KeybindDefaults.KEYBOARD_KEYBINDS.controlActions.HotbarSlot1
    end

    local keyboard8

    if v12 ~= nil then
        keyboard8 = v12.keyboard

        if keyboard8 ~= nil then
            keyboard8 = keyboard8.controlActions.HotbarSlot8
        end
    else
        keyboard8 = v12
    end

    if keyboard8 == nil then
        keyboard8 = KeybindDefaults.KEYBOARD_KEYBINDS.controlActions.HotbarSlot1
    end

    if v12 ~= nil then
        v12 = v12.keyboard

        if v12 ~= nil then
            v12 = v12.controlActions.HotbarSlot9
        end
    end

    if v12 == nil then
        v12 = KeybindDefaults.KEYBOARD_KEYBINDS.controlActions.HotbarSlot1
    end

    local t5 = {
        keyboard,
        keyboard2,
        keyboard3,
        keyboard4,
        keyboard5,
        keyboard6,
        keyboard7,
        keyboard8,
        v12
    }
    local v13 = #EventUtil.getActiveTeamEvents() > 0 and not p1.store.Game.customMatch and PlaceUtil.isGameServer() and EventUtil.isEventRunning(EventUtil.getActiveTeamEvents()[1])
    local t6 = {
        DisplayOrder = 10
    }
    local t7 = {}
    local v14 = #t7
    local t8 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(0.6, DeviceUtil.isSmallScreen() and 0.13 or 0.08),
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.fromScale(0.5, DeviceUtil.isSmallScreen() and 0.95 or 0.99)
    }
    local t9 = {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 9
        })
    }
    local v15 = #t9
    local v16 = HEALTHBAR == self.SPECTATOR and src.createElement(HotbarSpectatorSection)

    if v16 then
        t9[v15 + 1] = v16
    end

    local v17 = #t9
    local v18 = HEALTHBAR == self.HEALTHBAR and src.createElement(HotbarHealthbar)

    if v18 then
        t9[v17 + 1] = v18
    end

    local v19 = #t9
    local v20 = HEALTHBAR == self.CUSTOM_MATCH_PREGAME and src.createElement(HotbarCustomMatchSection, {
        AppId = "HotbarCustomMatchSection"
    })

    if v20 then
        t9[v19 + 1] = v20
    end

    local v21 = #t9
    local v22 = HEALTHBAR == self.POST_GAME and src.createElement(HotbarSpectatorSection, {
        HideSpectating = true
    })

    if v22 then
        t9[v21 + 1] = v22
    end

    local v23 = #t9
    local v24 = HEALTHBAR == self.PRE_GAME and src.createElement(HotbarPregame)

    if v24 then
        t9[v23 + 1] = v24
    end

    local v25 = #t9

    if v11 then
        local v26 = v1.entries(ArmorSlot)
        local v27 = v11

        local function v28(p5) -- line: 265
            -- upvalues: v27 (copy), Empty (copy), v1 (copy), src (copy), ArmorSlot (copy), ItemViewport (copy)
            local _ = p5[1]
            local v29 = p5[2]
            local v30 = v27[v29]

            if v30 then
                return (src.createElement(ItemViewport, {
                    SizeConstraint = "RelativeXY",
                    ItemType = v30,
                    Size = UDim2.fromScale(1, 1 / #v1.keys(ArmorSlot)),
                    LayoutOrder = v29
                }, {
                    src.createElement("UIAspectRatioConstraint", {
                        AspectRatio = 1
                    })
                }))
            end

            return (src.createElement(Empty, {
                SizeConstraint = "RelativeXY",
                Size = UDim2.fromScale(1, 1 / #v1.keys(ArmorSlot)),
                LayoutOrder = v29
            }))
        end

        v11 = table.create(#v26)

        for v31, v32 in v26 do
            v11[v31] = v28(v32, v31 - 1, v26)
        end
    end

    local t10 = {
        Size = UDim2.fromScale(0.07, 1.5),
        Position = UDim2.fromScale(-0.08, 1),
        AnchorPoint = Vector2.new(1, 1)
    }
    local t11 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            HorizontalAlignment = "Center",
            VerticalAlignment = "Center"
        })
    }
    local v33 = #t11

    if v11 then
        for v34, v35 in v11 do
            t11[v33 + v34] = v35
        end
    end

    t9[v25 + 1] = src.createElement(Empty, t10, t11)

    local hotbar = p1.store.Inventory.observedInventory.hotbar

    local function v36(p6, p7) -- line: 313
        -- upvalues: p1 (copy), v6 (copy), t5 (copy), Flamework (copy), AudioCategory (copy), DeviceUtil (copy), RandomUtil (copy), AudioManager (copy), src (copy), Players (copy), ClientStore (copy), BedwarsAppIds (copy), getItemMeta (copy), default (copy), GameSound (copy), HotbarTile (copy), t1 (copy)
        local v37 = t5[p7 + 1]
        local v38

        for v39, v40 in t1 do
            local _ = v39 - 1

            if v40 == v37 == true then
                v38 = v40
                break
            end

            v38 = nil
        end

        local v41 = not not v38
        local v43 = tostring(p7 + 1)

        if not DeviceUtil.isHoarceKat() then
            v43 = if v41 then tostring(t5[p7 + 1].Value - 48) else t5[p7 + 1].Name
        end

        return src.createElement(HotbarTile, {
            HotbarSlot = p6,
            SlotNumber = p7,
            Keybind = v43,
            LayoutOrder = p7,
            Selected = p7 == p1.store.Inventory.observedInventory.hotbarSlot,
            HighlightedSlot = v6 ~= nil and p7 == v6,
            store = p1.store,
            OnClick = function() -- OnClick | line: 344
                -- upvalues: p6 (copy), p7 (copy), Flamework (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), Players (copy), ClientStore (copy), BedwarsAppIds (copy), getItemMeta (copy), default (copy), GameSound (copy)
                local v45 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController")
                local v46 = v45:isAppOpen(BedwarsAppIds.INVENTORY)

                if v45:isAppOpen(BedwarsAppIds.CHEST_INVENTORY) then
                    if p6.item and p6.item.tool then
                        local Character = Players.LocalPlayer.Character

                        if Character ~= nil then
                            Character = Character:FindFirstChild("ObservedChestFolder")
                        end

                        if if Character == nil then Character else Character.Value then
                            default.Client:GetNamespace("Inventory"):Get("ChestGiveItem"):CallServer(Character.Value, p6.item.tool)
                            ClientStore:dispatch({
                                type = "InventoryRemoveFromHotbar",
                                slot = p7
                            })
                        end
                    end
                elseif v46 then
                    if p6.item then
                        local v47 = getItemMeta(p6.item.itemType)

                        if v47.armor and ClientStore:getState().Inventory.observedInventory.inventory.armor[v47.armor.slot + 1] == "empty" then
                            ClientStore:dispatch({
                                type = "InventorySetArmorItem",
                                item = p6.item,
                                armorSlot = v47.armor.slot
                            })
                            AudioManager:playAudio(RandomUtil.fromList(GameSound.ARMOR_EQUIP), {
                                category = AudioCategory.UI
                            })

                            return nil
                        end

                        if v47.backpack and ClientStore:getState().Inventory.observedInventory.inventory.backpack == nil then
                            ClientStore:dispatch({
                                type = "InventorySetBackpack",
                                item = p6.item
                            })
                            AudioManager:playAudio(RandomUtil.fromList(GameSound.ARMOR_EQUIP), {
                                category = AudioCategory.UI
                            })

                            return nil
                        end
                    end

                    ClientStore:dispatch({
                        type = "InventoryRemoveFromHotbar",
                        slot = p7
                    })
                else
                    ClientStore:dispatch({
                        type = "InventorySelectHotbarSlot",
                        slot = p7
                    })
                end
            end
        })
    end

    local v48 = table.create(#hotbar)

    for v49, v50 in hotbar do
        v48[v49] = v36(v50, v49 - 1, hotbar)
    end

    local t13 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(0.5, 1),
        AnchorPoint = Vector2.new(0.5, 1),
        Visible = HEALTHBAR ~= self.SPECTATOR and HEALTHBAR ~= self.POST_GAME
    }
    local t14 = {
        ItemsHotbarListLayout = src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            SortOrder = "LayoutOrder",
            HorizontalAlignment = "Center"
        })
    }
    local v51 = #t14

    for v52, v53 in v48 do
        t14[v51 + v52] = v53
    end

    local v54 = #t14
    local v55 = not DeviceUtil.isHoarceKat() and src.createElement(HotbarOpenInventory, {
        LayoutOrder = 20,
        store = p1.store
    })

    if v55 then
        t14[v54 + 1] = v55
    end

    t9.ItemsHotbar = src.createElement("Frame", t13, t14)
    t9[v25 + 2] = src.createElement(HotbarItemNameDisplay, {
        store = p1.store
    })

    if v4 then
        v4 = HEALTHBAR ~= self.SPECTATOR and HEALTHBAR ~= self.POST_GAME and src.createElement(HotbarResourceDisplay, {
            ObservedInventory = p1.store.Inventory.observedInventory
        })
    end

    if v4 then
        t9[v25 + 3] = v4
    end

    local v56 = #t9
    local v57 = v13 and src.createElement(HotbarTeamEventCollectableDisplay, {
        EventType = EventUtil.getActiveTeamEvents()[1]
    })

    if v57 then
        t9[v56 + 1] = v57
    end

    local v58 = #t9
    local v59 = #UserInputService:GetConnectedGamepads() ~= 0 and src.createElement(Empty, {
        Size = UDim2.fromScale(1, 1)
    }, {
        src.createElement(GamepadAbilityUIContainer, {
            AbilitySectionType = "Secondary",
            Position = UDim2.new(-0.4, 0, -1, 0)
        }),
        src.createElement(GamepadAbilityUIContainer, {
            AbilitySectionType = "Primary",
            Position = UDim2.new(1.2, 0, -1, 0)
        })
    })

    if v59 then
        t9[v58 + 1] = v59
    end

    t7[v14 + 1] = src.createElement("Frame", t8, t9)

    return src.createElement("ScreenGui", t6, t7)
end

local v60 = src2.new(src)(v3)

return {
    HotbarApp = src3.connect(function(p8, p9) -- line: 482
        local t15 = {}

        for v61, v62 in p9 do
            t15[v61] = v62
        end

        t15.store = p8
        t15.QueueType = p8.Game.queueType

        return t15
    end)(v60)
}
