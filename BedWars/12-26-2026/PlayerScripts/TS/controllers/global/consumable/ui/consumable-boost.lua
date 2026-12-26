-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ColorUtil, Countdown, StringUtil = out.AutoSizedText, out.ColorUtil, out.Countdown, out.StringUtil
local TooltipContainer = out.TooltipContainer
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local getConsumableMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "consumable", "consumable-type-meta").getConsumableMeta

local function v1(p1, p2) -- line: 12
    -- upvalues: AutoSizedText (copy), ColorUtil (copy), Countdown (copy), StringUtil (copy), TooltipContainer (copy), src (copy), getConsumableMeta (copy)
    local _ = p2.useState
    local v2 = getConsumableMeta(p1.Consumable.consumable)
    local t1 = {
        SizeConstraint = "RelativeYY",
        BackgroundTransparency = 0.3,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = ColorUtil.BLACK
    }
    local t2 = {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(1, 0)
        }),
        src.createElement("ImageLabel", {
            ScaleType = "Fit",
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.7, 0.7),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Image = v2.image
        })
    }
    local v3 = #t2
    local v4 = p1.Consumable.matchUsesLeft ~= nil and src.createElement("Frame", {
        BorderSizePixel = 0,
        Size = UDim2.fromScale(0.4, 0.4),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.9, 0.9),
        BackgroundColor3 = Color3.fromRGB(2, 135, 236)
    }, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(1, 0)
        }),
        src.createElement("TextLabel", {
            TextScaled = true,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.7, 0.7),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Text = "x" .. tostring(p1.Consumable.matchUsesLeft),
            TextColor3 = ColorUtil.WHITE,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
        })
    })

    if v4 then
        t2[v3 + 1] = v4
    end

    local v6 = #t2
    local v7 = p1.Consumable.endTime ~= nil and src.createElement(Countdown, {
        TextLabel = {
            Size = UDim2.fromScale(0.7, 0.6),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5)
        },
        CountdownConfig = {
            days = false
        },
        EndTime = p1.Consumable.endTime
    })

    if v7 then
        t2[v6 + 1] = v7
    end

    local v8 = #t2
    local t5 = {
        src.createElement(AutoSizedText, {
            TextSize = 16,
            Text = v2.displayName,
            Font = Enum.Font.SourceSansBold,
            Limits = Vector2.new(300, 60)
        })
    }
    local v9 = #t5
    local v10 = p1.Consumable.endTime ~= nil and src.createElement(AutoSizedText, {
        TextSize = 14,
        Text = StringUtil.fromNow(p1.Consumable.endTime, {
            hideIfZero = true
        }),
        Font = Enum.Font.SourceSans,
        TextColor3 = Color3.fromRGB(2, 135, 236),
        Limits = Vector2.new(300, 60)
    })

    if v10 then
        t5[v9 + 1] = v10
    end

    local v11 = #t5
    local v12 = p1.Consumable.matchUsesLeft ~= nil and src.createElement(AutoSizedText, {
        TextSize = 14,
        Text = tostring(p1.Consumable.matchUsesLeft) .. " Match Uses Left",
        Font = Enum.Font.SourceSans,
        TextColor3 = Color3.fromRGB(2, 135, 236),
        Limits = Vector2.new(300, 60)
    })

    if v12 then
        t5[v11 + 1] = v12
    end

    local v13 = #t5
    local v14 = v2.description ~= nil and src.createElement(AutoSizedText, {
        TextSize = 14,
        Text = v2.description,
        Font = Enum.Font.SourceSans,
        TextColor3 = Color3.fromRGB(191, 191, 191),
        Limits = Vector2.new(300, 60)
    })

    if v14 then
        t5[v13 + 1] = v14
    end

    t2[v8 + 1] = src.createElement(TooltipContainer, {}, t5)

    return src.createElement("Frame", t1, t2)
end

return {
    ConsumableBoost = src2.new(src)(v1)
}
