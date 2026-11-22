-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, Empty, AudioManager, UILayers = out.DeviceUtil, out.Empty, out.AudioManager, out.UILayers
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local FullScreenMenu = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "full-screen-menu", "full-screen-menu").FullScreenMenu
local FullScreenMenuBackgroundPresets = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "full-screen-menu", "full-screen-menu-background-presets").FullScreenMenuBackgroundPresets
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local v1 = RuntimeLib.import(script, script.Parent.Parent, "kit-selection-countdown")
local getKitSelectionCountdownTiming, KitSelectionCountdown = v1.getKitSelectionCountdownTiming, v1.KitSelectionCountdown
local KitShopItemList = RuntimeLib.import(script, script.Parent, "kit-shop-item-list").KitShopItemList

local function v2(p1, p2) -- line: 20
    -- upvalues: Flamework (copy), DeviceUtil (copy), Empty (copy), AudioManager (copy), UILayers (copy), KnitClient (copy), src (copy), FullScreenMenu (copy), FullScreenMenuBackgroundPresets (copy), GameSound (copy), getKitSelectionCountdownTiming (copy), KitSelectionCountdown (copy), KitShopItemList (copy)
    p2.useEffect(function() -- line: 22
        -- upvalues: AudioManager (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.UI_OPEN_2)

        return function() -- line: 24
            -- upvalues: AudioManager (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.UI_CLOSE_2)
        end
    end, {})

    local function v3() -- line: 28
        -- upvalues: Flamework (copy), UILayers (copy)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeLayer(UILayers.MAIN)
    end

    local v4 = getKitSelectionCountdownTiming(p1.store)
    local t1 = {}
    local t2 = {}

    for v5, v6 in FullScreenMenuBackgroundPresets.GENERIC_BW_IMAGE_PRESET do
        t2[v5] = v6
    end

    t2.OnClick = v3
    t1.Background = t2
    t1.ExitButton = {
        OnClick = v3
    }
    t1.EnableButtonBackgroundPanel = true

    local t3 = {}
    local v7 = #t3
    local v8 = v4 ~= nil and src.createFragment({
        CountdownHeader = src.createElement(Empty, {
            ZIndex = 5,
            Size = UDim2.fromScale(1, 0.2)
        }, {
            src.createElement(KitSelectionCountdown, {
                StartTime = v4.startTime,
                EndTime = v4.endTime
            })
        })
    })

    if v8 then
        t3[v7 + 1] = v8
    end

    local v9 = #t3
    local t4 = {
        Size = UDim2.fromScale(1, 1)
    }
    local t6 = {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(if v4 ~= nil then 0.2 elseif DeviceUtil.isSmallScreen() then 0.175 else 0.025, 0)
        })
    }
    local v10 = #t6
    local t7 = {
        Size = UDim2.fromScale(0.7, 1),
        Position = UDim2.fromScale(0.5, 0),
        AnchorPoint = Vector2.new(0.5, 0),
        store = p1.store,
        SelectedKit = p1.SelectedKit,
        InitialState = if p1.SaveInitialState then {
            CanvasPositionY = p1.store.Lobby.kitShop.CanvasPositionY,
            KitClassFilter = p1.store.Lobby.kitShop.KitClassFilter,
            OwnedFilter = p1.store.Lobby.kitShop.OwnedFilter,
            FavoritedToggle = p1.store.Lobby.kitShop.FavoritedToggle,
            SearchText = p1.store.Lobby.kitShop.SearchText
        } else nil
    }

    if DeviceUtil.isHoarceKat() then
        t7.ShowAllKits = false
    else
        local MatchController = KnitClient.Controllers.MatchController

        if MatchController ~= nil then
            MatchController = MatchController:getQueueMeta()

            if MatchController ~= nil then
                MatchController = MatchController.allowUnownedKits
            end
        end

        t7.ShowAllKits = MatchController == true
    end

    t6[v10 + 1] = src.createElement(KitShopItemList, t7)
    t3[v9 + 1] = src.createElement(Empty, t4, t6)

    return src.createElement(FullScreenMenu, t1, t3)
end

local v11 = src2.new(src)(v2)

return {
    KitShopApp = src3.connect(function(p3, p4) -- line: 102
        local t8 = {
            store = p3
        }

        for v12, v13 in p4 do
            t8[v12] = v13
        end

        return t8
    end)(v11)
}
