-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, Button, DeviceUtil, DropdownComponent = out.AudioCategory, out.Button, out.DeviceUtil, out.DropdownComponent
local Empty, SlideIn, AudioManager, WidgetComponent = out.Empty, out.SlideIn, out.AudioManager, out.WidgetComponent
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local HostPanelSetting = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "creative", "custom-match", "host-panel", "components", "host-panel-setting").HostPanelSetting
local HostPanelTextBox = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "creative", "custom-match", "host-panel", "components", "host-panel-textbox").HostPanelTextBox
local AutoCompleteSearchbar = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "components", "auto-complete-searchbar").AutoCompleteSearchbar
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "creative-gadget", "creative-gadget-util")
local GadgetConfigOptions, getCreativeGadgetMeta = v2.GadgetConfigOptions, v2.getCreativeGadgetMeta
local items = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").items
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local v3 = v1.entries(items)

local function v4(p1, p2) -- line: 30
    local _ = p2[1]
    local v5 = p2[2]

    if not v5.removeFromCustoms then
        table.insert(p1, (string.lower(v5.displayName)))
    end

    return p1
end

local t1 = {}

for i = 1, #v3 do
    local v7 = v3[i]
    local _ = i - 1
    local _ = v7[1]
    local v8 = v7[2]

    if not v8.removeFromCustoms then
        table.insert(t1, (string.lower(v8.displayName)))
    end
end

local v10 = UDim2.new(1, 0, 0.2, 0)
local getConfigEntries

local function v11(p3, p4) -- line: 51
    -- upvalues: Flamework (copy), AudioCategory (copy), Button (copy), DeviceUtil (copy), Empty (copy), SlideIn (copy), AudioManager (copy), WidgetComponent (copy), KnitClient (copy), Maid (copy), src (copy), Players (copy), BedwarsAppIds (copy), getCreativeGadgetMeta (copy), GameSound (copy), getConfigEntries (ref)
    local _, useEffect = p4.useState, p4.useEffect
    local v12 = getConfigEntries(p3.CreativeGadgetBlockInstance.Name, p3)

    useEffect(function() -- line: 55
        -- upvalues: Flamework (copy), DeviceUtil (copy), Maid (copy), Players (copy), BedwarsAppIds (copy)
        if DeviceUtil.isHoarceKat() then
            return nil
        end

        local v13 = Maid.new()
        local v14 = true

        v13:GiveTask(function() -- line: 61
            -- upvalues: v14 (ref)
            v14 = false

            return v14
        end)

        local Character = Players.LocalPlayer.Character

        task.delay(0.1, function() -- line: 67
            -- upvalues: v13 (copy), v14 (ref), Character (copy), Flamework (copy), BedwarsAppIds (copy)
            local v15 = Character

            if Character ~= nil then
                v15 = Character:FindFirstChildWhichIsA("Humanoid")
            end

            if v14 and v15 then
                v13:GiveTask(v15:GetPropertyChangedSignal("MoveDirection"):Connect(function() -- line: 74
                    -- upvalues: Flamework (copy), BedwarsAppIds (copy)
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.CREATIVE_GADGET_MENU)
                end))
            end
        end)
        task.delay(0.1, function() -- line: 80
            -- upvalues: v14 (ref), Character (copy), Flamework (copy), BedwarsAppIds (copy)
            local v16 = Character

            if Character ~= nil then
                v16 = Character.PrimaryPart

                if v16 ~= nil then
                    v16 = v16.Position
                end
            end

            if v16 then
                while true do
                    local v17 = task.wait(0.05)

                    if v17 ~= 0 and v17 == v17 then
                        v17 = v17 and v14
                    end

                    if v17 ~= 0 and v17 == v17 and v17 then
                        local PrimaryPart = Character.PrimaryPart

                        if PrimaryPart ~= nil then
                            PrimaryPart = PrimaryPart.Position
                        end

                        if PrimaryPart then
                            if ((PrimaryPart - v16) * Vector3.new(1, 0.3, 1)).Magnitude > 1 then
                                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.CREATIVE_GADGET_MENU)

                                return nil
                            end

                            continue
                        end

                        break
                    end

                    return
                end

                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.CREATIVE_GADGET_MENU)
            end

            return nil
        end)

        return function() -- line: 117
            -- upvalues: v13 (copy)
            v13:DoCleaning()
        end
    end)

    local t2 = {
        DisplayOrder = 20,
        IgnoreGuiInset = DeviceUtil.isSmallScreen()
    }
    local t3 = {}
    local v18 = #t3
    local t4 = {}
    local _ = #t4
    local t5 = {
        LayoutOrder = 1,
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.18, 0.4),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.7, 0.5)
    }
    local t6 = {}
    local v19 = #t6
    local t7 = {
        ClipsDescendents = false,
        Title = "Gadget Config",
        AppId = p3.AppId,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        OnClose = function() -- OnClose | line: 146
            -- upvalues: p3 (copy), Flamework (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(p3.AppId)
        end,
        ContentUIPadding = src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 0),
            PaddingBottom = UDim.new(0, 0),
            PaddingLeft = UDim.new(0, 5),
            PaddingRight = UDim.new(0, 5)
        })
    }
    local t8 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            HorizontalAlignment = "Left",
            Padding = UDim.new(0, 10)
        }),
        src.createElement(Empty)
    }
    local v20 = #t8

    for v21, v22 in v12 do
        t8[v20 + v21] = v22
    end

    t8[#t8 + 1] = src.createElement(Empty, {
        Size = UDim2.fromScale(1, 0.15),
        Position = UDim2.fromScale(0, 0)
    }, {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            SortOrder = "LayoutOrder",
            HorizontalAlignment = "Center",
            Padding = UDim.new(0, 10)
        }),
        GadgetRemoveButton = src.createElement(Button, {
            Text = "Remove",
            ZIndex = 2,
            CornerRadius = UDim.new(0.1, 0),
            Size = UDim2.fromScale(0.45, 1),
            TextLabel = {
                ZIndex = 2,
                Font = Enum.Font.ArialBold,
                Size = UDim2.fromScale(0.95, 0.65)
            },
            BackgroundColor3 = Color3.fromRGB(181, 51, 51),
            OnClick = function() -- OnClick | line: 190
                -- upvalues: p3 (copy), Flamework (copy), KnitClient (copy), BedwarsAppIds (copy)
                KnitClient.Controllers.CreativeGadgetController:requestGadgetRemoval(p3.CreativeGadgetBlockInstance)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.CREATIVE_GADGET_MENU)
            end
        }),
        GadgetApplyButton = src.createElement(Button, {
            Text = "Apply",
            ZIndex = 2,
            CornerRadius = UDim.new(0.1, 0),
            Size = UDim2.fromScale(0.45, 1),
            TextLabel = {
                ZIndex = 2,
                Font = Enum.Font.ArialBold,
                Size = UDim2.fromScale(0.95, 0.65)
            },
            BackgroundColor3 = Color3.fromRGB(44, 184, 96),
            OnClick = function() -- OnClick | line: 206
                -- upvalues: p3 (copy), Flamework (copy), AudioCategory (copy), AudioManager (copy), KnitClient (copy), BedwarsAppIds (copy), getCreativeGadgetMeta (copy), GameSound (copy)
                KnitClient.Controllers.CreativeGadgetController:requestGadgetCreation(p3.CreativeGadgetBlockInstance):andThen(function(p5) -- line: 207
                    -- upvalues: p3 (copy), Flamework (copy), AudioCategory (copy), AudioManager (copy), BedwarsAppIds (copy), getCreativeGadgetMeta (copy), GameSound (copy)
                    local removeOnConfig

                    if p5 then
                        AudioManager:playAudio(GameSound.BEDWARS_UPGRADE_SUCCESS, {
                            category = AudioCategory.UI
                        })
                        removeOnConfig = getCreativeGadgetMeta(p3.CreativeGadgetBlockInstance.Name).removeOnConfig
                    else
                        AudioManager:playAudio(GameSound.ERROR_NOTIFICATION)
                    end

                    if (not p5 or removeOnConfig) and p5 then
                        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.CREATIVE_GADGET_MENU)
                    end
                end)
            end
        })
    })
    t6[v19 + 1] = src.createElement(WidgetComponent, t7, t8)
    t4[p3.AppId] = src.createElement("Frame", t5, t6)
    t3[v18 + 1] = src.createElement(SlideIn, {}, t4)

    return src.createElement("ScreenGui", t2, t3)
end

local createFieldSetting, createTeamSetting, createItemSetting

function getConfigEntries(p6, p7) -- line: 229
    -- upvalues: GadgetConfigOptions (copy), getCreativeGadgetMeta (copy), createFieldSetting (ref), createTeamSetting (ref), createItemSetting (ref)
    local v24 = getCreativeGadgetMeta(p6)
    local t13 = {}
    local config = v24.config

    local function v25(p8, p9) -- line: 233
        -- upvalues: p7 (copy), t13 (copy), GadgetConfigOptions (copy), createFieldSetting (ref), createTeamSetting (ref), createItemSetting (ref)
        if p8 == GadgetConfigOptions.Field then
            table.insert(t13, (createFieldSetting(p9, p7)))
        elseif p8 == GadgetConfigOptions.Team then
            table.insert(t13, (createTeamSetting(p9, p7)))
        elseif p8 == GadgetConfigOptions.Item then
            table.insert(t13, (createItemSetting(p9, p7)))
        end
    end

    for v29, v30 in config do
        v25(v30, v29, config)
    end

    return t13
end

function createFieldSetting(p10, p11) -- line: 257
    -- upvalues: KnitClient (copy), src (copy), HostPanelSetting (copy), HostPanelTextBox (copy), v10 (copy)
    local v31 = KnitClient.Controllers.CreativeGadgetController:getSavedDataForGadget(p11.CreativeGadgetBlockInstance, p10)
    local t14 = {
        Name = p10,
        Size = v10
    }
    local t15 = {}
    local v32 = #t15
    local t16 = {
        Text = if v31 == nil then "" else v31,
        PlaceholderText = if v31 == nil then "" else v31,
        NumbersOnly = true,
        OnFocusLost = function(p12) -- line: 277
            -- upvalues: p10 (copy), p11 (copy), KnitClient (copy)
            KnitClient.Controllers.CreativeGadgetController:saveDataToGadget(p11.CreativeGadgetBlockInstance, p10, p12)
        end
    }

    t15[v32 + 1] = src.createElement(HostPanelTextBox, t16)

    return src.createElement(HostPanelSetting, t14, t15)
end

function createTeamSetting(p13, p14) -- line: 283
    -- upvalues: DropdownComponent (copy), KnitClient (copy), src (copy), HostPanelSetting (copy), v10 (copy)
    local v33 = KnitClient.Controllers.CreativeGadgetController:getSavedDataForGadget(p14.CreativeGadgetBlockInstance, p13)
    local v34 = KnitClient.Controllers.TeamController:getTeamDropdown(false)
    local v35 = v34.map[p14.store.Game.teams[1].name]

    if v33 ~= "" and v33 then
        local v36

        for v37, v38 in p14.store.Game.teams do
            local _ = v37 - 1

            if v38.id == v33 == true then
                v36 = v38
                break
            end

            v36 = nil
        end

        if v36 then
            v35 = v34.map[v36.name]
        end
    end

    if v34 then
        local t17 = {
            Size = UDim2.fromScale(1, 1),
            DefaultItem = v35
        }

        t17.PlaceholderText = if v35 == nil then v35 else v35.text
        t17.Items = v34.dropDownItems

        t17.OnItemSelected = function(p15) -- line: 322
            -- upvalues: p13 (copy), p14 (copy), KnitClient (copy)
            KnitClient.Controllers.CreativeGadgetController:saveDataToGadget(p14.CreativeGadgetBlockInstance, p13, p15)
        end

        t17.LayoutOrder = 1
        v34 = src.createElement(DropdownComponent, t17)
    end

    local t18 = {
        Name = p13,
        Size = v10
    }
    local t19 = {}

    t19[#t19 + 1] = v34

    return src.createElement(HostPanelSetting, t18, t19)
end

local filterListWithSearch

function createItemSetting(p16, p17) -- line: 338
    -- upvalues: KnitClient (copy), src (copy), HostPanelSetting (copy), AutoCompleteSearchbar (copy), t1 (copy), v10 (copy), filterListWithSearch (ref)
    local v39 = KnitClient.Controllers.CreativeGadgetController:getSavedDataForGadget(p17.CreativeGadgetBlockInstance, p16)
    local t20 = {
        Name = p16,
        Size = v10
    }
    local t21 = {}
    local v40 = #t21
    local t22 = {
        HideSearchIcon = true,
        Size = UDim2.new(1, 0, 1, 0)
    }

    local function v41(p18) -- line: 350
        return {
            key = p18
        }
    end

    local v43 = table.create(#t1)

    for v44, v45 in t1 do
        local _ = v44 - 1

        v43[v44] = {
            key = v45
        }
    end

    t22.Items = v43
    t22.InputText = if v39 == nil then "" else v39

    t22.OnTextChange = function(p19) -- line: 367
        -- upvalues: p16 (copy), p17 (copy), filterListWithSearch (ref)
        filterListWithSearch(p17.CreativeGadgetBlockInstance, p16, p19)
    end

    t22.PlaceHolderText = "Search Items"
    t22.LayoutOrder = 2
    t21[v40 + 1] = src.createElement(AutoCompleteSearchbar, t22)

    return src.createElement(HostPanelSetting, t20, t21)
end

function filterListWithSearch(p20, p21, p22) -- line: 375
    -- upvalues: KnitClient (copy)
    KnitClient.Controllers.CreativeGadgetController:saveDataToGadget(p20, p21, p22)
end

local v46 = src2.new(src)(v11)

return {
    CreativeGadgetMenu = src3.connect(function(p23, p24) -- line: 379
        local t23 = {
            store = p23
        }

        for v47, v48 in p24 do
            t23[v47] = v48
        end

        return t23
    end)(v46)
}
