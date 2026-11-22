-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Empty = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local GlitchedTextLabel = RuntimeLib.import(script, script.Parent, "glitched-textlabel").GlitchedTextLabel

local function v1(p1, p2) -- line: 7
    -- upvalues: Empty (copy), src (copy), GlitchedTextLabel (copy)
    local _, _ = p2.useState, p2.useEffect
    local t1 = {
        Color3.fromHex("#0ffbf9"),
        Color3.fromHex("#ff0d23")
    }
    local t2 = {
        Size = UDim2.fromScale(1, 1)
    }
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v2, v3 in FrameProps do
            t2[v2] = v3
        end
    end

    local t3 = {}
    local v4 = #t3
    local t4 = {}
    local t5 = {}
    local TextLabelProps = p1.TextLabelProps

    if type(TextLabelProps) == "table" then
        for v5, v6 in TextLabelProps do
            t5[v5] = v6
        end
    end

    t5.Text = "<b>" .. p1.Text .. "</b>"
    t5.RichText = true
    t5.ZIndex = 2
    t4.TextLabelProps = t5
    t4.AnimationConfig = {
        DisableRandomMovement = true,
        DisableRandomTransparency = true,
        DisableRandomSpaz = true
    }
    t3[v4 + 1] = src.createElement(GlitchedTextLabel, t4)

    local function v7(p3) -- line: 40
        -- upvalues: p1 (copy), src (copy), GlitchedTextLabel (copy)
        local t6 = {}
        local t7 = {}
        local TextLabelProps = p1.TextLabelProps

        if type(TextLabelProps) == "table" then
            for v8, v9 in TextLabelProps do
                t7[v8] = v9
            end
        end

        t7.Text = p1.Text
        t7.TextColor3 = p3
        t7.ZIndex = 1
        t6.TextLabelProps = t7

        return src.createElement(GlitchedTextLabel, t6)
    end

    local v10 = table.create(#t1)

    for v11, v12 in t1 do
        v10[v11] = v7(v12, v11 - 1, t1)
    end

    for v13, v14 in v10 do
        t3[v4 + 1 + v13] = v14
    end

    return src.createElement(Empty, t2, t3)
end

return {
    GlitchedText = src2.new(src)(v1)
}
