-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

local function v1(p1, p2) -- line: 6
    -- upvalues: src (copy), images (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(0)

    useEffect(function() -- line: 10
        -- upvalues: p1 (copy), v3 (copy)
        local connection = p1.candlesDiscoveredSignal:Connect(function(p3) -- line: 11
            -- upvalues: v3 (copy)
            v3(p3)
        end)

        return function() -- line: 14
            -- upvalues: connection (copy)
            connection:Disconnect()
        end
    end, {})

    return src.createElement("ScreenGui", {
        ResetOnSpawn = true
    }, {
        ScreenContainer = src.createElement("Frame", {
            BorderSizePixel = 0,
            Transparency = 1,
            Size = UDim2.fromScale(1, 1)
        }, {
            CandlesDiscoveredContainer = src.createElement("Frame", {
                BorderSizePixel = 0,
                Transparency = 1,
                Size = UDim2.fromOffset(125, 50),
                AnchorPoint = Vector2.new(0, 1),
                Position = UDim2.fromScale(0, 1)
            }, {
                src.createElement("UIListLayout", {
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    VerticalAlignment = Enum.VerticalAlignment.Center
                }),
                src.createElement("ImageLabel", {
                    LayoutOrder = 1,
                    BackgroundTransparency = 1,
                    Image = images.events.halloween.candles_discovered_icon,
                    Size = UDim2.fromScale(0.4, 1)
                }),
                src.createElement("TextLabel", {
                    LayoutOrder = 2,
                    RichText = true,
                    TextScaled = true,
                    BackgroundTransparency = 1,
                    Text = tostring(v2) .. "/8",
                    Size = UDim2.fromScale(0.6, 1),
                    Font = Enum.Font.RobotoMono,
                    TextColor3 = Color3.fromRGB(255, 255, 255)
                })
            })
        })
    })
end

return {
    CandlesDiscovered = src2.new(src)(v1)
}
