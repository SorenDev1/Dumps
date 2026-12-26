-- https://lua.expert

local src = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")

return {
    WebEscapeMeter = function(p1) -- WebEscapeMeter | line: 5
        -- upvalues: src (copy)
        return src.createFragment({
            WebEscapeMeter = src.createElement("ScreenGui", {
                ResetOnSpawn = false,
                IgnoreGuiInset = true,
                DisplayOrder = 10
            }, {
                src.createElement("Frame", {
                    BackgroundTransparency = 1,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.68),
                    Size = UDim2.fromOffset(320, 110)
                }, {
                    src.createElement("UIScale", {
                        Scale = p1.Pop
                    }),
                    src.createElement("TextLabel", {
                        BackgroundTransparency = 1,
                        Text = "SPAM JUMP!",
                        TextSize = 40,
                        TextStrokeTransparency = 0,
                        Size = UDim2.new(1, 0, 0, 50),
                        Font = Enum.Font.GothamBlack,
                        TextColor3 = Color3.fromRGB(255, 255, 255),
                        TextStrokeColor3 = Color3.fromHex("2a0f3d")
                    }),
                    src.createElement("Frame", {
                        BackgroundTransparency = 0.2,
                        AnchorPoint = Vector2.new(0.5, 1),
                        Position = UDim2.fromScale(0.5, 1),
                        Size = UDim2.new(1, 0, 0, 34),
                        BackgroundColor3 = Color3.fromHex("2a0f3d")
                    }, {
                        src.createElement("UICorner", {
                            CornerRadius = UDim.new(0.5, 0)
                        }),
                        src.createElement("UIStroke", {
                            Thickness = 3,
                            Color = Color3.fromRGB(255, 255, 255)
                        }),
                        src.createElement("Frame", {
                            Size = p1.Progress:map(function(p2) -- line: 46
                                return UDim2.fromScale(math.clamp(p2, 0, 1), 1)
                            end),
                            BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                        }, {
                            src.createElement("UICorner", {
                                CornerRadius = UDim.new(0.5, 0)
                            })
                        })
                    })
                })
            })
        })
    end
}
