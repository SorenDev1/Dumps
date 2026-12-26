-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty, AudioManager = out.ColorUtil, out.Empty, out.AudioManager
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local HotbarPartyButton = src.Component:extend("HotbarPartyButton")

function HotbarPartyButton.init(p1) -- line: 15
    -- upvalues: Maid (copy), src (copy)
    p1.bgRef = src.createRef()
    p1.hoverMaid = Maid.new()
end

function HotbarPartyButton.render(p2) -- line: 19
    -- upvalues: ColorUtil (copy), Empty (copy), AudioManager (copy), src (copy), TweenService (copy), GameSound (copy), Theme (copy)
    return src.createElement("ImageButton", {
        Size = UDim2.fromScale(0.3, 0.5),
        BackgroundColor3 = Theme.backgroundPrimary,
        BorderSizePixel = 0,
        LayoutOrder = p2.props.LayoutOrder,
        [src.Event.MouseEnter] = function(_) -- line: 26
            -- upvalues: p2 (copy), TweenService (copy)
            p2.hoverMaid:DoCleaning()

            local v1 = TweenService:Create(p2.bgRef:getValue(), TweenInfo.new(0.12), {
                BackgroundTransparency = 0.9
            })

            v1:Play()
            p2.hoverMaid:GiveTask(function() -- line: 32
                -- upvalues: v1 (copy)
                v1:Cancel()
            end)
        end,
        [src.Event.MouseLeave] = function(_) -- line: 36
            -- upvalues: p2 (copy), TweenService (copy)
            p2.hoverMaid:DoCleaning()

            local v2 = TweenService:Create(p2.bgRef:getValue(), TweenInfo.new(0.12), {
                BackgroundTransparency = 1
            })

            v2:Play()
            p2.hoverMaid:GiveTask(function() -- line: 42
                -- upvalues: v2 (copy)
                v2:Cancel()
            end)
        end,
        [src.Event.MouseButton1Click] = function() -- line: 46
            -- upvalues: p2 (copy), AudioManager (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.UI_OPEN)
            p2.props.OnClick()
        end,
        AutoButtonColor = false
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 4.469387755102041
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.1, 0)
        }),
        src.createElement("Frame", {
            [src.Ref] = p2.bgRef,
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = ColorUtil.WHITE,
            BackgroundTransparency = 1,
            BorderSizePixel = 0
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.05, 0)
            })
        }),
        src.createElement(Empty, {
            Size = UDim2.fromScale(1, 1)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                VerticalAlignment = "Center"
            }),
            src.createElement(Empty, {
                SizeConstraint = "RelativeYY",
                Size = UDim2.fromScale(0.5, 0)
            }),
            src.createElement("ImageLabel", {
                SizeConstraint = "RelativeYY",
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Size = UDim2.fromScale(0.6, 0.6),
                Image = p2.props.Image
            }),
            src.createElement("TextLabel", {
                SizeConstraint = "RelativeYY",
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                TextScaled = true,
                Text = p2.props.Text,
                Size = UDim2.fromScale(3.1693877551020404, 0.55),
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                TextColor3 = ColorUtil.WHITE
            }),
            src.createElement(Empty, {
                SizeConstraint = "RelativeYY",
                Size = UDim2.fromScale(0.2, 0)
            })
        })
    })
end

function HotbarPartyButton.willUnmount(p5) -- line: 104
    p5.hoverMaid:DoCleaning()
end

return {
    HotbarPartyButton = HotbarPartyButton
}
