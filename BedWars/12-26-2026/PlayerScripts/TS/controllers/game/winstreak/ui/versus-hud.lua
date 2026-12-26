-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, Empty = out.ColorUtil, out.DeviceUtil, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local v1 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "components", "bw-player-render")
local BWPlayerRender, PlayerRenderFallbackMode = v1.BWPlayerRender, v1.PlayerRenderFallbackMode

local function v2(p1, p2) -- line: 12
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), Empty (copy), src (copy), BWPlayerRender (copy), PlayerRenderFallbackMode (copy)
    local _, _ = p2.useState, p2.useEffect
    local v3 = DeviceUtil.isMobileControls()

    local function v4(p3) -- line: 16
        -- upvalues: ColorUtil (copy), Empty (copy), src (copy), BWPlayerRender (copy), PlayerRenderFallbackMode (copy)
        local t1 = {
            Size = UDim2.fromScale(0.3, 1)
        }
        local FrameProps = p3.TeamInfo.FrameProps

        if FrameProps then
            for v5, v6 in FrameProps do
                t1[v5] = v6
            end
        end

        local t2 = {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 2.4074074074074074
            }),
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                Padding = UDim.new(0.1, 0)
            })
        }
        local v7 = #t2
        local stat = p3.TeamInfo.stat

        stat = stat and src.createFragment({
            StatWrapper = src.createElement(Empty, {
                Size = UDim2.fromScale(1, 0.25)
            }, {
                src.createElement("UIListLayout", {
                    FillDirection = "Horizontal",
                    HorizontalAlignment = "Center",
                    VerticalAlignment = "Center",
                    SortOrder = "LayoutOrder"
                }),
                Icon = src.createElement("ImageLabel", {
                    SizeConstraint = "RelativeYY",
                    ScaleType = "Fit",
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    Size = UDim2.fromScale(1, 1),
                    Image = p3.TeamInfo.stat.icon
                }),
                Value = src.createElement("TextLabel", {
                    AutomaticSize = "X",
                    TextScaled = true,
                    BackgroundTransparency = 1,
                    LayoutOrder = 2,
                    Size = UDim2.fromScale(0, 1),
                    Text = tostring(p3.TeamInfo.stat.value),
                    FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                    TextColor3 = ColorUtil.WHITE
                }, { src.createElement("UIStroke") })
            })
        })

        if stat then
            t2[v7 + 1] = stat
        end

        local _ = #t2
        local t7 = {
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 0.65),
            BackgroundColor3 = p3.TeamInfo.teamColor
        }
        local t8 = {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.1, 0)
            })
        }
        local v8 = #t8
        local v9 = p3.TeamInfo.offlinePlayer ~= nil and src.createElement(BWPlayerRender, {
            SizeConstraint = "RelativeYY",
            BackgroundTransparency = 1,
            Position = UDim2.fromScale(p3.RightIcon and 1 or -0, 0.5),
            AnchorPoint = Vector2.new(p3.RightIcon and 0 or 1, 0.5),
            Size = UDim2.fromScale(2, 2),
            PlayerUserId = p3.TeamInfo.offlinePlayer.userId,
            FallbackMode = PlayerRenderFallbackMode.KIT,
            PlayerThumbnail = {
                Type = Enum.ThumbnailType.AvatarThumbnail,
                Size = Enum.ThumbnailSize.Size420x420
            }
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            })
        })

        if v9 then
            t8[v8 + 1] = v9
        end

        local _ = #t8

        t8.TeamName = src.createElement("TextLabel", {
            TextXAlignment = "Center",
            TextScaled = true,
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(0.9, 0.7),
            Text = p3.TeamInfo.Name,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextColor3 = ColorUtil.WHITE
        }, { src.createElement("UIStroke") })
        t2.TeamInfoWrapper = src.createElement("Frame", t7, t8)

        return src.createElement(Empty, t1, t2)
    end

    local t10 = {
        ResetOnSpawn = false,
        IgnoreGuiInset = DeviceUtil.isSmallScreen()
    }
    local t11 = {}
    local _ = #t11
    local v10 = p1.TeamA ~= nil

    if v10 then
        local t12 = {}
        local t13 = {}

        for v11, v12 in p1.TeamA do
            t13[v11] = v12
        end

        t13.FrameProps = {
            LayoutOrder = 1,
            Size = UDim2.fromScale(0.3, 1)
        }
        t12.TeamInfo = t13
        v10 = src.createElement(v4, t12)
    end

    local t14 = {
        Size = UDim2.fromScale(0.5, 0.125),
        Position = if v3 then UDim2.fromScale(0.5, 0.2) else UDim2.fromScale(0.5, 0.1),
        AnchorPoint = Vector2.new(0.5, 0)
    }
    local t15 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Center",
            HorizontalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.05, 0)
        })
    }
    local v13 = #t15

    if v10 then
        t15[v13 + 1] = v10
    end

    local v14 = #t15

    t15[v14 + 1] = src.createElement(Empty, {
        AutomaticSize = "X",
        LayoutOrder = 2,
        Size = UDim2.fromScale(0, 1)
    }, {
        VS = src.createElement("TextLabel", {
            AutomaticSize = "X",
            Text = "VS",
            TextYAlignment = "Center",
            TextScaled = true,
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.new(0.5, 2, 0.25, 2),
            Size = UDim2.fromScale(0, 0.7),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextColor3 = Color3.fromRGB(255, 189, 89)
        }),
        VS_Background = src.createElement("TextLabel", {
            AutomaticSize = "X",
            Text = "VS",
            TextYAlignment = "Center",
            TextScaled = true,
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.new(0.5, 6, 0.25, 6),
            Size = UDim2.fromScale(0, 0.7),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextColor3 = Color3.fromRGB(255, 149, 89)
        })
    })

    local v15 = p1.TeamB ~= nil

    if v15 then
        local t16 = {}
        local t17 = {}

        for v16, v17 in p1.TeamB do
            t17[v16] = v17
        end

        t17.FrameProps = {
            LayoutOrder = 3,
            Size = UDim2.fromScale(0.3, 1)
        }
        t16.TeamInfo = t17
        t16.RightIcon = true
        v15 = src.createElement(v4, t16)
    end

    if v15 then
        t15[v14 + 2] = v15
    end

    t11.VersusHud = src.createElement(Empty, t14, t15)

    return src.createFragment({
        VersusHudScreenGui = src.createElement("ScreenGui", t10, t11)
    })
end

return {
    VersusHud = src2.new(src)(v2)
}
