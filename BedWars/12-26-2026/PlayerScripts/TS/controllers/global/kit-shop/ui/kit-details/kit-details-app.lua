-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, Empty, SlideIn, AudioManager = out.DeviceUtil, out.Empty, out.SlideIn, out.AudioManager
local UILayers = out.UILayers
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local FullScreenMenu = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "full-screen-menu", "full-screen-menu").FullScreenMenu
local FullScreenMenuBackgroundPresets = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "full-screen-menu", "full-screen-menu-background-presets").FullScreenMenuBackgroundPresets
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local BundleMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "bundle", "bundle-meta").BundleMeta
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local v1 = RuntimeLib.import(script, script.Parent.Parent, "kit-selection-countdown")
local getKitSelectionCountdownTiming, KitSelectionCountdown = v1.getKitSelectionCountdownTiming, v1.KitSelectionCountdown
local KitDetailsCenterContainer = RuntimeLib.import(script, script.Parent, "kit-details-center-container").KitDetailsCenterContainer
local KitDetailsLeftContainer = RuntimeLib.import(script, script.Parent, "kit-details-left-container", "kit-details-left-container").KitDetailsLeftContainer
local KitDetailsRightContainer = RuntimeLib.import(script, script.Parent, "kit-details-right-container", "kit-details-right-container").KitDetailsRightContainer

local function v2(p1, p2) -- line: 24
    -- upvalues: Flamework (copy), DeviceUtil (copy), Empty (copy), SlideIn (copy), AudioManager (copy), UILayers (copy), src (copy), FullScreenMenu (copy), FullScreenMenuBackgroundPresets (copy), BedwarsAppIds (copy), BundleMeta (copy), GameSound (copy), getKitSelectionCountdownTiming (copy), KitSelectionCountdown (copy), KitDetailsCenterContainer (copy), KitDetailsLeftContainer (copy), KitDetailsRightContainer (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local SelectedKitSkin = p1.SelectedKitSkin

    if not SelectedKitSkin then
        SelectedKitSkin = if not (p1.SelectedKit and p1.store.Bedwars.equippedKitSkins) then nil else p1.store.Bedwars.equippedKitSkins[p1.SelectedKit]
    end

    local v3, v4 = useState(SelectedKitSkin)

    useEffect(function() -- line: 28
        -- upvalues: AudioManager (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.UI_OPEN_2)

        return function() -- line: 30
            -- upvalues: AudioManager (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.UI_CLOSE_2)
        end
    end, {})

    local function v5() -- line: 34
        -- upvalues: Flamework (copy), UILayers (copy)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeLayer(UILayers.MAIN)
    end

    local function v6() -- line: 37
        -- upvalues: p1 (copy), Flamework (copy), UILayers (copy), BedwarsAppIds (copy)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeLayer(UILayers.MAIN)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.KIT_SHOP_APP, {
            SaveInitialState = true,
            SelectedKit = p1.store.Bedwars.kit
        })
    end

    local v7 = getKitSelectionCountdownTiming(p1.store)
    local t1 = {}
    local t2 = {}

    for v8, v9 in FullScreenMenuBackgroundPresets.GENERIC_BW_IMAGE_PRESET do
        t2[v8] = v9
    end

    t1.Background = t2
    t1.ExitButton = {
        OnClick = v5
    }
    t1.BackButton = {
        OnClick = v6
    }

    local t3 = {}
    local v10 = #t3
    local v11 = v7 ~= nil and src.createFragment({
        CountdownHeader = src.createElement(Empty, {
            ZIndex = 5,
            Size = UDim2.fromScale(1, 0.2)
        }, {
            src.createElement(KitSelectionCountdown, {
                StartTime = v7.startTime,
                EndTime = v7.endTime,
                Size = UDim2.fromScale(0.4, 0.5)
            })
        })
    })

    if v11 then
        t3[v10 + 1] = v11
    end

    local v12 = #t3
    local t5 = {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(DeviceUtil.isSmallScreen() and 0.175 or 0.025, 0),
            PaddingLeft = UDim.new(0.025, 0),
            PaddingRight = UDim.new(0.025, 0)
        })
    }
    local v13 = #t5
    local t6 = {
        Size = UDim2.fromScale(1, 0.9)
    }
    local t8 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder
        }),
        src.createElement(KitDetailsLeftContainer, {
            store = p1.store,
            Size = UDim2.fromScale(0.3, 1),
            SelectedKit = p1.SelectedKit,
            SelectedKitSkin = v3,
            SetSelectedKitSkin = function(p3) -- SetSelectedKitSkin | line: 98
                -- upvalues: v4 (copy)
                v4(p3)
            end,
            SelectedKitBundle = p1.SelectedBundle
        })
    }
    local v15 = #t8
    local t9 = {
        Size = UDim2.fromScale(0.4, 1),
        SelectedKit = p1.SelectedKit,
        SelectedKitSkin = v3
    }
    local kitShopBundle

    if p1.SelectedBundle then
        kitShopBundle = BundleMeta[p1.SelectedBundle].kitShopBundle

        if kitShopBundle ~= nil then
            kitShopBundle = kitShopBundle.image
        end
    end

    t9.ItemImage = kitShopBundle
    t8[v15 + 1] = src.createElement(KitDetailsCenterContainer, t9)
    t8[v15 + 2] = src.createElement(KitDetailsRightContainer, {
        Size = UDim2.fromScale(0.3, 1),
        SelectedKit = p1.SelectedKit,
        SelectedKitSkin = v3,
        SelectedKitBundle = p1.SelectedBundle,
        store = p1.store
    })
    t5[v13 + 1] = src.createElement(Empty, t6, t8)
    t3[v12 + 1] = src.createElement(SlideIn, {}, t5)

    return src.createElement(FullScreenMenu, t1, t3)
end

local v16 = src2.new(src)(v2)

return {
    KitDetailsApp = src3.connect(function(p4, p5) -- line: 134
        local t10 = {
            store = p4
        }

        for v17, v18 in p5 do
            t10[v17] = v18
        end

        return t10
    end)(v16)
}
