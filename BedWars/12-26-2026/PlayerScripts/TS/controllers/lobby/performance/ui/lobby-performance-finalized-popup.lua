-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DarkBackground, DeviceUtil, Empty, IconButton = out.DarkBackground, out.DeviceUtil, out.Empty, out.IconButton
local SlideIn, AudioManager = out.SlideIn, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local LobbyPerformancePopupPage = RuntimeLib.import(script, script.Parent, "lobby-performance-popup-page").LobbyPerformancePopupPage
local v1 = UDim2.fromScale(0.55, 0.75)
local v2 = UDim2.fromScale(0.5, 0.46)
local v3 = Vector2.new(0.5, 0.5)

local function v4(p1, p2) -- line: 20
    -- upvalues: DarkBackground (copy), DeviceUtil (copy), Empty (copy), IconButton (copy), SlideIn (copy), AudioManager (copy), KnitClient (copy), src (copy), BedwarsImageId (copy), GameSound (copy), Theme (copy), LobbyPerformancePopupPage (copy), v1 (copy), v2 (copy), v3 (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v5, v6 = useState(0)
    local v7 = #p1.data

    local function v8() -- line: 25
        -- upvalues: p1 (copy), v5 (copy), v7 (copy), src (copy), LobbyPerformancePopupPage (copy)
        local v10 = p1.data[math.clamp(v5, 0, v7 - 1) + 1]

        return src.createElement(LobbyPerformancePopupPage, {
            Earned = v10.Earned,
            MatchInfo = v10.MatchInfo
        })
    end

    useEffect(function() -- line: 35
    end, { v5 })

    local t1 = {
        DisplayOrder = 20,
        IgnoreGuiInset = DeviceUtil.isSmallScreen()
    }
    local t2 = {
        src.createElement(DarkBackground, {
            AppId = "MatchPerformancePopup",
            BackgroundTransparency = 0.4,
            IgnoreClickDuration = 1,
            OnClick = function() -- OnClick | line: 44
                return false
            end
        })
    }
    local v11 = #t2
    local t3 = {}
    local v12 = #t3
    local t4 = {
        LayoutOrder = 1,
        BorderSizePixel = 0,
        BackgroundTransparency = 0,
        Size = v1,
        Position = v2,
        AnchorPoint = v3,
        BackgroundColor3 = Theme.backgroundSecondary
    }
    local t5 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.1, 0)
        })
    }
    local v13 = #t5
    local t6 = {
        Size = UDim2.fromScale(0.99, 0.99),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5)
    }
    local t7 = {
        (src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 0),
            HorizontalAlignment = Enum.HorizontalAlignment.Center
        }))
    }
    local v14 = src.createElement(Empty, {
        LayoutOrder = 0,
        Size = UDim2.new(1, 0, 0.05, 0)
    }, {
        src.createElement(IconButton, {
            Size = UDim2.fromScale(1, 1),
            Image = BedwarsImageId.X,
            SizeConstraint = Enum.SizeConstraint.RelativeYY,
            Position = UDim2.fromScale(0.925, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            OnClick = function() -- OnClick | line: 90
                -- upvalues: AudioManager (copy), KnitClient (copy), GameSound (copy)
                KnitClient.Controllers.LobbyPerformancePopupController:hidePopup()
                AudioManager:playAudio(GameSound.UI_CLOSE_2)
            end
        })
    })

    t7.Header = v14
    t7 = {
        Header = v14,
        t7[1],
        v8()
    }

    local v15 = #t7
    local t8 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(0.5, 0.05),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5)
    }
    local t9 = {}
    local v16 = #t9
    local v17 = #p1.data > 1 and src.createElement(Empty, {
        Size = UDim2.fromScale(1, 1),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5)
    }, {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.015, 0),
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center
        }),
        LeftButton = src.createElement(IconButton, {
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 1),
            Image = BedwarsImageId.TRIANGLE_ARROW_LEFT,
            SizeConstraint = Enum.SizeConstraint.RelativeYY,
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            OnClick = function() -- OnClick | line: 125
                -- upvalues: v5 (copy), v6 (copy), v7 (copy), AudioManager (copy), GameSound (copy)
                v6((math.clamp(v5 + -1, 0, v7 - 1)))
                AudioManager:playAudio(GameSound.UI_CLICK)
            end
        }),
        PageIndicator = src.createElement("TextLabel", {
            TextScaled = true,
            RichText = true,
            LayoutOrder = 2,
            BackgroundTransparency = 0.9,
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 1),
            Text = tostring(v5),
            TextColor3 = Color3.fromRGB(255, 255, 255),
            Font = Enum.Font.ArialBold,
            Position = UDim2.fromScale(0.9, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            SizeConstraint = Enum.SizeConstraint.RelativeYY,
            BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        }),
        RightButton = src.createElement(IconButton, {
            LayoutOrder = 3,
            Size = UDim2.fromScale(1, 1),
            Image = BedwarsImageId.TRIANGLE_ARROW_RIGHT,
            SizeConstraint = Enum.SizeConstraint.RelativeYY,
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            OnClick = function() -- OnClick | line: 152
                -- upvalues: v5 (copy), v6 (copy), v7 (copy), AudioManager (copy), GameSound (copy)
                v6((math.clamp(v5 + 1, 0, v7 - 1)))
                AudioManager:playAudio(GameSound.UI_CLICK)
            end
        })
    })

    if v17 then
        t9[v16 + 1] = v17
    end

    t7[v15 + 1] = src.createElement(Empty, t8, t9)
    t5[v13 + 1] = src.createElement(Empty, t6, t7)
    t3[v12 + 1] = src.createElement("Frame", t4, t5)
    t2[v11 + 1] = src.createElement(SlideIn, {}, t3)

    return src.createElement("ScreenGui", t1, t2)
end

return {
    LobbyPerformanceFinalizedPopup = src2.new(src)(v4)
}
