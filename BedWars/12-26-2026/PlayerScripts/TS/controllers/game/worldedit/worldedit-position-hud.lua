-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")

local function v1(p1, _) -- line: 6
    -- upvalues: ColorUtil (copy), src (copy)
    return src.createFragment({
        WorldEditPositionGUI = src.createElement("ScreenGui", {
            ResetOnSpawn = false
        }, {
            WorldEditPositionFrame = src.createElement("Frame", {
                BackgroundTransparency = 0.35,
                Size = UDim2.fromScale(0.1, 0.1),
                Position = UDim2.fromScale(1, 0.8),
                AnchorPoint = Vector2.new(1, 1),
                BackgroundColor3 = Color3.fromRGB(0, 0, 0)
            }, {
                src.createElement("UIPadding", {
                    PaddingLeft = UDim.new(0.02, 0),
                    PaddingRight = UDim.new(0.02, 0)
                }),
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0, 3)
                }),
                Label = src.createElement("TextLabel", {
                    BackgroundTransparency = 1,
                    TextXAlignment = "Left",
                    RichText = true,
                    TextScaled = true,
                    TextColor3 = Color3.fromRGB(255, 255, 255),
                    Text = p1.Label,
                    Font = Enum.Font.ArialBold,
                    Size = UDim2.fromScale(1, 0.25),
                    Position = UDim2.fromScale(0, 0),
                    AnchorPoint = Vector2.new(0, 0)
                }, {
                    src.createElement("UITextSizeConstraint", {
                        MaxTextSize = 16
                    })
                }),
                Pos1Display = src.createElement("TextLabel", {
                    BackgroundTransparency = 1,
                    TextXAlignment = "Left",
                    RichText = true,
                    TextScaled = true,
                    TextColor3 = Color3.fromRGB(255, 255, 255),
                    Text = "<font color=\"" .. ColorUtil.richTextColor(p1.Pos1Color) .. "\">POS1:</font> (" .. tostring(p1.Pos1 or "Unset") .. ")",
                    Font = Enum.Font.Arial,
                    Size = UDim2.fromScale(1, 0.25),
                    Position = UDim2.fromScale(0, 0.25),
                    AnchorPoint = Vector2.new(0, 0)
                }, {
                    src.createElement("UITextSizeConstraint", {
                        MaxTextSize = 16
                    })
                }),
                Pos2Display = src.createElement("TextLabel", {
                    BackgroundTransparency = 1,
                    TextXAlignment = "Left",
                    RichText = true,
                    TextScaled = true,
                    TextColor3 = Color3.fromRGB(255, 255, 255),
                    Text = "<font color=\"" .. ColorUtil.richTextColor(p1.Pos2Color) .. "\">POS2:</font> (" .. tostring(p1.Pos2 or "Unset") .. ")",
                    Font = Enum.Font.Arial,
                    Size = UDim2.fromScale(1, 0.25),
                    Position = UDim2.fromScale(0, 0.5),
                    AnchorPoint = Vector2.new(0, 0)
                }, {
                    src.createElement("UITextSizeConstraint", {
                        MaxTextSize = 16
                    })
                }),
                SizeDisplay = src.createElement("TextLabel", {
                    BackgroundTransparency = 1,
                    TextXAlignment = "Left",
                    RichText = true,
                    TextScaled = true,
                    TextColor3 = Color3.fromRGB(255, 255, 255),
                    Text = "<font color=\"" .. ColorUtil.richTextColor(p1.SizeColor) .. "\">SIZE:</font> (" .. tostring(p1.Size or "Unset") .. ")",
                    Font = Enum.Font.Arial,
                    Size = UDim2.fromScale(1, 0.25),
                    Position = UDim2.fromScale(0, 0.75),
                    AnchorPoint = Vector2.new(0, 0)
                }, {
                    src.createElement("UITextSizeConstraint", {
                        MaxTextSize = 16
                    })
                })
            })
        })
    })
end

return {
    WorldToolPositionHUD = src2.new(src)(v1)
}
