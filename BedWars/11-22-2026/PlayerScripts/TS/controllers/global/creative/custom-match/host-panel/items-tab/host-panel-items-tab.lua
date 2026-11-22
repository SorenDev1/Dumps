-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, ColorUtil, DeviceUtil, Empty = out.AutoCanvasScrollingFrame, out.ColorUtil, out.DeviceUtil, out.Empty
local AudioManager = out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local AutoCompleteSearchbar = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "auto-complete-searchbar").AutoCompleteSearchbar
local ToggleButton = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "settings", "button-group", "toggle-button").ToggleButton
local ToggleButtonGroup = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "settings", "button-group", "toggle-button-group").ToggleButtonGroup
local BedwarsShop = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "bedwars-shop").BedwarsShop
local HostPanelToggleValue = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "host-panel", "host-panel-settings.dto").HostPanelToggleValue
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local t1 = {}
local v2 = v1.values(BedwarsShop.ShopItems)

local function v3(p1) -- line: 23
    -- upvalues: t1 (copy)
    local itemType = p1.itemType

    return table.find(t1, itemType) == nil
end

local t2 = {}
local n1 = 0

for v4, v5 in v2 do
    local _ = v4 - 1
    local itemType = v5.itemType

    if table.find(t1, itemType) == nil == true then
        n1 += 1
        t2[n1] = v5
    end
end

local function v6(p2, p3) -- line: 37
    -- upvalues: getItemMeta (copy)
    return getItemMeta(p2.itemType).displayName < getItemMeta(p3.itemType).displayName
end

table.sort(t2, v6)

local function v7(p4) -- line: 44
    -- upvalues: getItemMeta (copy)
    local customDisplayName = p4.customDisplayName

    if customDisplayName ~= nil then
        return customDisplayName
    end

    local v8 = getItemMeta(p4.itemType)

    if v8 ~= nil then
        v8 = v8.displayName
    end

    return v8
end

local t3 = {}
local n2 = 0

for v9, v10 in t2 do
    local _ = v9 - 1
    local customDisplayName = v10.customDisplayName

    if customDisplayName == nil then
        customDisplayName = getItemMeta(v10.itemType)

        if customDisplayName ~= nil then
            customDisplayName = customDisplayName.displayName
        end
    end

    if customDisplayName ~= nil then
        n2 += 1
        t3[n2] = customDisplayName
    end
end

local function v11(p5, p6) -- line: 67
    -- upvalues: AutoCanvasScrollingFrame (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), AudioManager (copy), KnitClient (copy), src (copy), AutoCompleteSearchbar (copy), ToggleButton (copy), ToggleButtonGroup (copy), HostPanelToggleValue (copy), getItemMeta (copy), GameSound (copy), Theme (copy), t2 (copy), t3 (copy)
    local useState = p6.useState
    local v12, v13 = useState(false)
    local v14, v15 = useState(t2)
    local v16 = DeviceUtil.isMobileControls()
    local v17 = if v16 then 5 else 6

    local function v18(p7, p8) -- line: 73
        -- upvalues: DeviceUtil (copy), AudioManager (copy), KnitClient (copy), GameSound (copy)
        if not DeviceUtil.isHoarceKat() then
            KnitClient.Controllers.CustomMatchController:setItemDisabled(p7, p8)
        end

        AudioManager:playAudio(GameSound.UI_CLICK)
    end

    local function v19(p9) -- line: 79
        -- upvalues: DeviceUtil (copy), AudioManager (copy), KnitClient (copy), GameSound (copy)
        if not DeviceUtil.isHoarceKat() then
            KnitClient.Controllers.CustomMatchController:setAllItemsDisabled(p9)
        end

        AudioManager:playAudio(GameSound.UI_CLICK)
    end

    local t5 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            Padding = UDim.new(0, v16 and 6 or 10)
        }),
        src.createElement("TextLabel", {
            AutomaticSize = "Y",
            SizeConstraint = "RelativeXX",
            Text = "<b>PURCHASABLE ITEMS</b>",
            TextScaled = true,
            RichText = true,
            Font = "Roboto",
            TextXAlignment = "Left",
            TextYAlignment = "Center",
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 0),
            TextColor3 = Theme.textPrimary
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 20
            })
        })
    }
    local v20 = #t5
    local t6 = {
        Size = UDim2.fromScale(1, 0.075)
    }

    local function v21(p10) -- line: 112
        return {
            key = p10
        }
    end

    local v22 = table.create(#t3)

    for v23, v24 in t3 do
        local _ = v23 - 1

        v22[v23] = {
            key = v24
        }
    end

    t6.Items = v22
    t6.InputText = ""

    t6.OnTextChange = function(_, p12) -- line: 125
        -- upvalues: v15 (copy), getItemMeta (copy), t2 (copy)
        local t7 = {}
        local n3 = 0

        for v25, v26 in t2 do
            local _ = v25 - 1
            local customDisplayName = v26.customDisplayName

            if customDisplayName == nil then
                customDisplayName = getItemMeta(v26.itemType)

                if customDisplayName ~= nil then
                    customDisplayName = customDisplayName.displayName
                end
            end

            if table.find(p12, customDisplayName) ~= nil == true then
                n3 += 1
                t7[n3] = v26
            end
        end

        v15(t7)
    end

    t6.PlaceHolderText = "Item Name"
    t5[v20 + 1] = src.createElement(AutoCompleteSearchbar, t6)

    local function v27(p13) -- line: 152
        -- upvalues: p5 (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), AudioManager (copy), KnitClient (copy), src (copy), ToggleButton (copy), ToggleButtonGroup (copy), HostPanelToggleValue (copy), getItemMeta (copy), GameSound (copy), Theme (copy)
        local itemType = p13.itemType
        local v28 = getItemMeta(itemType)
        local t8 = {
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = Theme.backgroundPrimary,
            BorderSizePixel = 0,
            Text = "",
            [src.Event.Activated] = function() -- line: 160
                -- upvalues: itemType (copy), p5 (copy), DeviceUtil (copy), AudioManager (copy), KnitClient (copy), GameSound (copy)
                local v29 = p5.store.CustomMatch.disabledItems[itemType]

                if v29 == nil then
                    v29 = false
                end

                local v30 = not v29

                if not DeviceUtil.isHoarceKat() then
                    KnitClient.Controllers.CustomMatchController:setItemDisabled(itemType, v30)
                end

                AudioManager:playAudio(GameSound.UI_CLICK)
            end
        }
        local t9 = {}
        local v31 = #t9
        local t10 = {
            Size = UDim2.fromScale(0.9, 0.6),
            Position = UDim2.fromScale(0.5, 0),
            AnchorPoint = Vector2.new(0.5, 0)
        }
        local t11 = {
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                VerticalAlignment = "Center",
                HorizontalAlignment = "Center",
                SortOrder = "LayoutOrder"
            }),
            src.createElement("UIPadding", {
                PaddingTop = UDim.new(0.025, 0),
                PaddingBottom = UDim.new(0.025, 0)
            })
        }
        local v32 = #t11
        local v33 = v28.image ~= nil and src.createFragment({
            ItemImage = src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.fromScale(1, 0.5),
                Position = UDim2.fromScale(0, 0.05),
                SizeConstraint = Enum.SizeConstraint.RelativeYY,
                Image = v28.image,
                ScaleType = Enum.ScaleType.Fit
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                })
            })
        })

        if v33 then
            t11[v32 + 1] = v33
        end

        t11[#t11 + 1] = src.createElement("TextLabel", {
            TextScaled = true,
            TextXAlignment = "Center",
            TextYAlignment = "Center",
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            Size = UDim2.fromScale(0.75, 1),
            Text = v28.displayName,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextColor3 = ColorUtil.WHITE
        }, {
            src.createElement("UIPadding", {
                PaddingTop = UDim.new(0.15, 0),
                PaddingBottom = UDim.new(0.15, 0),
                PaddingLeft = UDim.new(0.1, 0),
                PaddingRight = UDim.new(0.1, 0)
            }),
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 18
            })
        })
        t9.TopSection = src.createElement(Empty, t10, t11)
        t9[v31 + 1] = src.createElement(ToggleButtonGroup, {
            Value = p5.store.CustomMatch.disabledItems[itemType] and "off" or "on",
            OnChange = function(p14) -- OnChange | line: 232
                -- upvalues: itemType (copy), DeviceUtil (copy), AudioManager (copy), KnitClient (copy), GameSound (copy)
                local v35 = p14 == "off"

                if not DeviceUtil.isHoarceKat() then
                    KnitClient.Controllers.CustomMatchController:setItemDisabled(itemType, v35)
                end

                AudioManager:playAudio(GameSound.UI_CLICK)
            end,
            FrameProps = {
                Size = UDim2.fromScale(1, 0.4),
                AnchorPoint = Vector2.new(0, 0),
                Position = UDim2.fromScale(0, 0.6)
            }
        }, {
            src.createElement(ToggleButton, {
                Text = "On",
                Value = HostPanelToggleValue.ON
            }),
            src.createElement(ToggleButton, {
                Text = "Off",
                Value = HostPanelToggleValue.OFF,
                ActiveColor = Theme.backgroundError
            })
        })

        return src.createElement("TextButton", t8, t9)
    end

    local v36 = table.create(#v14)

    for v37, v38 in v14 do
        v36[v37] = v27(v38, v37 - 1, v14)
    end

    local t13 = {
        AdditionalSpace = 40,
        ScrollingFrameProps = {
            Size = UDim2.new(1, 0, v16 and 0.8 or 0.825, 0)
        }
    }
    local t17 = {
        src.createElement("UIGridLayout", {
            HorizontalAlignment = "Left",
            VerticalAlignment = "Top",
            SortOrder = "LayoutOrder",
            CellSize = UDim2.new(1 / v17, -6, 0, 70),
            CellPadding = UDim2.fromOffset(6, 6),
            FillDirectionMaxCells = v17
        }),
        src.createElement("TextButton", {
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = Theme.backgroundTertiary,
            BorderSizePixel = 0,
            Text = "",
            [src.Event.Activated] = function() -- line: 279
                -- upvalues: v12 (copy), v13 (copy), DeviceUtil (copy), AudioManager (copy), KnitClient (copy), GameSound (copy)
                local v40 = not v12

                if not DeviceUtil.isHoarceKat() then
                    KnitClient.Controllers.CustomMatchController:setAllItemsDisabled(v40)
                end

                AudioManager:playAudio(GameSound.UI_CLICK)
                v13(not v12)
            end
        }, {
            src.createElement("TextLabel", {
                TextScaled = true,
                RichText = true,
                Font = "Roboto",
                TextXAlignment = "Center",
                TextYAlignment = "Center",
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                Text = v12 and "<b>Enable All</b>" or "<b>Disable All</b>",
                TextColor3 = ColorUtil.WHITE
            }, {
                src.createElement("UIPadding", {
                    PaddingTop = UDim.new(0.15, 0),
                    PaddingBottom = UDim.new(0.15, 0),
                    PaddingLeft = UDim.new(0.1, 0),
                    PaddingRight = UDim.new(0.1, 0)
                }),
                src.createElement("UITextSizeConstraint", {
                    MaxTextSize = 18
                })
            })
        })
    }
    local v41 = #t17

    for v42, v43 in v36 do
        t17[v41 + v42] = v43
    end

    t5[v20 + 2] = src.createElement(AutoCanvasScrollingFrame, t13, t17)

    return src.createFragment(t5)
end

return {
    HostPanelItemsTab = src2.new(src)(v11)
}
