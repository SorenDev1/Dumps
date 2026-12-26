-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")

local function v1(p1, p2) -- line: 8
    -- upvalues: ColorUtil (copy), default (copy), Maid (copy), src (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(0)

    useEffect(function() -- line: 12
        -- upvalues: p1 (copy), v3 (copy), default (copy), Maid (copy)
        local v4 = Maid.new()
        local v5 = p1.TextBox:getValue()

        if v5 then
            v3(#v5.Text)
            v4:GiveTask(v5:GetPropertyChangedSignal("Text"):Connect(function() -- line: 28
                -- upvalues: v5 (copy), p1 (copy), v3 (copy)
                if v5 and #v5.Text <= p1.MaxCharCount then
                    v3(#v5.Text)
                end
            end))

            return function() -- line: 31
                -- upvalues: v4 (copy)
                v4:DoCleaning()
            end
        end

        default.Warn("[TextBoxCharacterCounter] TextBox ref was not found")

        return nil
    end, {})

    local t1 = {}

    for v6, v7 in p1 do
        t1[v6] = v7
    end

    t1[src.Children] = nil
    t1.TextBox = nil
    t1.MaxCharCount = nil

    local t2 = {
        AutomaticSize = "Y",
        SizeConstraint = "RelativeXX",
        TextTransparency = 0.3,
        TextSize = 14,
        BackgroundTransparency = 1,
        Text = tostring(v2) .. "/" .. tostring(p1.MaxCharCount),
        Size = UDim2.new(1, 0, 0, 0),
        TextColor3 = ColorUtil.WHITE,
        TextXAlignment = Enum.TextXAlignment.Right,
        Font = Enum.Font.Roboto,
        LayoutOrder = p1.LayoutOrder
    }

    for v9, v10 in t1 do
        t2[v9] = v10
    end

    local t3 = {}
    local v11 = #t3
    local v12 = p1[src.Children]

    if v12 then
        for v13, v14 in v12 do
            if type(v13) == "number" then
                t3[v11 + v13] = v14
            else
                t3[v13] = v14
            end
        end
    end

    return src.createElement("TextLabel", t2, t3)
end

return {
    TextBoxCharacterCounter = src2.new(src)(v1)
}
