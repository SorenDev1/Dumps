-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, ColorUtil, DeviceUtil, Empty = out.AudioCategory, out.ColorUtil, out.DeviceUtil, out.Empty
local OfflinePlayerUtil, Padding, AudioManager, UIUtil = out.OfflinePlayerUtil, out.Padding, out.AudioManager, out.UIUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "flipper", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local useSpring = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-flipper", "src").useSpring
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, TweenService = services.Players, services.TweenService
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local STAT_TO_DESCRIPTION = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "stat-tracking", "stat-tracking").STAT_TO_DESCRIPTION
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local MatchEndScreensMeta = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "match-end-screen-meta").MatchEndScreensMeta

local function v1(p1, p2) -- line: 24
    -- upvalues: AudioCategory (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), OfflinePlayerUtil (copy), Padding (copy), AudioManager (copy), UIUtil (copy), src (copy), src2 (copy), useSpring (copy), Players (copy), TweenService (copy), ClientStore (copy), GameSound (copy), STAT_TO_DESCRIPTION (copy), Theme (copy), MatchEndScreensMeta (copy)
    local v2 = src2.createRef()
    local v3 = src2.createRef()
    local v4

    for _, v5 in ClientStore:getState().Game.teams do
        if v5.members[p1.card.player.userId] ~= nil then
            v4 = v5
            break
        end
    end

    if DeviceUtil.isHoarceKat() then
        v4 = {
            id = "4",
            name = "Orange",
            members = {
                [OfflinePlayerUtil.Dummy.Bryan3838.userId] = OfflinePlayerUtil.Dummy.Bryan3838,
                [OfflinePlayerUtil.Dummy.oiogy.userId] = OfflinePlayerUtil.Dummy.oiogy,
                [OfflinePlayerUtil.Dummy.Rascal.userId] = OfflinePlayerUtil.Dummy.Rascal
            },
            color = Color3.fromRGB(255, 166, 71)
        }
    end

    local v6 = p2.useValue(4)
    local _, v7 = useSpring(p2, 0.8)
    local v8, v9 = p2.useState(0.8)

    p2.useEffect(function() -- line: 53
        -- upvalues: p1 (copy), v2 (copy), v3 (copy), v6 (copy), v7 (copy), v8 (copy), v9 (copy), AudioCategory (copy), AudioManager (copy), UIUtil (copy), src (copy), Players (copy), TweenService (copy), GameSound (copy), MatchEndScreensMeta (copy)
        local v10 = v3:getValue()

        if v10 then
            v10.Image = Players:GetUserThumbnailAsync(p1.card.player.userId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size352x352)
        end

        local v11

        v11 = v7:onStep(function(p3) -- line: 60
            -- upvalues: v11 (ref), v8 (copy), v9 (copy)
            if p3 == v8 then
                v11:disconnect()
            end

            v9(p3)
        end)

        local v12 = v7:onComplete(function() -- line: 66
            -- upvalues: v11 (ref)
            v11:disconnect()
        end)
        local v13 = v2:getValue()

        if v13 then
            if p1.DisableAnimation then
                return nil
            end

            local v14 = UIUtil:setContainerTransparency(v13, 1, {
                onCleanUpTweenInfo = TweenInfo.new(0.2)
            })

            task.delay(p1.index * 0.5, function() -- line: 78
                -- upvalues: v14 (copy), v6 (copy), v7 (copy), AudioCategory (copy), AudioManager (copy), src (copy), GameSound (copy)
                AudioManager:playAudio(GameSound.EMOTE_OPEN, {
                    category = AudioCategory.UI
                })
                v14:DoCleaning()
                v7:setGoal(src.Spring.new(1, {
                    dampingRatio = 0.7,
                    frequency = v6.value
                }))
            end)

            local displaySecs = MatchEndScreensMeta[2].displaySecs

            if displaySecs == nil then
                displaySecs = 1
            end

            local v15 = displaySecs - 0.5

            task.delay(v15, function() -- line: 95
                -- upvalues: v13 (copy), TweenService (copy)
                TweenService:Create(v13, TweenInfo.new(0.5, Enum.EasingStyle.Cubic), {
                    Position = UDim2.fromScale(0.5, 2)
                }):Play()
            end)
        end

        return function() -- line: 101
            -- upvalues: v11 (ref), v12 (copy)
            v11:disconnect()
            v12:disconnect()
        end
    end, {})

    local t1 = {
        Size = UDim2.fromScale(0.2, 0.5)
    }
    local t2 = {}
    local _ = #t2
    local t3 = {
        Size = UDim2.fromScale(v8, v8),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        [src2.Ref] = v2,
        BackgroundColor3 = ColorUtil.WHITE,
        BackgroundTransparency = 0,
        LayoutOrder = p1.index
    }
    local t4 = {
        src2.createElement("UIAspectRatioConstraint", {
            AspectRatio = 0.7113543091655267
        }),
        src2.createElement("UICorner"),
        src2.createElement("UIGradient", {
            Rotation = 90,
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromHex("4E5082")),
                ColorSequenceKeypoint.new(1, Color3.fromHex("2E2F4E"))
            })
        }),
        src2.createElement("UIListLayout", {
            Padding = UDim.new(0),
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    local _ = #t4
    local t5 = {
        LayoutOrder = 1,
        Size = UDim2.fromScale(1, 0.6)
    }
    local t6 = {
        src2.createElement("UICorner"),
        src2.createElement(Padding, {
            Padding = UDim.new(0.1, 0)
        }),
        src2.createElement("UIListLayout", {
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.05),
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center
        }),
        AvatarWrapper = src2.createElement(Empty, {
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0.6)
        }, {
            src2.createElement("ImageLabel", {
                [src2.Ref] = v3,
                Size = UDim2.fromScale(1, 1),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                BackgroundColor3 = ColorUtil.BLACK,
                BackgroundTransparency = 0.7,
                ScaleType = Enum.ScaleType.Crop
            }, {
                src2.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                }),
                src2.createElement("UICorner", {
                    CornerRadius = UDim.new(1, 0)
                })
            })
        })
    }
    local _ = #t6
    local t7 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 0.35)
    }
    local t8 = {
        src2.createElement("UIListLayout", {
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.05),
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center
        }),
        DisplayName = src2.createElement("TextLabel", {
            TextScaled = true,
            TextYAlignment = "Bottom",
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            AutoLocalize = false,
            Size = UDim2.fromScale(1, 0.5),
            Text = p1.card.player.displayName,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextColor3 = Color3.new(1, 1, 1)
        })
    }
    local v16 = #t8
    local v17 = v4 ~= nil and src2.createFragment({
        TeamName = src2.createElement("TextLabel", {
            TextScaled = true,
            TextYAlignment = "Bottom",
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            Size = UDim2.fromScale(1, 0.4),
            Text = string.upper(v4.name),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextColor3 = v4.color
        })
    })

    if v17 then
        t8[v16 + 1] = v17
    end

    t6.PlayerInfoContainer = src2.createElement(Empty, t7, t8)
    t4.TopSection = src2.createElement(Empty, t5, t6)
    t4.BottomSection = src2.createElement("Frame", {
        BorderSizePixel = 0,
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 0.4),
        BackgroundColor3 = Theme.backgroundPrimary
    }, {
        src2.createElement("UICorner"),
        FlatTopBorder = src2.createElement("Frame", {
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 0.1),
            BackgroundColor3 = Theme.backgroundPrimary
        }),
        src2.createElement(Empty, {
            Size = UDim2.fromScale(1, 1)
        }, {
            src2.createElement("UIListLayout", {
                Padding = UDim.new(0.01),
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Center
            }),
            src2.createElement("TextLabel", {
                TextScaled = true,
                RichText = true,
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 0.45),
                Text = tostring((math.round(p1.card.amount))),
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                TextColor3 = ColorUtil.WHITE
            }),
            src2.createElement("TextLabel", {
                TextScaled = true,
                RichText = true,
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(0.8, 0.3),
                Text = string.upper(STAT_TO_DESCRIPTION[p1.card.trackType]),
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                TextColor3 = Theme.textPrimary
            })
        })
    })
    t2.StatCard = src2.createElement("Frame", t3, t4)

    return src2.createFragment({
        StatCardWrapper = src2.createElement(Empty, t1, t2)
    })
end

return {
    StatCardComponent = src3.new(src2)(v1)
}
