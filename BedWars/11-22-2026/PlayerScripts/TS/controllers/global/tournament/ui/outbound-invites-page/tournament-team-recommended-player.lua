-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty, ExpireList, IconButton = out.ColorUtil, out.Empty, out.ExpireList, out.IconButton
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local v1 = ExpireList.new(5)

local function v2(p1, _) -- line: 17
    -- upvalues: Flamework (copy), ColorUtil (copy), Empty (copy), IconButton (copy), KnitClient (copy), src (copy), Players (copy), ClientStore (copy), BedwarsImageId (copy), Theme (copy), v1 (copy)
    local function v3() -- line: 18
        -- upvalues: p1 (copy), Flamework (copy), KnitClient (copy), Players (copy), ClientStore (copy), v1 (copy)
        if v1:has(Players.LocalPlayer.UserId) then
            return nil
        end

        v1:add(Players.LocalPlayer.UserId)

        local myTeamId = ClientStore:getState().Tournament.myTeamId

        if myTeamId == "" or not myTeamId then
            return nil
        end

        KnitClient.Controllers.TournamentTeamController:requestSendTournamentTeamInvitation(myTeamId, p1.DisplayPlayer.userId):andThen(function(p3) -- line: 28
            -- upvalues: Flamework (copy)
            if p3 then
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendInfoNotification({
                    message = "Invite sent!"
                })
            else
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendInfoNotification({
                    message = "Invite could not be sent. Try again soon."
                })
            end
        end)
    end

    return src.createFragment({
        ["Player-" .. tostring(p1.DisplayPlayer.userId)] = src.createElement("Frame", {
            BorderSizePixel = 0,
            ZIndex = 1,
            LayoutOrder = 1,
            Size = UDim2.new(0.9, 0, 0, 60),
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
            src.createElement("UIPadding", {
                PaddingLeft = UDim.new(0, 10)
            }),
            UserInfo = src.createElement(Empty, {
                LayoutOrder = 2,
                Size = UDim2.fromScale(0.7, 1)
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
                    Text = p1.DisplayPlayer.displayName,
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
                    Text = p1.DisplayPlayer.name,
                    TextColor3 = ColorUtil.hexColor(16777215)
                }, {
                    src.createElement("UITextSizeConstraint", {
                        MaxTextSize = 16
                    })
                })
            }),
            SendInviteIcon = src.createElement(Empty, {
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
                    Tooltip = "Send Invite",
                    LayoutOrder = 3,
                    Size = UDim2.fromScale(1, 1),
                    Image = BedwarsImageId.ACCEPT_TOURNAMENT_INVITE_ICON,
                    IconProps = {
                        ScaleType = "Fit",
                        Size = UDim2.fromScale(0.8, 0.8),
                        ImageColor3 = Theme.mcRed
                    },
                    OnClick = v3
                })
            })
        })
    })
end

return {
    TorunamentTeamRecommendedPlayer = src2.new(src)(v2)
}
