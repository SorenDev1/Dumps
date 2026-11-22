-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, StringUtil = out.ColorUtil, out.StringUtil
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default

local function v1(p1, p2) -- line: 10
    -- upvalues: ColorUtil (copy), StringUtil (copy), Linear (copy), src (copy), default (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(0)
    local v4 = src.createRef()

    useEffect(function() -- line: 15
        -- upvalues: p1 (copy), v2 (copy), v3 (copy), v4 (copy), StringUtil (copy), Linear (copy), default (copy)
        local v5 = v4:getValue()

        if not v5 then
            return nil
        end

        local AnimationSpeed = p1.AnimationSpeed

        if AnimationSpeed == nil then
            AnimationSpeed = 0.5
        end

        default(AnimationSpeed, Linear, function(p3) -- line: 24
            -- upvalues: v5 (copy), StringUtil (copy)
            v5.Text = StringUtil.formatNumberWithCommas((tonumber(StringUtil.roundNumber(p3, 0))))
        end, v2, p1.Value)
        v3(p1.Value)
    end, { p1.Value })

    local t1 = {
        Text = "0",
        TextScaled = true,
        TextXAlignment = "Left",
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.7, 1),
        TextColor3 = ColorUtil.WHITE,
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
    }
    local TextLabelProps = p1.TextLabelProps

    if TextLabelProps then
        for v6, v7 in TextLabelProps do
            t1[v6] = v7
        end
    end

    t1[src.Ref] = v4

    return src.createElement("TextLabel", t1)
end

return {
    NumberCounter = src2.new(src)(v1)
}
