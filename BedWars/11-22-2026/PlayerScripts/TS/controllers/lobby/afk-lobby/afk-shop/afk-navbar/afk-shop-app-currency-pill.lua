-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ColorUtil, Padding, StringUtil = out.AutoSizedText, out.ColorUtil, out.Padding, out.StringUtil
local TooltipContainer = out.TooltipContainer
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local AfkShopUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "afk-area", "afk-lobby", "afk-shop-utils").AfkShopUtils

local function v1(p1, p2) -- line: 14
    -- upvalues: AutoSizedText (copy), ColorUtil (copy), Padding (copy), StringUtil (copy), TooltipContainer (copy), Linear (copy), src (copy), default (copy), AfkShopUtils (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(0)
    local v4 = src.createRef()

    useEffect(function() -- line: 19
        -- upvalues: v4 (copy)
        if v4:getValue() then
            return
        end

        return nil
    end, {})

    local v5 = src.createRef()

    useEffect(function() -- line: 26
        -- upvalues: p1 (copy), v2 (copy), v3 (copy), v5 (copy), StringUtil (copy), Linear (copy), default (copy)
        local v6 = v5:getValue()

        if not v6 then
            return nil
        end

        default(0.5, Linear, function(p3) -- line: 31
            -- upvalues: v6 (copy), StringUtil (copy)
            v6.Text = "<b>" .. StringUtil.formatNumberWithCommas((tonumber(StringUtil.roundNumber(p3, 0)))) .. "</b>"
        end, v2, p1.CurrAmount)
        v3(p1.CurrAmount)
    end, { p1.CurrAmount })

    return src.createFragment({
        CurrencyAmountPill = src.createElement("Frame", {
            Size = UDim2.fromScale(0.5, 1),
            BackgroundColor3 = Color3.fromHex("#39385A"),
            BackgroundTransparency = 0.3,
            BorderSizePixel = 0,
            [src.Ref] = v4
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.5, 0)
            }),
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                HorizontalAlignment = "Center",
                VerticalAlignment = "Center",
                Padding = UDim.new(0, 6)
            }),
            src.createElement(Padding, {
                Padding = {
                    Vertical = 5,
                    Horizontal = 6
                }
            }),
            src.createElement("ImageLabel", {
                SizeConstraint = "RelativeYY",
                ScaleType = "Fit",
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                Image = AfkShopUtils.currencyIcon
            }, {
                src.createElement(TooltipContainer, {}, {
                    src.createElement(AutoSizedText, {
                        TextSize = 16,
                        Text = AfkShopUtils.name,
                        Font = Enum.Font.SourceSansBold,
                        Limits = Vector2.new(300, 60)
                    })
                })
            }),
            src.createElement("TextLabel", {
                Size = UDim2.fromScale(0.7, 1),
                Text = "<b>0</b>",
                TextColor3 = ColorUtil.WHITE,
                TextScaled = true,
                RichText = true,
                TextXAlignment = "Left",
                Font = "Roboto",
                BackgroundTransparency = 1,
                [src.Ref] = v5
            })
        })
    })
end

return {
    AfkShopAppCurrencyPill = src2.new(src)(v1)
}
