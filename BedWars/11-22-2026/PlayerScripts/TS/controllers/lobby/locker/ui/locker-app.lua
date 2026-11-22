-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, UILayers = out.DeviceUtil, out.UILayers
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local FullScreenMenu = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "components", "full-screen-menu", "full-screen-menu").FullScreenMenu
local FullScreenMenuBackgroundPresets = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "components", "full-screen-menu", "full-screen-menu-background-presets").FullScreenMenuBackgroundPresets
local LockerCore = RuntimeLib.import(script, script.Parent, "locker-core").LockerCore

local function v1(p1, p2) -- line: 14
    -- upvalues: Flamework (copy), DeviceUtil (copy), UILayers (copy), KnitClient (copy), src (copy), FullScreenMenu (copy), FullScreenMenuBackgroundPresets (copy), LockerCore (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(0)
    local v4, v5 = useState(false)
    local v6, v7 = useState(DeviceUtil.isHoarceKat())

    local function v8() -- line: 20
        -- upvalues: Flamework (copy), UILayers (copy), KnitClient (copy)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeLayer(UILayers.MAIN)
        KnitClient.Controllers.LockerPreviewController:closePreview()
    end

    if not DeviceUtil.isHoarceKat() and not KnitClient.Controllers.LockerPreviewController:isPreviewOpen() then
        KnitClient.Controllers.LockerPreviewController:openPreview()
    end

    useEffect(function() -- line: 27
        -- upvalues: v7 (copy), DeviceUtil (copy), KnitClient (copy)
        local v9 = true

        if not DeviceUtil.isHoarceKat() then
            task.defer(function() -- line: 30
                -- upvalues: v9 (ref), v7 (copy), KnitClient (copy)
                KnitClient.Controllers.LockerController:getRandomLockerSelections()
                task.defer(function() -- line: 32
                    -- upvalues: v9 (ref), v7 (copy)
                    if v9 then
                        v7(true)
                    end
                end)
            end)
        end

        return function() -- line: 39
            -- upvalues: v9 (ref), KnitClient (copy)
            v9 = false
            KnitClient.Controllers.LockerPreviewController:closeFullscreenPreview()
            KnitClient.Controllers.LockerPreviewController:closePreview()
        end
    end, {})

    local t1 = {
        ContainerSize = UDim2.fromScale(1, 1)
    }
    local t2 = {}

    for v10, v11 in FullScreenMenuBackgroundPresets.GENERIC_BW_IMAGE_PRESET do
        t2[v10] = v11
    end

    local t3 = {}
    local BackgroundImageProps = FullScreenMenuBackgroundPresets.GENERIC_BW_IMAGE_PRESET.BackgroundImageProps

    if type(BackgroundImageProps) == "table" then
        for v12, v13 in BackgroundImageProps do
            t3[v12] = v13
        end
    end

    t3.BackgroundTransparency = 1
    t2.BackgroundImageProps = t3
    t1.Background = t2
    t1.ExitButton = {
        OnClick = v8
    }
    t1.BackButton = {
        ShouldShow = v4,
        OnClick = function() -- OnClick | line: 68
            -- upvalues: v2 (copy), v3 (copy)
            v3(v2 + 1)
        end
    }
    t1.EnableButtonBackgroundPanel = true
    t1.DisableScaleComponent = true
    t1.ScreenGuiProps = {
        ClipToDeviceSafeArea = false
    }
    t1.UseFrame = true

    return src.createElement(FullScreenMenu, t1, {
        src.createElement(LockerCore, {
            AppId = p1.AppId,
            InitialTab = p1.InitialTab,
            LockerDto = {
                selectedKillEffect = p1.selectedKillEffect,
                killEffects = p1.killEffects,
                selectedEmotes = p1.selectedEmotes,
                emotes = p1.emotes,
                selectedTitle = p1.selectedTitle,
                titles = p1.titles,
                selectedLobbyGadget = p1.selectedLobbyGadget,
                selectedPet = p1.selectedPet,
                lobbyGadgets = p1.lobbyGadgets,
                selectedWinEffect = p1.selectedWinEffect,
                winEffects = p1.winEffects,
                selectedBreakBedEffect = p1.selectedBreakBedEffect,
                breakBedEffects = p1.breakBedEffects,
                featuredBadges = p1.featuredBadges,
                badges = p1.badges,
                bedSkin = p1.bedSkin,
                bedSkins = p1.bedSkins,
                itemSkins = p1.itemSkins,
                selectedItemSkins = p1.selectedItemSkins,
                randomSelections = p1.randomSelections
            },
            ConsumableInventory = p1.consumableInventory,
            FullScreenData = {
                BackButton = {
                    ShouldShowBackButton = v4,
                    SetShouldShowBackButton = v5,
                    BackButtonClickCount = v2
                }
            },
            RandomSelectionsLoading = not v6
        })
    })
end

local v14 = src2.new(src)(v1)

return {
    LockerApp = src3.connect(function(p3, p4) -- line: 117
        local t5 = {
            selectedKillEffect = p3.Locker.selectedKillEffect,
            killEffects = p3.Locker.killEffects,
            selectedEmotes = p3.Locker.selectedEmotes,
            emotes = p3.Locker.emotes,
            selectedTitle = p3.Locker.selectedTitle,
            titles = p3.Locker.titles,
            selectedLobbyGadget = p3.Locker.selectedLobbyGadget,
            selectedPet = p3.Locker.selectedPet,
            lobbyGadgets = p3.Locker.lobbyGadgets,
            selectedWinEffect = p3.Locker.selectedWinEffect,
            winEffects = p3.Locker.winEffects,
            selectedBreakBedEffect = p3.Locker.selectedBreakBedEffect,
            breakBedEffects = p3.Locker.breakBedEffects,
            featuredBadges = p3.Locker.featuredBadges,
            badges = p3.Locker.badges,
            bedSkin = p3.Locker.bedSkin,
            bedSkins = p3.Locker.bedSkins,
            itemSkins = p3.Locker.itemSkins,
            selectedItemSkins = p3.Locker.selectedItemSkins,
            randomSelections = p3.Locker.randomSelections,
            consumableInventory = p3.Consumable.inventory
        }

        for v15, v16 in p4 do
            t5[v15] = v16
        end

        return t5
    end)(v14)
}
