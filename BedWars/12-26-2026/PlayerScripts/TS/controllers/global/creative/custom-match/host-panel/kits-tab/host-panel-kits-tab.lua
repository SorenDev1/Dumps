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
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local getBedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").getBedwarsKitMeta
local HostPanelToggleValue = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "host-panel", "host-panel-settings.dto").HostPanelToggleValue
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local t1 = {
    BedwarsKit.NONE,
    BedwarsKit.INFECTED,
    BedwarsKit.SUPER_INFECTED,
    BedwarsKit.INFECTED_TANK,
    BedwarsKit.INFECTED_RUSH,
    BedwarsKit.INFECTED_DISRUPTOR,
    BedwarsKit.INFECTED_PROWLER
}
local v2 = v1.values(BedwarsKit)

local function v3(p1) -- line: 23
    -- upvalues: t1 (copy)
    return table.find(t1, p1) == nil
end

local t2 = {}
local n1 = 0

for v4, v5 in v2 do
    local _ = v4 - 1

    if table.find(t1, v5) == nil == true then
        n1 += 1
        t2[n1] = v5
    end
end

local function v6(p2, p3) -- line: 37
    -- upvalues: getBedwarsKitMeta (copy)
    return getBedwarsKitMeta(p2).name < getBedwarsKitMeta(p3).name
end

table.sort(t2, v6)

local function v7(p4) -- line: 44
    -- upvalues: getBedwarsKitMeta (copy)
    return getBedwarsKitMeta(p4).name
end

local t3 = {}
local n2 = 0

for v8, v9 in t2 do
    local _ = v8 - 1
    local name = getBedwarsKitMeta(v9).name

    if name ~= nil then
        n2 += 1
        t3[n2] = name
    end
end

local function v10(p5, p6) -- line: 59
    -- upvalues: AutoCanvasScrollingFrame (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), AudioManager (copy), KnitClient (copy), src (copy), AutoCompleteSearchbar (copy), ToggleButton (copy), ToggleButtonGroup (copy), getBedwarsKitMeta (copy), HostPanelToggleValue (copy), GameSound (copy), Theme (copy), t2 (copy), t3 (copy)
    local useState = p6.useState
    local v11, v12 = useState(true)
    local v13, v14 = useState(t2)
    local v15 = DeviceUtil.isMobileControls()
    local v16 = if v15 then 5 else 6

    local function v17(p7, p8) -- line: 65
        -- upvalues: DeviceUtil (copy), AudioManager (copy), KnitClient (copy), GameSound (copy)
        if not DeviceUtil.isHoarceKat() then
            KnitClient.Controllers.CustomMatchController:setKitDisabled(p7, p8)
        end

        AudioManager:playAudio(GameSound.UI_CLICK)
    end

    local function v18(p9) -- line: 71
        -- upvalues: DeviceUtil (copy), AudioManager (copy), KnitClient (copy), GameSound (copy)
        if not DeviceUtil.isHoarceKat() then
            KnitClient.Controllers.CustomMatchController:setAllKitsDisabled(p9)
        end

        AudioManager:playAudio(GameSound.UI_CLICK)
    end

    local t5 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            Padding = UDim.new(0, v15 and 6 or 10)
        }),
        src.createElement("TextLabel", {
            AutomaticSize = "Y",
            SizeConstraint = "RelativeXX",
            Text = "<b>ALLOWED KITS</b>",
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
    local v19 = #t5
    local t6 = {
        Size = UDim2.fromScale(1, 0.075)
    }

    local function v20(p10) -- line: 104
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

    t6.OnTextChange = function(_, p12) -- line: 117
        -- upvalues: v14 (copy), getBedwarsKitMeta (copy), t2 (copy)
        local t7 = {}
        local n3 = 0

        for v25, v26 in t2 do
            local _ = v25 - 1
            local name = getBedwarsKitMeta(v26).name

            if table.find(p12, name) ~= nil == true then
                n3 += 1
                t7[n3] = v26
            end
        end

        v14(t7)
    end

    t6.PlaceHolderText = "Kit Name"
    t5[v19 + 1] = src.createElement(AutoCompleteSearchbar, t6)

    local function v27(p13) -- line: 137
        -- upvalues: p5 (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), AudioManager (copy), KnitClient (copy), src (copy), ToggleButton (copy), ToggleButtonGroup (copy), getBedwarsKitMeta (copy), HostPanelToggleValue (copy), GameSound (copy), Theme (copy)
        local v28 = getBedwarsKitMeta(p13)
        local t8 = {
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = Theme.backgroundPrimary,
            BorderSizePixel = 0,
            Text = "",
            [src.Event.Activated] = function() -- line: 144
                -- upvalues: p13 (copy), p5 (copy), DeviceUtil (copy), AudioManager (copy), KnitClient (copy), GameSound (copy)
                local v29 = p5.store.CustomMatch.disabledKits[p13]

                if v29 == nil then
                    v29 = false
                end

                local v30 = not v29

                if not DeviceUtil.isHoarceKat() then
                    KnitClient.Controllers.CustomMatchController:setKitDisabled(p13, v30)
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
        local v33 = v28.renderImage ~= nil and src.createFragment({
            KitImage = src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.fromScale(1, 0.75),
                Position = UDim2.fromScale(0, 0.05),
                SizeConstraint = Enum.SizeConstraint.RelativeYY,
                Image = v28.renderImage,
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
            Text = v28.name,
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
            Value = p5.store.CustomMatch.disabledKits[p13] and "off" or "on",
            OnChange = function(p14) -- OnChange | line: 216
                -- upvalues: p13 (copy), DeviceUtil (copy), AudioManager (copy), KnitClient (copy), GameSound (copy)
                local v35 = p14 == "off"

                if not DeviceUtil.isHoarceKat() then
                    KnitClient.Controllers.CustomMatchController:setKitDisabled(p13, v35)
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

    local v37 = table.create(#v13)

    for v38, v39 in v13 do
        v37[v38] = v27(v39, v38 - 1, v13)
    end

    local t13 = {
        AdditionalSpace = 40,
        ScrollingFrameProps = {
            Size = UDim2.new(1, 0, v15 and 0.8 or 0.825, 0)
        }
    }
    local t17 = {
        src.createElement("UIGridLayout", {
            HorizontalAlignment = "Left",
            VerticalAlignment = "Top",
            SortOrder = "LayoutOrder",
            CellSize = UDim2.new(1 / v16, -6, 0, 70),
            CellPadding = UDim2.fromOffset(6, 6),
            FillDirectionMaxCells = v16
        }),
        src.createElement("TextButton", {
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = Theme.backgroundTertiary,
            BorderSizePixel = 0,
            Text = "",
            [src.Event.Activated] = function() -- line: 263
                -- upvalues: v11 (copy), v12 (copy), DeviceUtil (copy), AudioManager (copy), KnitClient (copy), GameSound (copy)
                if not DeviceUtil.isHoarceKat() then
                    KnitClient.Controllers.CustomMatchController:setAllKitsDisabled(v11)
                end

                AudioManager:playAudio(GameSound.UI_CLICK)
                v12(not v11)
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
                Text = v11 and "<b>Disable All</b>" or "<b>Enable All</b>",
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

    for v42, v43 in v37 do
        t17[v41 + v42] = v43
    end

    t5[v19 + 2] = src.createElement(AutoCanvasScrollingFrame, t13, t17)

    return src.createFragment(t5)
end

return {
    HostPanelKitsTab = src2.new(src)(v10)
}
