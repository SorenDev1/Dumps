-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty, IconButton, PlayerRender = out.ColorUtil, out.Empty, out.IconButton, out.PlayerRender
local AudioManager = out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local OfflinePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "offline-player-util").OfflinePlayerUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 17
    -- upvalues: ColorUtil (copy), Empty (copy), IconButton (copy), PlayerRender (copy), AudioManager (copy), src (copy), ClientStore (copy), BedwarsImageId (copy), OfflinePlayerUtil (copy), default (copy), GameSound (copy), Theme (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(nil)

    local function v4() -- line: 21
        -- upvalues: p1 (copy), AudioManager (copy), ClientStore (copy), default (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.UI_CLICK_2)

        local myTeamId = ClientStore:getState().Tournament.myTeamId

        if myTeamId == "" or not myTeamId then
            return nil
        end

        local InvitedPlayer = p1.InvitedPlayer

        default.Client:GetNamespace("Tournament"):Get("RequestRevokeTournamentTeamInvitation"):CallServerAsync(myTeamId, InvitedPlayer)
    end

    useEffect(function() -- line: 30
        -- upvalues: p1 (copy), v3 (copy), OfflinePlayerUtil (copy)
        task.spawn(function() -- line: 31
            -- upvalues: p1 (copy), v3 (copy), OfflinePlayerUtil (copy)
            OfflinePlayerUtil.getOfflinePlayersByUserIds({ p1.InvitedPlayer }):andThen(function(p3) -- line: 33
                -- upvalues: v3 (copy)
                if p3[1] then
                    v3(p3[1])
                end
            end)
        end)
    end, {})

    return src.createFragment({
        ["Player-" .. tostring(p1.InvitedPlayer)] = src.createElement("Frame", {
            BorderSizePixel = 0,
            ZIndex = 1,
            LayoutOrder = 1,
            Size = UDim2.new(0.6, 0, 0, 60),
            SizeConstraint = Enum.SizeConstraint.RelativeXY,
            BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                SortOrder = Enum.SortOrder.LayoutOrder,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                Padding = UDim.new(0, 0)
            }),
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.2, 0)
            }),
            src.createElement("UIGradient", {
                Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, Color3.fromHex("6467A7")),
                    ColorSequenceKeypoint.new(0.38, Color3.fromHex("6467A7")),
                    ColorSequenceKeypoint.new(1, Color3.fromHex("CFB15A"))
                })
            }),
            PlayerRender = src.createElement(Empty, {
                LayoutOrder = 1,
                Size = UDim2.fromScale(0.2, 1)
            }, {
                src.createElement(PlayerRender, {
                    FallbackTransparency = 1,
                    SizeConstraint = "RelativeYY",
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    LayoutOrder = 1,
                    PlayerUserId = p1.InvitedPlayer,
                    Size = UDim2.fromScale(1, 1)
                }, {
                    src.createElement("UIAspectRatioConstraint", {
                        AspectRatio = 1
                    }),
                    src.createElement("UICorner", {
                        CornerRadius = UDim.new(1, 0)
                    })
                })
            }),
            UserInfo = src.createElement(Empty, {
                LayoutOrder = 2,
                Size = UDim2.fromScale(0.5, 1)
            }, {
                src.createElement("UIListLayout", {
                    FillDirection = "Vertical",
                    VerticalAlignment = "Center",
                    SortOrder = "LayoutOrder",
                    Padding = UDim.new(0, 0)
                }),
                src.createElement("TextLabel", {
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
                }),
                src.createElement("TextLabel", {
                    AutomaticSize = "X",
                    TextXAlignment = "Left",
                    BackgroundTransparency = 1,
                    TextTransparency = 0.3,
                    BorderSizePixel = 0,
                    TextScaled = true,
                    Font = "Roboto",
                    LayoutOrder = 2,
                    AutoLocalize = false,
                    Size = UDim2.fromScale(0, 0.45),
                    Text = if v2 then "@" .. v2.name else "loading",
                    TextColor3 = ColorUtil.hexColor(16777215)
                }, {
                    src.createElement("UITextSizeConstraint", {
                        MaxTextSize = 16
                    })
                })
            }),
            CancelInviteIcon = src.createElement(Empty, {
                LayoutOrder = 3,
                Size = UDim2.fromScale(0.3, 1),
                SizeConstraint = Enum.SizeConstraint.RelativeXY
            }, {
                src.createElement("UIListLayout", {
                    FillDirection = "Horizontal",
                    SortOrder = "LayoutOrder",
                    HorizontalAlignment = Enum.HorizontalAlignment.Right,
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
    })
end

return {
    TournamentOutgoingInvite = src2.new(src)(v1)
}
