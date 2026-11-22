-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, Empty, TooltipContainer = out.AutoSizedText, out.Empty, out.TooltipContainer
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local SeahorseUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "seahorse", "seahorse-util").SeahorseUtil
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local t1 = {
    images.kits.seahorse.seahorse_level_1,
    images.kits.seahorse.seahorse_level_4,
    images.kits.seahorse.seahorse_level_3,
    images.kits.seahorse.seahorse_level_2
}

local function v1(p1, p2) -- line: 13
    -- upvalues: AutoSizedText (copy), Empty (copy), TooltipContainer (copy), src (copy), SeahorseUtil (copy), Theme (copy), t1 (copy)
    local _ = p2.useState
    local v2 = SeahorseUtil:getSeahorseLevelFromStackCount(p1.stacks)

    return src.createElement("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.2, 1)
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 3.667
        }),
        src.createElement(TooltipContainer, {}, {
            src.createElement(AutoSizedText, {
                Text = "Seahorse",
                TextSize = 16,
                Font = Enum.Font.SourceSansBold,
                TextColor3 = Color3.fromRGB(255, 255, 255),
                Limits = Vector2.new(300, 60)
            }),
            src.createElement(AutoSizedText, {
                TextSize = 14,
                Text = "Level " .. tostring(v2),
                Font = Enum.Font.SourceSans,
                TextColor3 = Theme.mcGold,
                Limits = Vector2.new(300, 60)
            }),
            src.createElement(AutoSizedText, {
                TextSize = 14,
                Text = if v2 == SeahorseUtil.MAX_SEAHORSE_LEVEL then "MAX LEVEL" else tostring(SeahorseUtil:getStacksNeededToLevel(p1.stacks)) .. " more stacks to level up",
                Font = Enum.Font.SourceSans,
                Limits = Vector2.new(300, 60)
            })
        }),
        src.createElement(Empty, {
            Size = UDim2.fromScale(1, 1)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                VerticalAlignment = "Center",
                Padding = UDim.new(0, 2)
            }),
            src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                Image = t1[SeahorseUtil:getSeahorseLevelFromStackCount(p1.stacks) + 1]
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                })
            }),
            src.createElement("TextLabel", {
                Font = "LuckiestGuy",
                TextScaled = true,
                TextXAlignment = "Left",
                TextYAlignment = "Center",
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(0.8, 0.8),
                Text = tostring(p1.stacks),
                TextColor3 = Color3.fromRGB(255, 255, 255)
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1.3
                })
            })
        })
    })
end

return {
    SeahorseDisplay = src2.new(src)(v1)
}
