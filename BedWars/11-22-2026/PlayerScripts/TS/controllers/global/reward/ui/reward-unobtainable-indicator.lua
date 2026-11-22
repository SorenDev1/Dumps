-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ColorUtil, TooltipContainer = out.AutoSizedText, out.ColorUtil, out.TooltipContainer
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")

return {
    RewardUnobtainableIndicator = function(p1) -- RewardUnobtainableIndicator | line: 8
        -- upvalues: AutoSizedText (copy), ColorUtil (copy), TooltipContainer (copy), src (copy)
        local v1 = p1.LargeBadge == true
        local _math = math
        local GroupTransparency = p1.GroupTransparency

        if GroupTransparency == nil then
            GroupTransparency = 0
        end

        local v2 = _math.clamp(GroupTransparency, 0, 1)
        local ZIndex = p1.ZIndex

        if ZIndex == nil then
            ZIndex = 1
        end

        local v3

        if type(ZIndex) == "number" then
            v3 = ZIndex + 2
        else
            local n1 = 2

            v3 = ZIndex:map(function(p2) -- line: 22
                -- upvalues: n1 (copy)
                return p2 + n1
            end)
        end

        local v4

        if type(ZIndex) == "number" then
            v4 = ZIndex + 3
        else
            local n2 = 3

            v4 = ZIndex:map(function(p3) -- line: 22
                -- upvalues: n2 (copy)
                return p3 + n2
            end)
        end

        local t1 = {
            BorderSizePixel = 0,
            Size = if v1 then UDim2.fromOffset(136, 26) else UDim2.new(1, -4, 0, 18),
            Position = UDim2.new(1, -2, 0, 2),
            AnchorPoint = Vector2.new(1, 0),
            BackgroundColor3 = Color3.fromRGB(110, 110, 110),
            BackgroundTransparency = v2 * 0.85 + 0.15,
            ZIndex = v3
        }
        local t2 = {}
        local v5 = #t2
        local v6 = not v1 and src.createElement("UISizeConstraint", {
            MaxSize = Vector2.new(112, 18)
        })

        if v6 then
            t2[v5 + 1] = v6
        end

        local v7 = #t2

        t2[v7 + 1] = src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 4)
        })
        t2[v7 + 2] = src.createElement("UIStroke", {
            Thickness = 1,
            Color = ColorUtil.WHITE,
            Transparency = v2
        })
        t2[v7 + 3] = src.createElement("TextLabel", {
            Text = "UNOBTAINABLE",
            TextScaled = true,
            BackgroundTransparency = 1,
            Size = UDim2.new(1, -6, 1, -2),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextColor3 = ColorUtil.WHITE,
            TextTransparency = v2,
            ZIndex = v4
        }, {
            src.createElement("UITextSizeConstraint", {
                MinTextSize = 7,
                MaxTextSize = 14
            })
        })

        local v8 = not p1.DisableTooltip and src.createElement(TooltipContainer, {}, {
            src.createElement(AutoSizedText, {
                TextSize = 14,
                Text = p1.Description,
                Font = Enum.Font.SourceSans,
                Limits = Vector2.new(300, 80)
            })
        })

        if v8 then
            t2[v7 + 4] = v8
        end

        return src.createFragment({
            UnobtainableBadge = src.createElement("Frame", t1, t2)
        })
    end
}
