-- https://lua.expert

local src = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local WorldGuardRegionNametag = src.Component:extend("WorldGuardRegionNametag")

function WorldGuardRegionNametag.init(_) -- line: 7
end

function WorldGuardRegionNametag.render(p2) -- line: 9
    -- upvalues: src (copy)
    return src.createFragment({
        ["WorldGuardRegionBillboard_" .. p2.props.regionId] = src.createElement("BillboardGui", {
            ExtentsOffset = Vector3.new(0, 0, 0),
            MaxDistance = 110,
            AlwaysOnTop = true,
            Adornee = p2.props.adornee,
            Size = UDim2.fromScale(7.5, 2.5)
        }, {
            BillboardFrame = src.createElement("ImageLabel", {
                BackgroundTransparency = 0.2,
                BorderSizePixel = 0,
                Size = UDim2.fromScale(1, 1),
                BackgroundColor3 = Color3.fromRGB(43, 20, 38),
                Visible = p2.props.visible
            }, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0.15, 0)
                }),
                TextArea = src.createElement("Frame", {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    Size = UDim2.fromScale(0.85, 0.85)
                }, {
                    Id = src.createElement("TextLabel", {
                        TextStrokeTransparency = 0,
                        TextScaled = true,
                        RichText = true,
                        BackgroundTransparency = 1,
                        AnchorPoint = Vector2.new(0, 0),
                        Text = p2.props.regionId,
                        Font = Enum.Font.Arial,
                        Size = UDim2.fromScale(1, 1),
                        Position = UDim2.fromScale(0, 0),
                        TextStrokeColor3 = Color3.fromRGB(43, 20, 38),
                        TextColor3 = Color3.fromRGB(255, 255, 255)
                    })
                })
            })
        })
    })
end

function WorldGuardRegionNametag.didMount(_) -- line: 53
end

return {
    WorldGuardRegionNametag = WorldGuardRegionNametag
}
