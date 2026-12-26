-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ColorUtil, Empty, Padding = out.AutoSizedText, out.ColorUtil, out.Empty, out.Padding
local TooltipContainer = out.TooltipContainer
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local t1 = {
    0.34, 0.22, 0.22, 0.22
}

local function v1(p1) -- line: 19
    return DateTime.fromUnixTimestamp(p1):FormatLocalTime("ll", "en-us")
end

local function v2(p2, p3) -- line: 22
    return tostring(p2) .. " " .. p3 .. (if p2 == 1 then "" else "s")
end

local function Row(p4) -- line: 25
    -- upvalues: ColorUtil (copy), Empty (copy), src (copy), t1 (copy)
    local Cells, Height, TextSize = p4.Cells, p4.Height, p4.TextSize

    local function v3(p5, p6) -- line: 29
        -- upvalues: TextSize (copy), ColorUtil (copy), src (copy), t1 (copy)
        if type(p5) == "string" then
            return (src.createElement("TextLabel", {
                RichText = true,
                Font = "Roboto",
                TextXAlignment = "Left",
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(t1[p6 + 1], 1),
                Text = p5,
                TextSize = TextSize,
                TextColor3 = ColorUtil.WHITE,
                LayoutOrder = p6
            }))
        end

        return p5
    end

    local v5 = table.create(#Cells)

    for v6, v7 in Cells do
        v5[v6] = v3(v7, v6 - 1, Cells)
    end

    local t2 = {
        Size = UDim2.new(1, 0, 0, Height)
    }
    local t3 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder"
        })
    }
    local v8 = #t3

    for v9, v10 in v5 do
        t3[v8 + v9] = v10
    end

    return src.createElement(Empty, t2, t3)
end

local function DetectionName(p7) -- line: 65
    -- upvalues: AutoSizedText (copy), ColorUtil (copy), Empty (copy), TooltipContainer (copy), src (copy), BedwarsImageId (copy), t1 (copy)
    local Detection, Explained, OnClick = p7.Detection, p7.Explained, p7.OnClick
    local t4 = {
        Size = UDim2.fromScale(t1[1], 1),
        Text = "",
        AutoButtonColor = false,
        BackgroundTransparency = 1,
        [src.Event.Activated] = OnClick,
        LayoutOrder = 0
    }
    local t7 = {
        src.createElement(Empty, {
            Size = UDim2.fromScale(1, 1)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                VerticalAlignment = "Center",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0, 6)
            }),
            src.createElement("TextLabel", {
                AutomaticSize = "X",
                RichText = true,
                TextSize = 12,
                Font = "Roboto",
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.fromScale(0, 1),
                Text = "<b>" .. Detection.name .. "</b>",
                TextColor3 = ColorUtil.WHITE
            }),
            src.createElement("ImageLabel", {
                ScaleType = "Fit",
                BackgroundTransparency = 1,
                LayoutOrder = 2,
                Size = UDim2.fromOffset(12, 12),
                Image = BedwarsImageId.INFO_ICON,
                ImageTransparency = Explained and 0 or 0.35
            })
        })
    }
    local v13 = #t7
    local v14 = not Explained and src.createElement(TooltipContainer, {}, {
        src.createElement(AutoSizedText, {
            TextSize = 16,
            Text = Detection.description,
            Font = Enum.Font.SourceSans,
            Limits = Vector2.new(280, 100)
        })
    })

    if v14 then
        t7[v13 + 1] = v14
    end

    return src.createElement("TextButton", t4, t7)
end

local function v15(p8) -- line: 122
    return "<font transparency=\".3\">" .. p8 .. "</font>"
end

local function v16(p9) -- line: 125
    -- upvalues: ColorUtil (copy), Theme (copy)
    return "<b><font color=\"" .. ColorUtil.richTextColor(Theme.mcGold) .. "\">" .. p9 .. "</font></b>"
end

local function v17(p10, p11) -- line: 128
    -- upvalues: ColorUtil (copy), Empty (copy), Padding (copy), src (copy), BedwarsImageId (copy), Theme (copy), Row (copy), DetectionName (copy)
    local Detections, LayoutOrder = p10.Detections, p10.LayoutOrder
    local useState = p11.useState
    local v18, v19 = useState(false)
    local v20, v21 = useState(nil)
    local v22 = Detections or {}
    local v23 = #v22 > 0
    local v24 = v18 and v23

    local function v25(p12) -- line: 137
        return p12.thisMatch > 0
    end

    local v26 = false

    for v27, v28 in v22 do
        local _ = v27 - 1

        if v28.thisMatch > 0 then
            v26 = true
            break
        end
    end

    local v29 = false

    for v30, v31 in v22 do
        local _ = v30 - 1

        if v31.name == v20 then
            v29 = true
            break
        end
    end

    local v32 = if v29 then 18 else 0
    local v34 = math.min(#v22, 6) * 22 + v32
    local v35 = "-"

    if Detections then
        v35 = if v23 then tostring(#v22) else "None saved"
    end

    local t8 = {
        BackgroundTransparency = 0.2,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, (if v24 then v34 + 19 else 0) + 25),
        BackgroundColor3 = Color3.fromRGB(24, 24, 24),
        LayoutOrder = LayoutOrder
    }
    local t9 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder"
        })
    }
    local v37 = #t9
    local t10 = {
        Size = UDim2.new(1, 0, 0, 25),
        Text = "",
        AutoButtonColor = false,
        BackgroundTransparency = 1,
        [src.Event.Activated] = function() -- line: 185
            -- upvalues: v19 (copy)
            return v19(function(p13) -- line: 186
                return not p13
            end)
        end,
        LayoutOrder = 1
    }
    local t12 = {
        src.createElement(Padding, {
            Padding = {
                Horizontal = 12
            }
        }),
        src.createElement("TextLabel", {
            RichText = true,
            TextSize = 12,
            Font = "Roboto",
            TextXAlignment = "Left",
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.6, 1),
            Text = "<b>Cheat Detections:</b> " .. ("<font transparency=\".3\">" .. v35 .. "</font>") .. (if not v26 or v24 then "" else "   " .. "<b><font color=\"" .. ColorUtil.richTextColor(Theme.mcGold) .. "\">Flagged this match</font></b>"),
            TextColor3 = ColorUtil.WHITE
        })
    }
    local v39 = #t12

    if v23 then
        local createFragment, createElement = src.createFragment, src.createElement
        local t13 = {
            RichText = true,
            TextSize = 12,
            Font = "Roboto",
            TextXAlignment = "Right",
            BackgroundTransparency = 1,
            Size = UDim2.new(0.4, -18, 1, 0),
            Position = UDim2.new(1, -18, 0, 0),
            AnchorPoint = Vector2.new(1, 0)
        }

        if v24 then
            t13.Text = ""
        else
            local lastTime = v22[1].lastTime

            t13.Text = "<font transparency=\".3\">" .. ("Last: " .. DateTime.fromUnixTimestamp(lastTime):FormatLocalTime("ll", "en-us")) .. "</font>"
        end

        t13.TextColor3 = ColorUtil.WHITE
        v23 = createFragment({
            createElement("TextLabel", t13),
            src.createElement("ImageLabel", {
                ScaleType = "Fit",
                BackgroundTransparency = 1,
                Size = UDim2.fromOffset(10, 8),
                Position = UDim2.fromScale(1, 0.5),
                AnchorPoint = Vector2.new(1, 0.5),
                Image = if v24 then BedwarsImageId.CARET_UP else BedwarsImageId.CARET_DOWN
            })
        })
    end

    if v23 then
        t12[v39 + 1] = v23
    end

    t9.Header = src.createElement("TextButton", t10, t12)

    local v41

    if v24 then
        local t15 = {
            LayoutOrder = 2,
            Size = UDim2.new(1, 0, 0, 19)
        }
        local t16 = {
            src.createElement(Padding, {
                Padding = {
                    Horizontal = 12
                }
            })
        }
        local v42 = #t16
        local t17 = {}
        local t18 = {
            "What was detected",
            "Seen in",
            "Last time",
            "This match"
        }
        local v44 = table.create(#t18)

        for v45, v46 in t18 do
            local _ = v45 - 1

            v44[v45] = "<font transparency=\".3\">" .. v46 .. "</font>"
        end

        t17.Cells = v44
        t17.Height = 19
        t17.TextSize = 10
        t16[v42 + 1] = src.createElement(Row, t17)
        v41 = src.createFragment({
            Titles = src.createElement(Empty, t15, t16)
        })
    else
        v41 = v24
    end

    if v41 then
        t9[v37 + 1] = v41
    end

    local v47 = #t9

    if v24 then
        local function v48(p14, p15) -- line: 272
            -- upvalues: v20 (copy), v21 (copy), ColorUtil (copy), Padding (copy), src (copy), Theme (copy), Row (copy), DetectionName (copy)
            local t19 = {
                BorderSizePixel = 0,
                Size = UDim2.new(1, 0, 0, (p14.name == v20 and 18 or 0) + 22),
                BackgroundColor3 = ColorUtil.WHITE,
                BackgroundTransparency = p15 % 2 == 0 and 0.95 or 1,
                LayoutOrder = p15
            }
            local v49 = src.createElement(Padding, {
                Padding = {
                    Horizontal = 12
                }
            })
            local createElement = src.createElement
            local t20 = {
                Height = 22,
                TextSize = 12
            }
            local v50 = src.createElement(DetectionName, {
                Detection = p14,
                Explained = p14.name == v20,
                OnClick = function() -- OnClick | line: 290
                    -- upvalues: p14 (copy), v21 (copy)
                    return v21(function(p16) -- line: 291
                        -- upvalues: p14 (copy)
                        return if p16 ~= p14.name then p14.name else nil
                    end)
                end
            })
            local v51

            if p14.count > 0 then
                local count = p14.count
                local v52 = if p14.countsSessions then "session" else "time"

                v51 = tostring(count) .. " " .. v52 .. (if count == 1 then "" else "s")
            else
                v51 = "-"
            end

            local v53 = "<font transparency=\".3\">" .. v51 .. "</font>"
            local lastTime = p14.lastTime
            local v54 = "<font transparency=\".3\">" .. DateTime.fromUnixTimestamp(lastTime):FormatLocalTime("ll", "en-us") .. "</font>"
            local v55

            if p14.thisMatch > 0 then
                local thisMatch = p14.thisMatch
                local v56 = tostring(thisMatch) .. " " .. "time" .. (if thisMatch == 1 then "" else "s")

                v55 = "<b><font color=\"" .. ColorUtil.richTextColor(Theme.mcGold) .. "\">" .. v56 .. "</font></b>"
            else
                v55 = "<font transparency=\".3\">-</font>"
            end

            t20.Cells = {
                v50,
                v53,
                v54,
                v55
            }

            local t23 = {
                v49,
                createElement(Row, t20)
            }
            local v57 = #t23
            local v58 = p14.name == v20 and src.createElement("TextLabel", {
                RichText = true,
                TextSize = 12,
                Font = "Roboto",
                TextXAlignment = "Left",
                TextYAlignment = "Top",
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 18),
                Position = UDim2.fromOffset(0, 22),
                Text = "<font transparency=\".3\">" .. p14.description .. "</font>",
                TextColor3 = ColorUtil.WHITE
            })

            if v58 then
                t23[v57 + 1] = v58
            end

            return src.createElement("Frame", t19, t23)
        end

        local v60 = table.create(#v22)

        for v61, v62 in v22 do
            v60[v61] = v48(v62, v61 - 1, v22)
        end

        local t24 = {
            ScrollingDirection = "Y",
            ScrollBarThickness = 4,
            ScrollBarImageTransparency = 0.3,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            LayoutOrder = 3,
            Size = UDim2.new(1, 0, 0, v34),
            CanvasSize = UDim2.fromOffset(0, #v22 * 22 + v32),
            ScrollBarImageColor3 = ColorUtil.WHITE
        }
        local t25 = {
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                SortOrder = "LayoutOrder"
            })
        }
        local v63 = #t25

        for v64, v65 in v60 do
            t25[v63 + v64] = v65
        end

        v24 = src.createFragment({
            Rows = src.createElement("ScrollingFrame", t24, t25)
        })
    end

    if v24 then
        t9[v47 + 1] = v24
    end

    return src.createFragment({
        SuspectDetections = src.createElement("Frame", t8, t9)
    })
end

return {
    SuspectDetections = src2.new(src)(v17)
}
