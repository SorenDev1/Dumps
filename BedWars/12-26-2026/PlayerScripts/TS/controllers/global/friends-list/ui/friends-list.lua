-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, AutoSizedText, ColorUtil, DarkBackground = out.AutoCanvasScrollingFrame, out.AutoSizedText, out.ColorUtil, out.DarkBackground
local DeviceUtil, Empty, IconButton, OfflinePlayerUtil = out.DeviceUtil, out.Empty, out.IconButton, out.OfflinePlayerUtil
local Padding, ScaleComponent, SlideIn, AudioManager = out.Padding, out.ScaleComponent, out.SlideIn, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local FriendElement = RuntimeLib.import(script, script.Parent, "friend-element").FriendElement
local _ = {
    {
        LastOnline = "test",
        IsOnline = true,
        LastLocation = "BedWars",
        LocationType = 4,
        PlaceId = 4793564307,
        GameId = "4793564307",
        VisitorId = OfflinePlayerUtil.Dummy.oiogy.userId,
        UserName = OfflinePlayerUtil.Dummy.oiogy.name,
        DisplayName = OfflinePlayerUtil.Dummy.oiogy.displayName
    },
    {
        LastOnline = "test",
        IsOnline = true,
        LastLocation = "BedWars",
        LocationType = 4,
        PlaceId = 6660162924,
        GameId = "4793564307",
        VisitorId = OfflinePlayerUtil.Dummy.spleenhook.userId,
        UserName = OfflinePlayerUtil.Dummy.spleenhook.name,
        DisplayName = OfflinePlayerUtil.Dummy.spleenhook.displayName
    }
}

local function v1(p1, p2) -- line: 44
    -- upvalues: Flamework (copy), AutoCanvasScrollingFrame (copy), AutoSizedText (copy), ColorUtil (copy), DarkBackground (copy), DeviceUtil (copy), Empty (copy), IconButton (copy), Padding (copy), ScaleComponent (copy), SlideIn (copy), AudioManager (copy), src (copy), BedwarsImageId (copy), GameSound (copy), FriendElement (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v2 = UDim2.fromOffset(620, 500)

    useEffect(function() -- line: 48
        -- upvalues: AudioManager (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.UI_OPEN_2)

        return function() -- line: 50
            -- upvalues: AudioManager (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.UI_CLOSE_2)
        end
    end, {})

    local t1 = {
        DisplayOrder = 20,
        ResetOnSpawn = false,
        IgnoreGuiInset = DeviceUtil.isSmallScreen()
    }
    local t2 = {
        src.createElement(DarkBackground, {
            AppId = p1.AppId,
            ImageButtonProps = {
                ZIndex = 0
            }
        })
    }
    local v3 = #t2
    local t3 = {}
    local v4 = #t3
    local t4 = {
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Modal = true,
        Size = v2,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        BackgroundColor3 = Color3.fromHex("#333333")
    }
    local t8 = {
        src.createElement(ScaleComponent, {
            PowerRelationshipPastMaximum = 0.6,
            MaximumSize = Vector2.new(v2.X.Offset * 1.2, v2.Y.Offset * 1.2),
            ScreenPadding = Vector2.new(30, 30)
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 10)
        }),
        src.createElement(Padding, {
            Padding = UDim.new(0, 28)
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            VerticalAlignment = "Center",
            HorizontalAlignment = "Left",
            Padding = UDim.new(0, 16)
        }),
        src.createElement(Empty, {
            Size = UDim2.new(1, 0, 0, 28)
        }, {
            src.createElement(AutoSizedText, {
                TextSize = 28,
                Text = "FRIENDS LIST - " .. tostring(#p1.OnlineFriends) .. " ONLINE ",
                TextColor3 = ColorUtil.WHITE,
                Font = Enum.Font.SourceSansBold
            }),
            src.createElement(IconButton, {
                Size = UDim2.new(0, 28, 0, 28),
                Image = BedwarsImageId.X,
                Position = UDim2.fromScale(1, 0.5),
                AnchorPoint = Vector2.new(1, 0.5),
                OnClick = function() -- OnClick | line: 111
                    -- upvalues: p1 (copy), Flamework (copy)
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(p1.AppId)
                end
            })
        })
    }
    local v11 = #t8
    local v12

    if #p1.OnlineFriends == 0 then
        v12 = src.createElement(AutoSizedText, {
            Text = "No friends online BedWars",
            TextSize = 18,
            TextTransparency = 0.3,
            TextColor3 = Color3.fromRGB(242, 242, 242),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Font = Enum.Font.SourceSansBold
        })
    else
        local OnlineFriends = p1.OnlineFriends

        local function v13(p3, p4) -- line: 131
            return p3.info.DisplayName < p4.info.DisplayName
        end

        table.sort(OnlineFriends, v13)

        local function v14(p5, _) -- line: 135
            -- upvalues: src (copy), FriendElement (copy)
            return src.createElement(FriendElement, {
                Friend = p5
            })
        end

        v12 = table.create(#OnlineFriends)

        for v16, v17 in OnlineFriends do
            local _ = v16 - 1

            v12[v16] = src.createElement(FriendElement, {
                Friend = v17
            })
        end
    end

    local t9 = {
        ScrollingFrameProps = {
            Size = UDim2.fromScale(1, 0.9)
        }
    }
    local t10 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 8)
        })
    }
    local v18 = #t10

    if v12.elements == nil and (v12.props == nil or v12.component == nil) then
        for v19, v20 in v12 do
            t10[v18 + v19] = v20
        end
    else
        t10[v18 + 1] = v12
    end

    t8[v11 + 1] = src.createElement(AutoCanvasScrollingFrame, t9, t10)
    t3[v4 + 1] = src.createElement("ImageButton", t4, t8)
    t2[v3 + 1] = src.createElement(SlideIn, {}, t3)

    return src.createElement("ScreenGui", t1, t2)
end

local v21 = src2.new(src)(v1)

return {
    FriendsList = src3.connect(function(p7, p8) -- line: 174
        local t11 = {}

        for v22, v23 in p8 do
            t11[v22] = v23
        end

        t11.OnlineFriends = p7.Friends.easyFriends

        return t11
    end)(v21)
}
