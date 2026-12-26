-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ButtonComponent, ColorUtil, DeviceUtil = out.AutoSizedText, out.ButtonComponent, out.ColorUtil, out.DeviceUtil
local Empty, Padding, TabComponentVariant, TabsComponent = out.Empty, out.Padding, out.TabComponentVariant, out.TabsComponent
local Promise = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").Promise
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local Ripple = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "ripple").Ripple
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local QueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").QueueMeta
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local ServerBrowserConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "map", "server-browser", "server-browser-constants").ServerBrowserConstants
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local CreateMatchGameSettings = RuntimeLib.import(script, script.Parent, "create-match-game-settings").CreateMatchGameSettings
local CustomMatchesClassicMaps = RuntimeLib.import(script, script.Parent, "custom-matches-classic-maps").CustomMatchesClassicMaps
local CustomMatchesMapSaves = RuntimeLib.import(script, script.Parent, "custom-matches-map-saves").CustomMatchesMapSaves
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.OFFICIAL_MAPS = "official_maps"
t1.official_maps = "OFFICIAL_MAPS"
self.MY_MAPS = "my_maps"
t1.my_maps = "MY_MAPS"

local t4 = {
    {
        text = "OFFICIAL MAPS",
        layoutOrder = 1,
        value = self.OFFICIAL_MAPS
    },
    {
        text = "MY MAPS",
        layoutOrder = 2,
        value = self.MY_MAPS
    }
}
local no_image = images.ui.common.placeholders.no_image
local BEDWARS_TO4 = QueueType.BEDWARS_TO4
local v3 = QueueMeta[BEDWARS_TO4]

local function v4(p1, p2) -- line: 49
    -- upvalues: AutoSizedText (copy), ButtonComponent (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), Padding (copy), TabComponentVariant (copy), TabsComponent (copy), Promise (copy), v1 (copy), src (copy), Players (copy), Ripple (copy), QueueMeta (copy), QueueType (copy), ServerBrowserConstants (copy), Theme (copy), CreateMatchGameSettings (copy), CustomMatchesClassicMaps (copy), CustomMatchesMapSaves (copy), self (copy), t4 (copy), no_image (copy), BEDWARS_TO4 (copy), v3 (copy)
    local useState, useValue = p2.useState, p2.useValue
    local v5, v6 = useState(self.OFFICIAL_MAPS)
    local v7 = useValue(src.createRef())
    local v8, v9 = useState({
        title = (if DeviceUtil.isHoarceKat() then "My" else Players.LocalPlayer.DisplayName .. "'s") .. " Game",
        thumbnail = no_image,
        visibilityMode = ServerBrowserConstants.DEFAULT_VISIBILITY_MODE
    })
    local v10, v11 = useState(nil)
    local v12, v13 = useState(false)
    local v14, v15 = useState({
        queueType = BEDWARS_TO4,
        metadata = v3
    })

    local function v16(p3) -- line: 65
        -- upvalues: v11 (copy), v12 (copy)
        if v12 then
            return nil
        end

        v11(p3)
    end

    local t6 = {
        BackgroundTransparency = 0.65,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = ColorUtil.BLACK
    }
    local t7 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 4)
        }),
        TabsWrapper = src.createElement("Frame", {
            BorderSizePixel = 0,
            LayoutOrder = 1,
            Size = UDim2.new(1, 0, 0, 36),
            BackgroundColor3 = Color3.fromRGB(52, 54, 86)
        }, {
            src.createElement(TabsComponent, {
                Value = v5,
                Tabs = t4,
                OnChange = function(p4) -- OnChange | line: 92
                    -- upvalues: v6 (copy)
                    v6(p4.value)
                end,
                Variant = TabComponentVariant.UNDERLINE,
                UIListLayout = {
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDim.new(0.025, 0)
                },
                ButtonProps = {
                    Size = UDim2.fromScale(0.2, 1)
                },
                FrameProps = {
                    BorderSizePixel = 0,
                    LayoutOrder = 3,
                    Size = UDim2.fromScale(1, 1)
                }
            })
        })
    }
    local _ = #t7
    local t10 = {
        LayoutOrder = 2,
        Size = UDim2.new(1, 0, 1, -48),
        Position = UDim2.new(0, 0, 0, 40)
    }
    local t11 = {
        src.createElement(Padding, {
            Padding = {
                Horizontal = 18,
                Vertical = 18
            }
        }),
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 16)
        }),
        SettingsSection = src.createElement(CreateMatchGameSettings, {
            SubTab = v5,
            GameInfo = v8,
            SetGameInfo = v9,
            GameNameTextBoxRef = v7.value,
            SelectedGamemode = v14,
            SetSelectedGamemode = v15,
            FrameProps = {
                LayoutOrder = 1
            }
        })
    }
    local _ = #t11
    local t12 = {
        LayoutOrder = 2,
        Size = UDim2.new(1, 0, 1, -78)
    }
    local t13 = {}
    local v17 = #t13
    local v18 = v5 == self.OFFICIAL_MAPS and src.createElement(CustomMatchesClassicMaps, {
        setMapInfo = v16,
        SelectedGamemode = v14,
        SetSelectedGamemode = v15
    })

    if v18 then
        t13[v17 + 1] = v18
    end

    local v19 = #t13
    local v20 = v5 == self.MY_MAPS and src.createElement(CustomMatchesMapSaves, {
        setMapInfo = v16,
        MapSaves = p1.MapSaves
    })

    if v20 then
        t13[v19 + 1] = v20
    end

    t11.MapSection = src.createElement(Empty, t12, t13)

    local t14 = {
        LayoutOrder = 3,
        Size = UDim2.new(1, 0, 0, 32)
    }
    local t15 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Right",
            VerticalAlignment = "Center",
            Padding = UDim.new(0, 4)
        })
    }
    local v21 = #t15
    local selectedMap

    if v10 ~= nil then
        selectedMap = v10.selectedMap

        if selectedMap ~= nil then
            selectedMap = selectedMap.name
        end
    else
        selectedMap = v10
    end

    if selectedMap == nil then
        selectedMap = ""
    end

    local t16 = {
        Text = selectedMap,
        TextSize = 14,
        Font = Enum.Font.GothamBold
    }

    t15[v21 + 1] = src.createElement(AutoSizedText, t16)

    local t17 = {
        Text = if (if v10 == nil then v10 else v10.selectedMap) == nil then "Select a Map" elseif v12 then "Creating Match..." else "Create Match",
        OnClick = function() -- line: 202
            -- upvalues: p1 (copy), v5 (copy), v7 (copy), v8 (copy), v10 (copy), v12 (copy), v13 (copy), Promise (copy), v1 (copy), QueueMeta (copy), QueueType (copy), self (copy)
            if v12 then
                return nil
            end

            local v22 = v10

            if v10 ~= nil then
                v22 = v10.selectedMap
            end

            if not v22 then
                return nil
            end

            v13(true)

            local v23

            for v24, v25 in (v1.keys(QueueMeta)) do
                local _ = v24 - 1

                if v25 == v10.queueType == true then
                    v23 = v25
                    break
                end

                v23 = nil
            end

            if v23 == nil then
                v23 = QueueType.BEDWARS_TO4
            end

            v13(true)

            local t18 = {}

            for v26, v27 in v8 do
                t18[v26] = v27
            end

            local v28 = v7.value:getValue()

            if v28 ~= nil then
                v28 = v28.Text
            end

            t18.title = if v28 == nil then v8.title else v28
            p1.OnCreateMatch(v23, v10.selectedMap.id, {
                mapName = v10.selectedMap.name,
                mapThumbnail = v10.selectedMap.thumbnail,
                liveServerInfo = t18,
                isMapSave = v5 == self.MY_MAPS
            }):andThen(function(_) -- line: 257
                -- upvalues: v13 (copy)
                v13(false)
            end)
            Promise.delay(5):andThen(function() -- line: 262
                -- upvalues: v13 (copy)
                return v13(false)
            end)
        end,
        BackgroundColor3 = if (if v10 == nil then v10 else v10.selectedMap) == nil then Theme.backgroundError else Theme.backgroundSuccess,
        Disabled = (if v10 == nil then v10 else v10.selectedMap) == nil or v12
    }

    t15[v21 + 2] = src.createElement(ButtonComponent, t17, {
        src.createElement(Ripple, {}, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.1, 0)
            })
        })
    })
    t11.CreateSection = src.createElement(Empty, t14, t15)
    t7.Content = src.createElement(Empty, t10, t11)

    return src.createFragment({
        CreateMatchPage = src.createElement("Frame", t6, t7)
    })
end

return {
    CreateMatchTab = src2.new(src)(v4)
}
