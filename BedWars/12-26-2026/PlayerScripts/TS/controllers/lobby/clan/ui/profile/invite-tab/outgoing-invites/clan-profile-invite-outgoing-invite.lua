-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, Empty, IconButton = out.ColorUtil, out.DeviceUtil, out.Empty, out.IconButton
local PlayerRender, AudioManager = out.PlayerRender, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local OfflinePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "offline-player-util").OfflinePlayerUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 17
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), Empty (copy), IconButton (copy), PlayerRender (copy), AudioManager (copy), src (copy), BedwarsImageId (copy), OfflinePlayerUtil (copy), default (copy), GameSound (copy), Theme (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(nil)

    local function v4() -- line: 21
        -- upvalues: p1 (copy), DeviceUtil (copy), AudioManager (copy), default (copy), GameSound (copy)
        if not DeviceUtil.isHoarceKat() then
            AudioManager:playAudio(GameSound.UI_CLICK_2)
            default.Client:GetNamespace("Clans"):Get("CancelOutgoingInvite"):CallServerAsync({
                clanId = p1.ClanInvite.clanId,
                targetUserId = p1.ClanInvite.targetUserId
            })
        end
    end

    useEffect(function() -- line: 30
        -- upvalues: p1 (copy), v3 (copy), OfflinePlayerUtil (copy)
        task.spawn(function() -- line: 31
            -- upvalues: p1 (copy), v3 (copy), OfflinePlayerUtil (copy)
            OfflinePlayerUtil.getOfflinePlayersByUserIds({ p1.ClanInvite.targetUserId }):andThen(function(p3) -- line: 33
                -- upvalues: v3 (copy)
                if p3[1] then
                    v3(p3[1])
                end
            end)
        end)
    end, {})

    local createElement = src.createElement
    local t1 = {
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        Size = UDim2.new(0.98, 0, 0, 40),
        BackgroundColor3 = Theme.backgroundPrimary,
        LayoutOrder = p1.LayoutOrder
    }
    local v5 = src.createElement("UICorner", {
        CornerRadius = UDim.new(0.1, 0)
    })
    local v6 = src.createElement("UIPadding", {
        PaddingLeft = UDim.new(0, 10),
        PaddingRight = UDim.new(0, 10),
        PaddingTop = UDim.new(0, 6),
        PaddingBottom = UDim.new(0, 6)
    })
    local v7 = src.createElement("UIListLayout", {
        FillDirection = "Horizontal",
        SortOrder = "LayoutOrder",
        Padding = UDim.new(0, 0)
    })
    local createElement2 = src.createElement
    local t2 = {
        LayoutOrder = 1,
        Size = UDim2.fromScale(0.7, 1)
    }
    local v8 = src.createElement("UIListLayout", {
        FillDirection = "Horizontal",
        HorizontalAlignment = "Left",
        VerticalAlignment = "Center",
        SortOrder = "LayoutOrder",
        Padding = UDim.new(0, 8)
    })
    local v9 = src.createElement(PlayerRender, {
        FallbackTransparency = 1,
        SizeConstraint = "RelativeYY",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        LayoutOrder = 1,
        PlayerUserId = p1.ClanInvite.targetUserId,
        Size = UDim2.fromScale(1, 1)
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(1, 0)
        })
    })
    local createElement3 = src.createElement
    local t3 = {
        AutomaticSize = "X",
        LayoutOrder = 2,
        Size = UDim2.fromScale(0, 1)
    }
    local v10 = src.createElement("UIListLayout", {
        FillDirection = "Vertical",
        VerticalAlignment = "Center",
        SortOrder = "LayoutOrder",
        Padding = UDim.new(0, 0)
    })
    local v11 = src.createElement("TextLabel", {
        AutomaticSize = "X",
        TextXAlignment = "Left",
        BackgroundTransparency = 1,
        TextTransparency = 0,
        BorderSizePixel = 0,
        TextScaled = true,
        LayoutOrder = 1,
        AutoLocalize = false,
        Size = UDim2.fromScale(0, 0.55),
        Text = if v2 then v2.displayName else "loading",
        TextColor3 = ColorUtil.hexColor(16777215),
        Font = Enum.Font.ArialBold
    }, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = 18
        })
    })
    local createElement5 = src.createElement
    local t5 = {
        AutomaticSize = "X",
        TextXAlignment = "Left",
        BackgroundTransparency = 1,
        TextTransparency = 0.3,
        BorderSizePixel = 0,
        TextScaled = true,
        Font = "Roboto",
        LayoutOrder = 2,
        AutoLocalize = false,
        Size = UDim2.fromScale(0, 0.45)
    }
    local v12 = if v2 then "@" .. v2.name else "loading"
    local t6 = {
        v8,
        v9
    }

    t5.Text = v12
    t5.TextColor3 = ColorUtil.hexColor(16777215)

    local v13 = createElement3(Empty, t3, {
        v10,
        v11,
        createElement5("TextLabel", t5, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 16
            })
        })
    })

    t6.UserInfo = v13

    local createElement6 = src.createElement
    local t7 = {
        AutomaticSize = "X",
        TextXAlignment = "Left",
        BackgroundTransparency = 1,
        TextTransparency = 0.3,
        BorderSizePixel = 0,
        TextScaled = true,
        Font = "Roboto",
        LayoutOrder = 3,
        AutoLocalize = false,
        Size = UDim2.fromScale(0, 0.6),
        Text = "Invited on " .. DateTime.fromUnixTimestamp(p1.ClanInvite.time):FormatLocalTime("L LT", "en-us"),
        TextColor3 = ColorUtil.hexColor(16777215)
    }
    local t8 = {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = 14
        })
    }

    return createElement("Frame", t1, {
        v5,
        v6,
        v7,
        createElement2(Empty, t2, {
            UserInfo = v13,
            t6[1],
            t6[2],
            createElement6("TextLabel", t7, t8)
        }),
        src.createElement(Empty, {
            LayoutOrder = 2,
            Size = UDim2.fromScale(0.3, 1)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                HorizontalAlignment = "Right",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0, 0)
            }),
            src.createElement(IconButton, {
                SizeConstraint = "RelativeYY",
                Tooltip = "Cancel Invite",
                LayoutOrder = 3,
                Size = UDim2.fromScale(1, 1),
                Image = BedwarsImageId.TRASH_SOLID,
                IconProps = {
                    ScaleType = "Fit",
                    Size = UDim2.fromScale(0.8, 0.8),
                    ImageColor3 = Theme.mcRed
                },
                OnClick = v4
            })
        })
    })
end

return {
    ClanProfileInviteOutgoingInvite = src2.new(src)(v1)
}
