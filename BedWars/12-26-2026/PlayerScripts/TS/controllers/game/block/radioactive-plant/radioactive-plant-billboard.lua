-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local billboard = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images").ui.common.billboard
local image = getItemMeta(ItemType.IRON).image
local image2 = getItemMeta(ItemType.DIAMOND).image

local function v1(p1, p2) -- line: 14
    -- upvalues: src (copy), billboard (copy), image (copy), image2 (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(0)
    local v4, v5 = useState(0)

    useEffect(function() -- line: 21
        -- upvalues: p1 (copy), v3 (copy), v5 (copy)
        p1.radioactivePlantInstance:GetAttributeChangedSignal("IronDeposits"):Connect(function() -- line: 22
            -- upvalues: p1 (copy), v3 (copy)
            v3((p1.radioactivePlantInstance:GetAttribute("IronDeposits")))
        end)
        p1.radioactivePlantInstance:GetAttributeChangedSignal("DiamondDeposits"):Connect(function() -- line: 26
            -- upvalues: p1 (copy), v5 (copy)
            v5((p1.radioactivePlantInstance:GetAttribute("DiamondDeposits")))
        end)
    end, {})

    return src.createFragment({
        RadioactivePlantBillboard = src.createElement("BillboardGui", {
            ExtentsOffset = Vector3.new(0, 3.5, 0),
            MaxDistance = 30,
            Adornee = p1.radioactivePlantInstance,
            Size = UDim2.fromScale(5, 6)
        }, {
            BillboardFrame = src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                Image = billboard,
                ImageColor3 = Color3.fromRGB(0, 255, 204)
            }, {
                UsableArea = src.createElement("Frame", {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    AnchorPoint = Vector2.new(0.5, 0.6),
                    Position = UDim2.fromScale(0.5, 0.5),
                    Size = UDim2.fromScale(0.8, 0.7)
                }, {
                    DepositedHeader = src.createElement("TextLabel", {
                        Text = "<b>DEPOSITED</b>",
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        RichText = true,
                        TextScaled = true,
                        Size = UDim2.fromScale(1, 0.25),
                        Font = Enum.Font.RobotoMono,
                        TextColor3 = Color3.fromRGB(255, 255, 255)
                    }),
                    DepositedContainer = src.createElement("Frame", {
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        Size = UDim2.fromScale(1, 0.75),
                        Position = UDim2.fromScale(0, 0.35)
                    }, {
                        src.createElement("UIPadding", {
                            PaddingLeft = UDim.new(0.15, 0)
                        }),
                        IronDeposited = src.createElement("Frame", {
                            BackgroundTransparency = 1,
                            BorderSizePixel = 0,
                            Size = UDim2.fromScale(1, 0.35)
                        }, {
                            IronIcon = src.createElement("ImageLabel", {
                                BackgroundTransparency = 0.75,
                                BorderSizePixel = 0,
                                Image = image,
                                BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                                Size = UDim2.fromScale(0.4, 1),
                                SizeConstraint = Enum.SizeConstraint.RelativeXY,
                                ScaleType = Enum.ScaleType.Fit
                            }, {
                                src.createElement("UIStroke", {
                                    Thickness = 1,
                                    Transparency = 0.75
                                }),
                                src.createElement("UICorner", {
                                    CornerRadius = UDim.new(0, 4)
                                })
                            }),
                            IronCounter = src.createElement("TextLabel", {
                                BorderSizePixel = 0,
                                BackgroundTransparency = 1,
                                RichText = true,
                                TextScaled = true,
                                Text = "x<b>" .. tostring(v2) .. "</b>",
                                Position = UDim2.fromScale(0.4, 0.15),
                                Size = UDim2.fromScale(0.6, 0.8),
                                TextColor3 = Color3.fromRGB(255, 255, 255),
                                Font = Enum.Font.RobotoMono
                            })
                        }),
                        DiamondsDeposited = src.createElement("Frame", {
                            BackgroundTransparency = 1,
                            BorderSizePixel = 0,
                            Size = UDim2.fromScale(1, 0.35),
                            Position = UDim2.fromScale(0, 0.4)
                        }, {
                            DiamondIcon = src.createElement("ImageLabel", {
                                BackgroundTransparency = 0.75,
                                BorderSizePixel = 0,
                                Image = image2,
                                BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                                Size = UDim2.fromScale(0.4, 1),
                                SizeConstraint = Enum.SizeConstraint.RelativeXY,
                                ScaleType = Enum.ScaleType.Fit
                            }, {
                                src.createElement("UIStroke", {
                                    Thickness = 1,
                                    Transparency = 0.75
                                }),
                                src.createElement("UICorner", {
                                    CornerRadius = UDim.new(0, 4)
                                })
                            }),
                            DiamondsCounter = src.createElement("TextLabel", {
                                BorderSizePixel = 0,
                                BackgroundTransparency = 1,
                                RichText = true,
                                TextScaled = true,
                                Text = "x<b>" .. tostring(v4) .. "</b>",
                                Position = UDim2.fromScale(0.4, 0.15),
                                Size = UDim2.fromScale(0.6, 0.8),
                                TextColor3 = Color3.fromRGB(255, 255, 255),
                                Font = Enum.Font.RobotoMono
                            })
                        })
                    })
                })
            })
        })
    })
end

return {
    RadioactivePlantBillboard = src2.new(src)(v1)
}
