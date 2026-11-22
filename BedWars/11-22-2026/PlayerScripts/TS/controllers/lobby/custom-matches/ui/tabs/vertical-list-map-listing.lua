-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local CircularSpinner, ColorUtil, DeviceUtil, Empty = out.CircularSpinner, out.ColorUtil, out.DeviceUtil, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local TagPillList = RuntimeLib.import(script, script.Parent, "map-browser", "tag-pill-list").TagPillList
local ServerHealthIcon = RuntimeLib.import(script, script.Parent, "server-browser", "server-health-icon").ServerHealthIcon

local function v1(p1, p2) -- line: 14
    -- upvalues: CircularSpinner (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), src (copy), images (copy), Theme (copy), TagPillList (copy), ServerHealthIcon (copy)
    local v2, v3 = p2.useState(false)
    local v4 = Color3.fromRGB(72, 168, 120)

    if p1.Disabled then
        v4 = Color3.fromRGB(66, 66, 66)
    end

    if v2 then
        v4 = Color3.fromRGB(255, 196, 69)
    end

    local ThumbnailAssetId = p1.ThumbnailAssetId
    local v5 = if ThumbnailAssetId == "" or not ThumbnailAssetId then images.ui.common.placeholders.no_image else "rbxassetid://" .. string.gsub(p1.ThumbnailAssetId, "rbxassetid://", "")
    local t1 = {
        Size = UDim2.new(1, 0, 0, 60)
    }
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v6, v7 in FrameProps do
            t1[v6] = v7
        end
    end

    local t2 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.02, 0)
        })
    }
    local _ = #t2
    local t3 = {
        LayoutOrder = 1,
        Size = UDim2.new(0.9, 0, 1, 0),
        BackgroundColor3 = Theme.backgroundTertiaryCard
    }
    local t4 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            SortOrder = "LayoutOrder"
        }),
        Thumbnail = src.createElement("ImageLabel", {
            SizeConstraint = "RelativeYY",
            ScaleType = "Crop",
            BackgroundTransparency = 0.75,
            BorderSizePixel = 0,
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 1),
            Image = v5,
            BackgroundColor3 = ColorUtil.BLACK
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 6)
            }),
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            })
        })
    }
    local _ = #t4
    local t5 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(0.6, 1)
    }
    local t6 = {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0.11, 0),
            PaddingBottom = UDim.new(0.11, 0),
            PaddingLeft = UDim.new(0.05, 0),
            PaddingRight = UDim.new(0, 0)
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 0)
        }),
        Title = src.createElement("TextLabel", {
            TextScaled = true,
            BackgroundTransparency = 1,
            TextXAlignment = "Left",
            AutoLocalize = false,
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0.55),
            Text = p1.Title,
            TextColor3 = ColorUtil.WHITE,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextTruncate = Enum.TextTruncate.AtEnd
        }, {
            src.createElement("UITextSizeConstraint", {
                MinTextSize = DeviceUtil.isSmallScreen() and 14 or 18
            })
        })
    }
    local v8 = #t6
    local t9 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 0.4)
    }
    local t10 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 4)
        }),
        Creator = src.createElement("TextLabel", {
            AutomaticSize = "X",
            TextScaled = true,
            TextTransparency = 0.3,
            BackgroundTransparency = 1,
            TextXAlignment = "Left",
            AutoLocalize = false,
            LayoutOrder = 1,
            Size = UDim2.fromScale(0, 1),
            Text = p1.Creator,
            TextColor3 = ColorUtil.WHITE,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
        }, {
            src.createElement("UITextSizeConstraint", {
                MinTextSize = 8,
                MaxTextSize = 14
            })
        })
    }
    local v9 = #t10
    local v10 = p1.ServerHealthState ~= nil and src.createElement(ServerHealthIcon, {
        layoutOrder = 2,
        serverHealthState = p1.ServerHealthState
    })

    if v10 then
        t10[v9 + 1] = v10
    end

    local v11 = #t10
    local ExtraTextInfo = p1.ExtraTextInfo

    if ExtraTextInfo ~= nil then
        local function v12(p3, p4) -- line: 150
            -- upvalues: ColorUtil (copy), src (copy)
            return src.createFragment({
                TextInfo = src.createElement("TextLabel", {
                    AutomaticSize = "X",
                    TextScaled = true,
                    TextTransparency = 0.3,
                    BackgroundTransparency = 1,
                    TextXAlignment = "Left",
                    AutoLocalize = false,
                    Size = UDim2.fromScale(0, 1),
                    Text = p3,
                    TextColor3 = ColorUtil.WHITE,
                    FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                    LayoutOrder = 3 + p4
                }, {
                    src.createElement("UITextSizeConstraint", {
                        MinTextSize = 8,
                        MaxTextSize = 12
                    })
                })
            })
        end

        local v13 = table.create(#ExtraTextInfo)

        for v14, v15 in ExtraTextInfo do
            v13[v14] = v12(v15, v14 - 1, ExtraTextInfo)
        end

        ExtraTextInfo = v13
    end

    if ExtraTextInfo then
        for v16, v17 in ExtraTextInfo do
            t10[v11 + v16] = v17
        end
    end

    local v18 = #t10
    local v19 = #p1.Tags ~= 0 and src.createElement(TagPillList, {
        Tags = p1.Tags,
        FrameProps = {
            Size = UDim2.fromScale(1, 1)
        }
    })

    if v19 then
        t10[v18 + 1] = v19
    end

    t6[v8 + 1] = src.createElement(Empty, t9, t10)
    t4.Info = src.createElement(Empty, t5, t6)

    local t11 = {
        LayoutOrder = 3,
        Size = UDim2.fromScale(0.26, 1)
    }
    local t12 = {
        src.createElement("UIPadding", {
            PaddingLeft = UDim.new(0.02, 0),
            PaddingRight = UDim.new(0.02, 0)
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Center",
            HorizontalAlignment = "Center",
            Padding = UDim.new(0, 4)
        })
    }
    local v20 = #t12
    local v21 = p1.Stat.Icon ~= nil and src.createFragment({
        StatIcon = src.createElement("ImageLabel", {
            SizeConstraint = "RelativeYY",
            ScaleType = "Fit",
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.5, 0.4),
            Image = p1.Stat.Icon,
            ImageColor3 = Theme.textPrimary
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            })
        })
    })

    if v21 then
        t12[v20 + 1] = v21
    end

    local _ = #t12

    t12.StatValue = src.createElement("TextLabel", {
        TextScaled = true,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.5, 0.6),
        Text = p1.Stat.Value,
        TextColor3 = ColorUtil.WHITE,
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
    })
    t4.StatWrapper = src.createElement(Empty, t11, t12)
    t2.MapCard = src.createElement("Frame", t3, t4)

    local v22

    if v2 then
        v22 = src.createElement(Empty, {
            LayoutOrder = 3,
            ZIndex = 1,
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.fromScale(0.5, 0.5)
        }, {
            src.createElement(CircularSpinner, {
                LayoutOrder = 2,
                Size = UDim2.fromScale(1, 1),
                Position = UDim2.new(0.5, 0, 0.5, 0),
                AnchorPoint = Vector2.new(0.5, 0.5)
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                })
            })
        })
    else
        local t13 = {
            SizeConstraint = "RelativeXX",
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.fromScale(0.5, 0.5)
        }
        local ActionButton = p1.ActionButton

        t13.Image = if ActionButton ~= nil then ActionButton.Icon else ActionButton
        t13.ImageColor3 = if if p1 == nil then p1 else p1.Disabled then Color3.fromRGB(130, 130, 130) else Color3.fromRGB(99, 255, 143)
        t13.ScaleType = "Fit"
        t13.BackgroundTransparency = 1
        v22 = src.createElement("ImageLabel", t13)
    end

    local t14 = {
        Size = UDim2.new(0.08, 0, 1, 0),
        BackgroundColor3 = v4,
        LayoutOrder = 2,
        AutoButtonColor = not p1.Disabled,
        [src.Event.Activated] = function() -- line: 288
            -- upvalues: p1 (copy), v3 (copy)
            local v23 = p1

            if p1 ~= nil then
                v23 = p1.Disabled
            end

            if v23 then
                return nil
            end

            v3(true)

            local ActionButton = p1.ActionButton

            if ActionButton ~= nil then
                ActionButton.OnClick():andThen(function() -- line: 300
                    -- upvalues: v3 (copy)
                    v3(false)
                end)
            end
        end
    }
    local t15 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        })
    }

    t15[#t15 + 1] = v22
    t2.ActionButton = src.createElement("ImageButton", t14, t15)

    return src.createFragment({
        MapListing = src.createElement(Empty, t1, t2)
    })
end

return {
    VerticalListMapListing = src2.new(src)(v1)
}
