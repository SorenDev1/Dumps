-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DarkBackground, DeviceUtil, Empty, EmptyButton = out.DarkBackground, out.DeviceUtil, out.Empty, out.EmptyButton
local SlideIn, AudioManager = out.SlideIn, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local BedwarsShop = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "bedwars-shop").BedwarsShop
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local BEGINNER_TUTORIAL_SHOP_TARGET_ATTRIBUTE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "tutorial", "beginner-tutorial-shop").BEGINNER_TUTORIAL_SHOP_TARGET_ATTRIBUTE
local ShopItemList = RuntimeLib.import(script, script.Parent, "shop-items", "shop-item-list").ShopItemList
local BedwarsItemShopLeft = RuntimeLib.import(script, script.Parent, "shop-left", "shop-left").BedwarsItemShopLeft
local ShopDisruptionTop = RuntimeLib.import(script, script.Parent, "toolbar", "shop-disruption-top").ShopDisruptionTop
local ShopToolbar = RuntimeLib.import(script, script.Parent, "toolbar", "shop-toolbar").ShopToolbar

local function v1(p1, p2) -- line: 24
    -- upvalues: RuntimeLib (copy), Flamework (copy), DarkBackground (copy), DeviceUtil (copy), Empty (copy), EmptyButton (copy), SlideIn (copy), AudioManager (copy), KnitClient (copy), src (copy), Players (copy), getQueueMeta (copy), BedwarsShop (copy), GameSound (copy), BEGINNER_TUTORIAL_SHOP_TARGET_ATTRIBUTE (copy), ShopItemList (copy), BedwarsItemShopLeft (copy), ShopDisruptionTop (copy), ShopToolbar (copy)
    local useEffect, useMemo = p2.useEffect, p2.useMemo
    local v2, v3 = p2.useState((useMemo(function() -- line: 28
        -- upvalues: p1 (copy), DeviceUtil (copy), Players (copy), BedwarsShop (copy), BEGINNER_TUTORIAL_SHOP_TARGET_ATTRIBUTE (copy)
        if DeviceUtil.isHoarceKat() then
            return nil
        end

        local v4 = BedwarsShop.getShop(Players.LocalPlayer, p1.shopId, true)
        local Attribute = Players.LocalPlayer:GetAttribute(BEGINNER_TUTORIAL_SHOP_TARGET_ATTRIBUTE)
        local v5

        for v6, v7 in v4 do
            local _ = v6 - 1

            if v7.itemType == Attribute == true then
                v5 = v7
                break
            end

            v5 = nil
        end

        if v5 == nil then
            v5 = v4[1]
        end

        return v5
    end, {})))

    useEffect(function() -- line: 53
        -- upvalues: p1 (copy), v3 (copy), DeviceUtil (copy), AudioManager (copy), Players (copy), BedwarsShop (copy), GameSound (copy), BEGINNER_TUTORIAL_SHOP_TARGET_ATTRIBUTE (copy)
        AudioManager:playAudio(GameSound.UI_OPEN)

        if DeviceUtil.isHoarceKat() then
            return nil
        end

        local function v8() -- line: 58
            -- upvalues: p1 (copy), v3 (copy), Players (copy), BedwarsShop (copy), BEGINNER_TUTORIAL_SHOP_TARGET_ATTRIBUTE (copy)
            local Attribute = Players.LocalPlayer:GetAttribute(BEGINNER_TUTORIAL_SHOP_TARGET_ATTRIBUTE)

            if Attribute == nil then
                return nil
            end

            local v9

            for v10, v11 in (BedwarsShop.getShop(Players.LocalPlayer, p1.shopId, true)) do
                local _ = v10 - 1

                if v11.itemType == Attribute == true then
                    v9 = v11
                    break
                end

                v9 = nil
            end

            if v9 then
                v3(v9)
            end
        end

        local connection = Players.LocalPlayer:GetAttributeChangedSignal(BEGINNER_TUTORIAL_SHOP_TARGET_ATTRIBUTE):Connect(v8)

        v8()

        return function() -- line: 83
            -- upvalues: connection (copy)
            return connection:Disconnect()
        end
    end, {})
    useEffect(function() -- line: 87
        -- upvalues: p1 (copy), RuntimeLib (copy), Flamework (copy), DeviceUtil (copy), KnitClient (copy), Players (copy), getQueueMeta (copy)
        local v12

        if DeviceUtil.isHoarceKat() then
            v12 = false
        else
            local v13 = KnitClient.Controllers.MatchController:getQueueType()

            v12 = if v13 then not not getQueueMeta(v13).enableBedwarsShopAnywhere else false
        end

        local LocalPlayer = Players.LocalPlayer

        if LocalPlayer ~= nil then
            LocalPlayer = LocalPlayer.Character
        end

        if not LocalPlayer or v12 then
            return
        end

        local Position = Players.LocalPlayer.Character:GetPivot().Position
        local v14
        local shopId = p1.shopId

        if shopId ~= "" and shopId then
            v14 = KnitClient.Controllers.BedwarsShopController:getShopComponent(p1.shopId)
        end

        local v15 = true

        RuntimeLib.Promise.defer(function() -- line: 114
            -- upvalues: Position (copy), v14 (ref), v15 (ref), p1 (copy), Flamework (copy), KnitClient (copy), Players (copy)
            while true do
                local v16 = task.wait(0.2)

                if v16 ~= 0 and v16 == v16 then
                    v16 = v16 and v15
                end

                local Character, v17

                if v16 == 0 then
                    v17 = true
                elseif v16 == v16 and v16 then
                    Character = Players.LocalPlayer.Character

                    if Character ~= nil then
                        Character = Character:GetPivot().Position
                    end

                    v17 = false
                else
                    v17 = true
                end

                if v17 then
                    break
                end

                if ((if Character == nil then Vector3.new() else Character) - Position).Magnitude > 6 then
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(p1.AppId)
                end

                local shopId = p1.shopId
                local v18
                local v19 = shopId

                if shopId == "" then
                elseif shopId then
                    v18 = v14 and not KnitClient.Controllers.BedwarsShopController:getShopComponent(p1.shopId)
                    v19 = v18
                end

                if v19 ~= "" and v19 then
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(p1.AppId)
                end
            end
        end)

        return function() -- line: 146
            -- upvalues: v15 (ref)
            v15 = false
        end
    end, {})
    useEffect(function() -- line: 151
        -- upvalues: p1 (copy), v3 (copy), DeviceUtil (copy), Players (copy), BedwarsShop (copy)
        if DeviceUtil.isHoarceKat() then
            return nil
        end

        v3(function(p3) -- line: 155
            -- upvalues: p1 (copy), Players (copy), BedwarsShop (copy)
            return p3 and BedwarsShop.getShopItem(p3.itemType, Players.LocalPlayer, {
                shopId = p1.shopId
            }) or p3
        end)
    end, { p1.TaxState })

    local t1 = {
        DisplayOrder = 20
    }
    local t2 = {
        src.createElement(DarkBackground, {
            DisplayOrder = 20,
            AppId = p1.AppId
        })
    }
    local v20 = #t2
    local t3 = {}
    local v21 = #t3
    local t4 = {
        Modal = true,
        Size = if DeviceUtil.isSmallScreen() then UDim2.fromScale(0.825, 0.825) else UDim2.fromScale(0.775, 0.775),
        Position = UDim2.fromScale(0.5, DeviceUtil.isSmallScreen() and 0 or 0.05),
        AnchorPoint = Vector2.new(0.5, 0)
    }
    local t5 = {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1.8135652173913046
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder"
        }),
        src.createElement(ShopDisruptionTop, {
            Size = UDim2.fromScale(1, 0.12)
        })
    }
    local v22 = #t5
    local _UDim2 = UDim2
    local v23

    if DeviceUtil.isHoarceKat() then
        v23 = 1
    else
        local DisruptionPriceIncrease = Players.LocalPlayer:GetAttribute("DisruptionPriceIncrease")

        v23 = if DisruptionPriceIncrease ~= 0 and DisruptionPriceIncrease == DisruptionPriceIncrease and DisruptionPriceIncrease ~= "" and DisruptionPriceIncrease then 0.88 else 1
    end

    local t6 = {
        Size = _UDim2.fromScale(1, v23)
    }

    t5[v22 + 1] = src.createElement(Empty, t6, {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            SortOrder = "LayoutOrder"
        }),
        src.createElement(BedwarsItemShopLeft, {
            SelectedItem = v2,
            Size = UDim2.fromScale(0.27, 1),
            Position = UDim2.fromScale(0.73, 0),
            SetSelectedShopItem = function(p4) -- SetSelectedShopItem | line: 214
                -- upvalues: v3 (copy)
                v3(p4)
            end,
            ShopID = p1.shopId
        }),
        src.createElement(Empty, {
            Size = UDim2.fromScale(0.73, 1)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = "Vertical"
            }),
            src.createElement(ShopToolbar, {
                Size = UDim2.fromScale(1, 0.09),
                ObservedInventory = p1.ObservedInventory,
                IsHomeBase = p1.IsHomeBase
            }),
            src.createElement(ShopItemList, {
                Size = UDim2.fromScale(1, 0.91),
                Position = UDim2.fromScale(0, 0.09),
                ShopID = p1.shopId,
                SelectedItem = v2,
                SetSelectedShopItem = function(p5) -- SetSelectedShopItem | line: 235
                    -- upvalues: v3 (copy)
                    v3(p5)
                end,
                ObservedInventory = p1.ObservedInventory,
                IsHomeBase = p1.IsHomeBase,
                QueueType = p1.QueueType,
                TaxState = p1.TaxState
            })
        })
    })
    t3[v21 + 1] = src.createElement(EmptyButton, t4, t5)
    t2[v20 + 1] = src.createElement(SlideIn, {}, t3)

    return src.createFragment({
        ItemShop = src.createElement("ScreenGui", t1, t2)
    })
end

local v29 = src2.new(src)(v1)

return {
    BedwarsItemShopAppBase = v29,
    BedwarsItemShopApp = src3.connect(function(p6, p7) -- line: 252
        local t10 = {
            ObservedInventory = p6.Inventory.observedInventory,
            QueueType = p6.Game.queueType,
            TaxState = p6.Inventory.taxState
        }

        for v30, v31 in p7 do
            t10[v30] = v31
        end

        return t10
    end)(v29)
}
