-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local useSpring = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-spring", "src").useSpring

local function v1(p1, p2) -- line: 6
    -- upvalues: src (copy), useSpring (copy)
    local v2 = p2.useMemo(function() -- line: 7
        -- upvalues: p1 (copy)
        return p1.health / p1.maxHealth
    end, {
        p1.health,
        p1.maxHealth
    })
    local v3 = p2.useMemo(function() -- line: 10
        -- upvalues: v2 (copy)
        return 1 / v2
    end, { v2 })
    local v4 = useSpring(p2, {
        config = {
            tension = 440,
            friction = 26,
            mass = 0.6
        },
        to = {
            size1 = UDim2.fromScale(v2, 1),
            size2 = UDim2.fromScale(v3, 1)
        }
    }, { v2, v3 })

    return src.createElement("Frame", {
        BackgroundTransparency = 0.7,
        Size = UDim2.fromScale(1, 1),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 7.138613861386139
        }),
        src.createElement("UIStroke", {
            Thickness = 4,
            Color = Color3.fromRGB(255, 255, 255)
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(1, 0)
        }),
        src.createElement("UISizeConstraint", {
            MaxSize = Vector2.new(150, 150)
        }),
        src.createElement("Frame", {
            ClipsDescendants = true,
            BackgroundTransparency = 1,
            Size = v4.size1,
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.fromScale(0, 0.5)
        }, {
            src.createElement("Frame", {
                AnchorPoint = Vector2.new(0, 0.5),
                Size = v4.size2,
                Position = UDim2.fromScale(0, 0.5),
                BackgroundColor3 = Color3.fromRGB(238, 114, 0)
            }, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(1, 0)
                })
            })
        }),
        src.createElement("TextLabel", {
            TextScaled = true,
            RichText = true,
            BackgroundTransparency = 1,
            Font = "RobotoCondensed",
            ZIndex = 2,
            Size = UDim2.fromScale(0.8, 0.8),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Text = "<b>" .. tostring((math.round(p1.health))) .. "/" .. tostring((math.round(p1.maxHealth))) .. "</b>",
            TextColor3 = Color3.fromRGB(255, 255, 255)
        })
    })
end

return {
    EnemyHealthbar = src2.new(src)(v1)
}
