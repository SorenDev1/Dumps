-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Empty = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

local function v1(p1, p2) -- line: 8
    -- upvalues: Empty (copy), src (copy), default (copy), images (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(0)

    useEffect(function() -- line: 12
        -- upvalues: p1 (copy), v3 (copy), default (copy)
        default.Client:OnEvent("SnowConeQueueChanged", function(p3) -- line: 13
            -- upvalues: p1 (copy), v3 (copy)
            if p3.snowConeMachine == p1.SnowConeMachine then
                v3(p3.numberInQueue)
            end
        end)
    end, {})

    if v2 == 0 then
        return src.createElement(Empty)
    end

    return src.createElement("ImageLabel", {
        Transparency = 1,
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }, {
        src.createElement("ImageLabel", {
            Transparency = 0.8,
            Position = UDim2.fromScale(0.5, 0.45),
            Size = UDim2.fromScale(1, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 8)
            })
        }),
        src.createElement("Frame", {
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.4, 0.4),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder
            }),
            SnowConeImage = src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                LayoutOrder = 3,
                Image = images.items.snow_cone_image,
                BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                Size = UDim2.fromScale(0.8, 0.8),
                SizeConstraint = Enum.SizeConstraint.RelativeXY,
                ScaleType = Enum.ScaleType.Fit
            }),
            src.createElement("TextLabel", {
                TextScaled = true,
                BackgroundTransparency = 1,
                Font = "LuckiestGuy",
                TextStrokeTransparency = 0.6,
                LayoutOrder = 1,
                Text = tostring(v2),
                Size = UDim2.fromScale(1, 1),
                AnchorPoint = Vector2.new(0.5, 0.5),
                TextColor3 = Color3.fromRGB(255, 255, 0)
            }),
            src.createElement("TextLabel", {
                Text = "x",
                TextScaled = true,
                BackgroundTransparency = 1,
                Font = "LuckiestGuy",
                TextStrokeTransparency = 0.6,
                LayoutOrder = 2,
                Size = UDim2.fromScale(0.6, 0.6),
                AnchorPoint = Vector2.new(0.5, 0.5),
                TextColor3 = Color3.fromRGB(255, 255, 0)
            })
        })
    })
end

return {
    SnowConeQueueUI = src2.new(src)(v1)
}
