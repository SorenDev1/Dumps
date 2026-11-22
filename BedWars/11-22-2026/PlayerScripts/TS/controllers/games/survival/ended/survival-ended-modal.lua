-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AutoSizedText, Button, DarkBackground = out.AudioCategory, out.AutoSizedText, out.Button, out.DarkBackground
local DeviceUtil, Empty, GameCoreClientConfig, ScaleComponent = out.DeviceUtil, out.Empty, out.GameCoreClientConfig, out.ScaleComponent
local SlideIn, AudioManager = out.SlideIn, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 20
    -- upvalues: Flamework (copy), AudioCategory (copy), AutoSizedText (copy), Button (copy), DarkBackground (copy), DeviceUtil (copy), Empty (copy), GameCoreClientConfig (copy), ScaleComponent (copy), SlideIn (copy), AudioManager (copy), src (copy), default (copy), Theme (copy)
    local useState, _ = p2.useState, p2.useEffect
    local v2, v3 = useState(false)
    local t1 = {
        DisplayOrder = 20,
        ResetOnSpawn = false,
        IgnoreGuiInset = DeviceUtil.isSmallScreen()
    }
    local t2 = {
        src.createElement(DarkBackground, {
            BackgroundTransparency = 0.4,
            AppId = p1.AppId
        })
    }
    local v4 = #t2
    local t3 = {}
    local v5 = #t3
    local t4 = {
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        Modal = true,
        AutoButtonColor = false,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(142.5, 54.5),
        BackgroundColor3 = Theme.backgroundTertiary
    }
    local t5 = {
        src.createElement(ScaleComponent, {
            MaximumSize = Vector2.new(600, 229.5),
            ScreenPadding = Vector2.new(24, 24)
        }),
        src.createElement(Empty, {
            Position = UDim2.fromScale(0, 0),
            Size = UDim2.fromScale(1, 0.75)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder
            }),
            src.createElement(AutoSizedText, {
                TextSize = 12,
                Text = "You Survived!",
                LayoutOrder = 0,
                Font = Enum.Font.SourceSansBold,
                Limits = Vector2.new(300, 60)
            }),
            src.createElement(AutoSizedText, {
                TextSize = 8,
                Text = "Click \"Continue\" to play endless mode.",
                LayoutOrder = 0,
                Font = Enum.Font.SourceSans,
                Limits = Vector2.new(300, 60)
            })
        })
    }
    local v6 = #t5
    local t6 = {
        Position = UDim2.fromScale(0, 0.75),
        Size = UDim2.fromScale(1, 0.25)
    }
    local t7 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 5)
        })
    }
    local v7 = #t7
    local v8 = not v2

    v8 = v8 and src.createElement(Button, {
        Text = "<b>Continue</b>",
        LayoutOrder = 0,
        BackgroundColor3 = Theme.mcGreen,
        Size = UDim2.fromScale(0.28, 1),
        OnClick = function() -- OnClick | line: 101
            -- upvalues: p1 (copy), Flamework (copy), AudioCategory (copy), GameCoreClientConfig (copy), AudioManager (copy)
            AudioManager:playAudio(GameCoreClientConfig.Sounds.UI_CLICK, {
                category = AudioCategory.UI
            })
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(p1.AppId)
        end
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 3.795918367346939,
            DominantAxis = "Height"
        })
    })

    if v8 then
        t7[v7 + 1] = v8
    end

    local v9 = #t7 + 1

    if v2 then
        t7[v9] = src.createElement(AutoSizedText, {
            TextSize = 8,
            Text = "Returning to lobby...",
            LayoutOrder = 1,
            Font = Enum.Font.SourceSans,
            Limits = Vector2.new(300, 60)
        })
    else
        t7[v9] = src.createElement(Button, {
            Text = "<b>Exit to Lobby</b>",
            LayoutOrder = 1,
            BackgroundColor3 = Theme.mcGreen,
            Size = UDim2.fromScale(0.28, 1),
            OnClick = function() -- OnClick | line: 122
                -- upvalues: v3 (copy), AudioCategory (copy), DeviceUtil (copy), GameCoreClientConfig (copy), AudioManager (copy), default (copy)
                v3(true)
                AudioManager:playAudio(GameCoreClientConfig.Sounds.UI_CLICK, {
                    category = AudioCategory.UI
                })

                if not DeviceUtil.isHoarceKat() then
                    default.Client:Get("TeleportToLobby"):SendToServer()
                end
            end
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 3.795918367346939,
                DominantAxis = "Height"
            })
        })
    end

    t5[v6 + 1] = src.createElement(Empty, t6, t7)
    t3[v5 + 1] = src.createElement("ImageButton", t4, t5)
    t2[v4 + 1] = src.createElement(SlideIn, {}, t3)

    return src.createElement("ScreenGui", t1, t2)
end

local v10 = src2.new(src)(v1)

return {
    SurvivalEndedModal = src3.connect(function(_, p4) -- line: 150
        local t10 = {}

        for v11, v12 in p4 do
            t10[v11] = v12
        end

        return t10
    end)(v10)
}
