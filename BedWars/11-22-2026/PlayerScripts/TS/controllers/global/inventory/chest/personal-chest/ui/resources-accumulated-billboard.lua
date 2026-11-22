-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BalanceFile = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "balance-file").BalanceFile
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local billboard = images.ui.common.billboard
local iron_image, emerald_image = images.items.resources.iron_image, images.items.resources.emerald_image

local function v1(p1, p2) -- line: 14
    -- upvalues: Maid (copy), src (copy), BalanceFile (copy), ItemType (copy), billboard (copy), iron_image (copy), emerald_image (copy)
    local useEffect, useState, _ = p2.useEffect, p2.useState, p2.useMemo
    local v2, v3 = useState(0)
    local v4, v5 = useState(0)
    local v6, v7 = useState(false)

    useEffect(function() -- line: 21
        -- upvalues: p1 (copy), v3 (copy), v5 (copy), v7 (copy), Maid (copy), ItemType (copy)
        local v8 = Maid.new()

        v8:GiveTask(p1.updateResourceCountsSignal:Connect(function(p3) -- line: 23
            -- upvalues: v3 (copy), v5 (copy), ItemType (copy)
            local v9 = p3[ItemType.IRON]

            if v9 == nil then
                v9 = 0
            end

            v3(v9)

            local v10 = p3[ItemType.EMERALD]

            if v10 == nil then
                v10 = 0
            end

            v5(v10)
        end))
        v8:GiveTask(p1.enableBillboardSignal:Connect(function(p4) -- line: 39
            -- upvalues: v7 (copy)
            v7(p4)
        end))

        return function() -- line: 42
            -- upvalues: v8 (copy)
            v8:DoCleaning()
        end
    end, {})

    return src.createFragment({
        ChestBillboard = src.createElement("BillboardGui", {
            ExtentsOffset = Vector3.new(0, 3, 0),
            AlwaysOnTop = true,
            Adornee = p1.chest,
            Size = UDim2.fromScale(5, 6),
            MaxDistance = BalanceFile.SPLIT_RANGE,
            Enabled = v6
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
                    AccumulatedHeader = src.createElement("TextLabel", {
                        Text = "RESOURCES ACCUMULATED",
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        RichText = true,
                        TextScaled = true,
                        Size = UDim2.fromScale(1, 0.225),
                        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold, Enum.FontStyle.Normal),
                        TextColor3 = Color3.fromRGB(255, 255, 255)
                    }),
                    Container = src.createElement("Frame", {
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        Size = UDim2.fromScale(1, 0.725),
                        Position = UDim2.fromScale(0, 0.3725)
                    }, {
                        src.createElement("UIPadding", {
                            PaddingLeft = UDim.new(0.15, 0)
                        }),
                        IronAccumulated = src.createElement("Frame", {
                            BackgroundTransparency = 1,
                            BorderSizePixel = 0,
                            Size = UDim2.fromScale(1, 0.35)
                        }, {
                            IronIcon = src.createElement("ImageLabel", {
                                BackgroundTransparency = 0.75,
                                BorderSizePixel = 0,
                                Image = iron_image,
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
                                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
                            })
                        }),
                        EmeraldsAccumulated = src.createElement("Frame", {
                            BackgroundTransparency = 1,
                            BorderSizePixel = 0,
                            Size = UDim2.fromScale(1, 0.35),
                            Position = UDim2.fromScale(0, 0.4)
                        }, {
                            EmeraldIcon = src.createElement("ImageLabel", {
                                BackgroundTransparency = 0.75,
                                BorderSizePixel = 0,
                                Image = emerald_image,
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
                            EmeraldCounter = src.createElement("TextLabel", {
                                BorderSizePixel = 0,
                                BackgroundTransparency = 1,
                                RichText = true,
                                TextScaled = true,
                                Text = "x<b>" .. tostring(v4) .. "</b>",
                                Position = UDim2.fromScale(0.4, 0.15),
                                Size = UDim2.fromScale(0.6, 0.8),
                                TextColor3 = Color3.fromRGB(255, 255, 255),
                                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
                            })
                        })
                    })
                })
            })
        })
    })
end

return {
    ResourcesAccumulatedBillboard = src2.new(src)(v1)
}
