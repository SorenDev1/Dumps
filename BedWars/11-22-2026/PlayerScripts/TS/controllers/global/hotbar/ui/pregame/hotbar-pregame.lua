-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Button, DeviceUtil, Empty = out.Button, out.DeviceUtil, out.Empty
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local _ = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weapon-util")
local KitWithCustomWeapon, WeaponType = v1.KitWithCustomWeapon, v1.WeaponType
local HotbarKitViewport = RuntimeLib.import(script, script.Parent.Parent, "kit", "hotbar-kit-viewport").HotbarKitViewport
local WeaponViewport = RuntimeLib.import(script, script.Parent.Parent, "weapon-selection", "weapon-viewport").WeaponViewport

local function v2(p1, p2) -- line: 24
    -- upvalues: Flamework (copy), Button (copy), DeviceUtil (copy), Empty (copy), KnitClient (copy), src (copy), ClientStore (copy), BedwarsAppIds (copy), GameType (copy), getQueueMeta (copy), QueueType (copy), BedwarsKit (copy), KitWithCustomWeapon (copy), WeaponType (copy), HotbarKitViewport (copy), WeaponViewport (copy)
    local _, _ = p2.useState, p2.useEffect

    if p1.QueueType == nil then
        return src.createFragment()
    end

    local v3 = getQueueMeta(p1.QueueType)
    local v4 = p1.QueueType or KnitClient.Controllers.MatchController:getQueueType()
    local v5 = v4 ~= QueueType.CUSTOM_KIT_CREATION and v4 ~= QueueType.CUSTOM_KIT and v4 ~= QueueType.TRAINING_ROOM and not p1.store.Game.kitSelectionEnded
    local weapon = ClientStore:getState().Bedwars.weapon
    local v7 = KitWithCustomWeapon[ClientStore:getState().Bedwars.kit or BedwarsKit.NONE] == nil
    local t1 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Modal = false,
        Size = UDim2.fromScale(1, DeviceUtil.isSmallScreen() and 0.7 or 0.5),
        Position = UDim2.fromScale(0.5, -0.5),
        AnchorPoint = Vector2.new(0.5, 1)
    }
    local t2 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Center",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 3)
        })
    }
    local _ = #t2
    local t3 = {
        LayoutOrder = 0,
        Size = UDim2.fromScale(1, 1)
    }
    local t4 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Center",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder"
        })
    }
    local v8 = #t4
    local v9 = v5 and src.createElement(Button, {
        Text = "<b>KITS</b>",
        LayoutOrder = 10,
        OnClick = function() -- OnClick | line: 70
            -- upvalues: v3 (copy), Flamework (copy), KnitClient (copy), ClientStore (copy), BedwarsAppIds (copy), GameType (copy)
            if ClientStore:getState().Game.kitSelectionEnded then
                return nil
            end

            if v3.game == GameType.COMBINED_KIT then
                KnitClient.Controllers.CombinedKitDraftController:mountUI()
            else
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.KIT_SHOP_APP, {
                    SelectedKit = ClientStore:getState().Bedwars.kit
                })
            end
        end,
        Size = UDim2.fromScale(0.28, 1)
    }, {
        src.createElement(HotbarKitViewport, {
            store = p1.store,
            Size = UDim2.fromScale(1.5, 1.5),
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.fromScale(0.02, 0.48)
        }),
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 3.795918367346939,
            DominantAxis = "Height"
        })
    })

    if v9 then
        t4[v8 + 1] = v9
    end

    local v10 = #t4

    v5 = v5 and v3.enableWeapons and src.createElement(Empty, {
        LayoutOrder = 10,
        Size = UDim2.fromScale(0.14, 1)
    })

    if v5 then
        t4[v10 + 1] = v5
    end

    local v11 = #t4
    local enableWeapons = v3.enableWeapons

    if enableWeapons then
        local t6 = {
            LayoutOrder = 10,
            Text = v7 and "<b>Weapons</b>" or "<b>Unavailable For Kit</b>",
            OnClick = function() -- OnClick | line: 112
                -- upvalues: Flamework (copy), BedwarsAppIds (copy)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.WEAPON_SELECTION_APP, {})
            end,
            Size = UDim2.fromScale(0.28, 1),
            Interactable = v7
        }
        local t7 = {}
        local v12 = #t7

        v7 = v7 and src.createElement(WeaponViewport, {
            WeaponType = weapon or WeaponType.SWORD,
            Size = UDim2.fromScale(0.4, 1.75),
            Position = UDim2.fromScale(-0.1, -0.8),
            image = nil
        })

        if v7 then
            t7[v12 + 1] = v7
        end

        t7[#t7 + 1] = src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 3.795918367346939,
            DominantAxis = "Height"
        })
        enableWeapons = src.createElement(Button, t6, t7)
    end

    if enableWeapons then
        t4[v11 + 1] = enableWeapons
    end

    t2.SpectatorBar = src.createElement(Empty, t3, t4)

    return src.createElement("ImageButton", t1, t2)
end

local v13 = src2.new(src)(v2)

return {
    HotbarPregame = src3.connect(function(p3, p4) -- line: 144
        local t9 = {}

        for v14, v15 in p4 do
            t9[v14] = v15
        end

        t9.store = p3
        t9.QueueType = p3.Game.queueType

        return t9
    end)(v13)
}
