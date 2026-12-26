-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, Button, ColorUtil, TooltipContainer = out.AutoSizedText, out.Button, out.ColorUtil, out.TooltipContainer
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local t1 = { "LEATHER", "IRON", "DIAMOND", "EMERALD" }

local function v1(p1) -- line: 12
    -- upvalues: AutoSizedText (copy), Button (copy), ColorUtil (copy), TooltipContainer (copy), src (copy), BedwarsImageId (copy), t1 (copy)
    local t2 = {}

    for v2, v3 in p1 do
        t2[v2] = v3
    end

    t2.OnSwitchArmorSet = nil
    t2.CurrentArmorSet = nil

    local v4 = if type(p1.ZIndex) == "number" then p1.ZIndex else 1
    local t3 = {
        OnClick = function() -- OnClick | line: 23
            -- upvalues: p1 (copy), t1 (copy)
            local v5 = p1.CurrentArmorSet or "LEATHER"
            local v6 = (table.find(t1, v5) or 0) - 1

            if not (v6 >= 0) then
                v6 = 0
            end

            local v7 = t1[(v6 + 1) % #t1 + 1]

            p1.OnSwitchArmorSet(v7)
        end
    }

    for v8, v9 in t2 do
        t3[v8] = v9
    end

    return src.createElement(Button, t3, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        }),
        src.createElement("Frame", {
            BackgroundTransparency = 0.75,
            BackgroundColor3 = ColorUtil.BLACK,
            Size = UDim2.fromScale(1, 1),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            ZIndex = v4 + 1
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.22, 0)
            }),
            src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Image = BedwarsImageId.SHIELD,
                Size = UDim2.fromScale(0.65, 0.65),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                ScaleType = Enum.ScaleType.Fit,
                SizeConstraint = Enum.SizeConstraint.RelativeYY,
                ZIndex = v4 + 2
            })
        }),
        src.createElement(TooltipContainer, {}, {
            src.createElement(AutoSizedText, {
                Text = "Switch Armor Type",
                TextSize = 16,
                Font = Enum.Font.SourceSansBold,
                Limits = Vector2.new(300, 60)
            })
        })
    })
end

return {
    ArmorTrimSwitchArmorTypeButton = src2.new(src)(v1)
}
