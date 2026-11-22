-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, CircularProgress, Empty, TooltipContainer = out.AutoSizedText, out.CircularProgress, out.Empty, out.TooltipContainer
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local SurvivalConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "survival", "survival-constants").SurvivalConstants

local function v1(p1, p2) -- line: 12
    -- upvalues: AutoSizedText (copy), CircularProgress (copy), Empty (copy), TooltipContainer (copy), src (copy), BedwarsImageId (copy), SurvivalConstants (copy)
    local _, _ = p2.useEffect, p2.useState
    local v2 = p1.Chain >= SurvivalConstants.COMBO_BOOST_AMOUNT
    local t1 = {
        DisplayOrder = 10,
        ResetOnSpawn = false
    }
    local t2 = {}
    local v3 = #t2
    local t3 = {
        Size = UDim2.fromScale(0.13, 0.13),
        Position = UDim2.new(0.8, 0, 0.1, 0)
    }
    local t4 = {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1.5
        }),
        BackgroundCircle = src.createElement("ImageLabel", {
            ImageTransparency = 0,
            ScaleType = "Fit",
            BackgroundTransparency = 1,
            ZIndex = 9,
            Size = UDim2.fromScale(1, 1),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Image = BedwarsImageId.CIRCLE_PROGRESS_BAR,
            ImageColor3 = if v2 then Color3.fromRGB(255, 179, 79) else Color3.fromRGB(255, 242, 79)
        }),
        src.createElement(CircularProgress, {
            Progress = 0,
            ZIndex = 10,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Color = Color3.fromRGB(102, 102, 102),
            Duration = SurvivalConstants.COMBO_COOLDOWN
        }),
        ChainCount = src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            TextScaled = true,
            Size = UDim2.fromScale(0.5, 0.6),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.45),
            Text = tostring(p1.Chain),
            Font = Enum.Font.GothamBold,
            TextColor3 = if v2 then Color3.fromRGB(255, 242, 79) else Color3.fromRGB(255, 255, 255)
        }, {
            src.createElement("UIStroke", {
                Color = if v2 then Color3.fromRGB(138, 92, 5) else Color3.fromRGB(0, 0, 0)
            })
        }),
        StreakText = src.createElement("TextLabel", {
            Text = "STREAK",
            TextScaled = true,
            BackgroundTransparency = 1,
            ZIndex = 11,
            Size = UDim2.fromScale(0.4, 0.2),
            AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.fromScale(0.5, 0.6),
            TextColor3 = if v2 then Color3.fromRGB(255, 242, 79) else Color3.fromRGB(255, 255, 255),
            Font = Enum.Font.GothamBold
        }, {
            src.createElement("UIStroke", {
                Color = if v2 then Color3.fromRGB(138, 92, 5) else Color3.fromRGB(0, 0, 0)
            })
        })
    }
    local v4 = #t4
    local v5 = v2 and src.createElement(TooltipContainer, {}, {
        src.createElement(AutoSizedText, {
            Text = "ON FIRE! Deal increased damage!",
            TextSize = 16,
            Font = Enum.Font.SourceSansBold,
            Limits = Vector2.new(300, 60)
        })
    })

    if v5 then
        t4[v4 + 1] = v5
    end

    t2[v3 + 1] = src.createElement(Empty, t3, t4)

    return src.createFragment({
        SurvivalComboUi = src.createElement("ScreenGui", t1, t2)
    })
end

return {
    SurvivalComboUi = src2.new(src)(v1)
}
