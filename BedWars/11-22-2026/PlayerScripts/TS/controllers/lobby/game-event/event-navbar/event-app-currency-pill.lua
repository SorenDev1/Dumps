-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ColorUtil, Padding, StringUtil = out.AutoSizedText, out.ColorUtil, out.Padding, out.StringUtil
local TooltipContainer = out.TooltipContainer
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local EventCurrencyMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-currency", "event-currency-metadata").EventCurrencyMeta

local function v1(p1, p2) -- line: 15
    -- upvalues: AutoSizedText (copy), ColorUtil (copy), Padding (copy), StringUtil (copy), TooltipContainer (copy), Linear (copy), src (copy), default (copy), ClientStore (copy), EventCurrencyMeta (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2 = EventCurrencyMeta[p1.Currency]
    local v3, v4 = useState(0)
    local v5 = src.createRef()

    useEffect(function() -- line: 21
        -- upvalues: p1 (copy), v5 (copy), ClientStore (copy)
        local v6 = v5:getValue()

        if not v6 then
            return nil
        end

        task.spawn(function() -- line: 26
            -- upvalues: v6 (copy), p1 (copy), ClientStore (copy)
            task.wait()

            local t1 = {
                type = "SetEventPartial"
            }
            local t2 = {}
            local currencyGuiLocations = ClientStore:getState().Event.currencyGuiLocations

            currencyGuiLocations[p1.Currency] = v6.AbsolutePosition
            t2.currencyGuiLocations = currencyGuiLocations
            t1.data = t2
            ClientStore:dispatch(t1)
        end)
    end, {})

    local v7 = src.createRef()

    useEffect(function() -- line: 45
        -- upvalues: p1 (copy), v3 (copy), v4 (copy), v7 (copy), StringUtil (copy), Linear (copy), default (copy)
        local v8 = v7:getValue()

        if not v8 then
            return nil
        end

        default(0.5, Linear, function(p3) -- line: 50
            -- upvalues: v8 (copy), StringUtil (copy)
            v8.Text = "<b>" .. StringUtil.formatNumberWithCommas((tonumber(StringUtil.roundNumber(p3, 0)))) .. "</b>"
        end, v3, p1.CurrAmount)
        v4(p1.CurrAmount)
    end, { p1.CurrAmount })

    return src.createFragment({
        CurrencyAmountPill = src.createElement("Frame", {
            Size = UDim2.fromScale(0.5, 1),
            BackgroundColor3 = Color3.fromHex("#39385A"),
            BackgroundTransparency = 0.3,
            BorderSizePixel = 0,
            [src.Ref] = v5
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
                Image = v2.icon
            }, {
                src.createElement(TooltipContainer, {}, {
                    src.createElement(AutoSizedText, {
                        TextSize = 16,
                        Text = v2.name,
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
                [src.Ref] = v7
            })
        })
    })
end

return {
    EventAppCurrencyPill = src2.new(src)(v1)
}
