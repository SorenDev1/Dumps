-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, SlideIn = out.ColorUtil, out.SlideIn
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local HalloweenAbilityTreeChoices = RuntimeLib.import(script, script.Parent, "halloween-ability-tree-choices").HalloweenAbilityTreeChoices
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

local function v1(p1, p2) -- line: 11
    -- upvalues: ColorUtil (copy), SlideIn (copy), src (copy), BedwarsImageId (copy), HalloweenAbilityTreeChoices (copy), images (copy)
    local _ = p2.useState
    local createElement = src.createElement
    local t1 = {}
    local t2 = {}
    local createElement2 = src.createElement
    local t3 = {
        BackgroundTransparency = 0.05,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0.5, 1),
        Size = UDim2.fromScale(0.5, 1),
        Position = UDim2.fromScale(1.2, -0.2),
        BackgroundColor3 = Color3.fromHex("#1a1c1e")
    }
    local t4 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 8)
        }),
        src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            ImageTransparency = 0.92,
            Size = UDim2.fromScale(1, 1),
            Image = images.events.halloween.halloween_ability_tree_panel_texture
        }),
        (src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            ImageTransparency = 0,
            Size = UDim2.fromScale(0.08, 0.18),
            AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.fromScale(0.5, 1),
            ImageColor3 = Color3.fromHex("#2f2f2d"),
            Image = BedwarsImageId.TRIANGLE_DOWN
        }))
    }
    local v2 = src.createElement("Frame", {
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0, 0),
        Size = UDim2.fromScale(1, 0.35),
        Position = UDim2.fromScale(0, 0),
        BackgroundColor3 = Color3.fromHex("#2f2f2d")
    }, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 8)
        }),
        src.createElement("TextLabel", {
            Text = "Select an Upgrade",
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            TextStrokeTransparency = 1,
            TextScaled = true,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(0.8, 0.8),
            AutomaticSize = Enum.AutomaticSize.X,
            Font = Enum.Font.ArialBold,
            TextXAlignment = Enum.TextXAlignment.Center,
            TextColor3 = ColorUtil.WHITE
        }, {
            src.createElement("UIGradient", {
                Rotation = 90,
                Color = ColorSequence.new(Color3.fromHex("#F2F3F2"), Color3.fromHex("#C9CaC9"))
            })
        })
    })

    t4.HalloweenChoiceTitle = v2

    local createElement3 = src.createElement
    local t5 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0, 0),
        Size = UDim2.fromScale(1, 0.65),
        Position = UDim2.fromScale(0, 0.35)
    }
    local t6 = {
        src.createElement(HalloweenAbilityTreeChoices, {
            Size = UDim2.fromScale(0.48, 1),
            Position = UDim2.fromScale(1, 0),
            AnchorPoint = Vector2.new(1, 0),
            onSelected = p1.onSelected,
            halloweenAbilityType = p1.halloweenAbilityOne,
            level = p1.level
        }),
        (src.createElement(HalloweenAbilityTreeChoices, {
            Rotation = 180,
            Size = UDim2.fromScale(0.48, 1),
            Position = UDim2.fromScale(0, 0),
            AnchorPoint = Vector2.new(0, 0),
            onSelected = p1.onSelected,
            halloweenAbilityType = p1.halloweenAbilityTwo,
            level = p1.level
        }))
    }
    local v3 = src.createElement("Frame", {
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        ZIndex = 3,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromScale(0.12, 0.8),
        Position = UDim2.fromScale(0.5, 0.5),
        BackgroundColor3 = Color3.fromHex("#aa7c47")
    }, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(1, 0)
        }),
        src.createElement("UIStroke", {
            Thickness = 1,
            Color = Color3.fromHex("#1d1a1e")
        })
    })

    t6.HalloweenLevelCircleBackground = v3

    local v4 = src.createElement("ImageLabel", {
        BackgroundTransparency = 1,
        ImageTransparency = 0,
        ZIndex = 2,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromScale(0.3, 1.6),
        Position = UDim2.fromScale(0.5, 0.5),
        Image = BedwarsImageId.MISSION_TICKET_GLOW
    })

    t6 = {
        HalloweenLevelCircleBackground = v3,
        t6[1],
        t6[2],
        v4
    }
    t6.HalloweenLevelCircle = src.createElement("Frame", {
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        ZIndex = 4,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromScale(0.1, 0.7),
        Position = UDim2.fromScale(0.5, 0.5),
        BackgroundColor3 = Color3.fromHex("#1d1a1e")
    }, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(1, 0)
        }),
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            TextStrokeTransparency = 0,
            TextScaled = true,
            ZIndex = 5,
            Text = tostring(p1.level),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(0.7, 0.7),
            AutomaticSize = Enum.AutomaticSize.X,
            Font = Enum.Font.ArialBold,
            TextStrokeColor3 = Color3.fromHex("#aa7c47"),
            TextXAlignment = Enum.TextXAlignment.Center,
            TextColor3 = Color3.fromHex("#f6cd8e")
        })
    })
    t2.HalloweenChoiceArea = createElement2("Frame", t3, {
        HalloweenChoiceTitle = v2,
        t4[1],
        t4[2],
        t4[3],
        createElement3("Frame", t5, t6)
    })

    return createElement(SlideIn, t1, t2)
end

return {
    HalloweenAbilityTreeChoiceArea = src2.new(src)(v1)
}
