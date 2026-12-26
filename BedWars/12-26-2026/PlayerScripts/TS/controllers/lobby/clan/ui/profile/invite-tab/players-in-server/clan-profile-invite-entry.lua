-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, ColorUtil, DeviceUtil, Empty = out.AudioCategory, out.ColorUtil, out.DeviceUtil, out.Empty
local ImageId, PlayerRender, AudioManager = out.ImageId, out.PlayerRender, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local LobbyClientConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "lobby", "out").LobbyClientConfig
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 19
    -- upvalues: AudioCategory (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), ImageId (copy), PlayerRender (copy), AudioManager (copy), KnitClient (copy), LobbyClientConfig (copy), Maid (copy), src (copy), TweenService (copy), ClientStore (copy), Theme (copy)
    local v2, v3 = p2.useState(false)
    local v4 = Maid.new()

    return src.createElement(Empty, {
        Size = UDim2.new(1, 0, 0, 40)
    }, {
        src.createElement("ImageButton", {
            Size = UDim2.new(0.98, 0, 1, 0),
            BackgroundColor3 = Theme.backgroundPrimary,
            BackgroundTransparency = 0,
            BorderSizePixel = 0,
            ZIndex = 10,
            ImageTransparency = 1,
            AutoButtonColor = false,
            [src.Event.MouseButton1Click] = function() -- line: 40
                -- upvalues: p1 (copy), v3 (copy), AudioCategory (copy), DeviceUtil (copy), AudioManager (copy), KnitClient (copy), LobbyClientConfig (copy), ClientStore (copy)
                AudioManager:playAudio(LobbyClientConfig.sounds.UI_CLICK, {
                    category = AudioCategory.COSMETICS
                })
                v3(true)

                if not DeviceUtil.isHoarceKat() then
                    KnitClient.Controllers.ClanController:invitePlayerToClan(p1.Player, ClientStore:getState().Clans.myClanId)
                end
            end,
            [src.Event.MouseEnter] = function(p3) -- line: 47
                -- upvalues: v2 (copy), v4 (copy), TweenService (copy)
                if v2 then
                    return nil
                end

                v4:DoCleaning()

                local v5 = TweenService:Create(p3, TweenInfo.new(0.12), {
                    BackgroundTransparency = 0.3
                })

                v5:Play()
                v4:GiveTask(function() -- line: 56
                    -- upvalues: v5 (copy)
                    v5:Cancel()
                end)
            end,
            [src.Event.MouseLeave] = function(p4) -- line: 60
                -- upvalues: v2 (copy), v4 (copy), TweenService (copy)
                if v2 then
                    return nil
                end

                v4:DoCleaning()

                local v6 = TweenService:Create(p4, TweenInfo.new(0.12), {
                    BackgroundTransparency = 0
                })

                v6:Play()
                v4:GiveTask(function() -- line: 69
                    -- upvalues: v6 (copy)
                    v6:Cancel()
                end)
            end
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.1, 0)
            }),
            src.createElement("UIPadding", {
                PaddingLeft = UDim.new(0.05, 0),
                PaddingRight = UDim.new(0.05, 0)
            }),
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                VerticalAlignment = "Center",
                SortOrder = "LayoutOrder"
            }),
            src.createElement(Empty, {
                Size = UDim2.fromScale(0.7, 1)
            }, {
                src.createElement("UIListLayout", {
                    FillDirection = "Horizontal",
                    VerticalAlignment = "Center",
                    SortOrder = "LayoutOrder",
                    Padding = UDim.new(0.05, 0)
                }),
                src.createElement(PlayerRender, {
                    FallbackTransparency = 1,
                    SizeConstraint = "RelativeYY",
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    ZIndex = 21,
                    LayoutOrder = 1,
                    PlayerUserId = p1.Player.userId,
                    Size = UDim2.fromScale(1, 0.7)
                }, {
                    src.createElement("UIAspectRatioConstraint", {
                        AspectRatio = 1
                    }),
                    src.createElement("UICorner", {
                        CornerRadius = UDim.new(1, 0)
                    })
                }),
                src.createElement("TextLabel", {
                    AutomaticSize = "X",
                    SizeConstraint = "RelativeXX",
                    TextXAlignment = "Left",
                    BackgroundTransparency = 1,
                    TextTransparency = 0,
                    BorderSizePixel = 0,
                    TextScaled = true,
                    RichText = true,
                    Font = "Roboto",
                    ZIndex = 21,
                    LayoutOrder = 2,
                    AutoLocalize = false,
                    Size = UDim2.fromScale(0, 1),
                    Text = "<b>" .. p1.Player.displayName .. "</b>",
                    TextColor3 = ColorUtil.hexColor(16777215)
                }, {
                    src.createElement("UITextSizeConstraint", {
                        MaxTextSize = 16
                    })
                })
            }),
            if v2 then src.createElement("TextLabel", {
                Text = "(Invited)",
                TextXAlignment = "Right",
                BackgroundTransparency = 1,
                TextTransparency = 0,
                BorderSizePixel = 0,
                TextScaled = true,
                RichText = true,
                Font = "Roboto",
                ZIndex = 21,
                LayoutOrder = 3,
                Size = UDim2.fromScale(0.3, 1),
                TextColor3 = ColorUtil.hexColor(16777215)
            }, {
                src.createElement("UITextSizeConstraint", {
                    MaxTextSize = 16
                })
            }) else src.createElement(Empty, {
                Size = UDim2.fromScale(0.3, 1)
            }, {
                src.createElement("ImageLabel", {
                    SizeConstraint = "RelativeYY",
                    ScaleType = "Fit",
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    ZIndex = 21,
                    LayoutOrder = 3,
                    Position = UDim2.fromScale(1, 0.5),
                    AnchorPoint = Vector2.new(1, 0.5),
                    Image = ImageId.PLUS,
                    Size = UDim2.fromScale(1, 0.5)
                })
            })
        })
    })
end

return {
    ClanProfileInviteEntry = src2.new(src)(v1)
}
