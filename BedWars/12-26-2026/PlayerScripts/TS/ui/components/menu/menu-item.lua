-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ButtonComponent = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ButtonComponent
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 7
    -- upvalues: ButtonComponent (copy), src (copy), Theme (copy)
    local v2, v3 = p2.useState(false)
    local v4 = if p1.item.dangerous then Theme.mcRed else Theme.textPrimary
    local v5 = if p1.item.dangerous then Theme.mcRed else Color3.fromRGB(255, 255, 255)
    local v6 = Color3.fromRGB(255, 255, 255)

    return src.createElement(ButtonComponent, {
        TextWrap = true,
        BackgroundTransparency = 1,
        ZIndex = 100,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, 30),
        Text = p1.item.text,
        OnClick = function() -- OnClick | line: 16
            -- upvalues: p1 (copy), v3 (copy)
            p1.item.callback(v3)
            p1.closeMenu()
        end,
        TextColor3 = v5,
        Loading = v2,
        CornerRadius = UDim.new(0, 3),
        OnEnter = function(p3) -- OnEnter | line: 27
            -- upvalues: v6 (copy), v4 (copy)
            p3.BackgroundColor3 = v4
            p3.BackgroundTransparency = 0
            p3.TextColor3 = v6
        end,
        OnLeave = function(p4) -- OnLeave | line: 32
            -- upvalues: v5 (copy)
            p4.BackgroundColor3 = v5
            p4.BackgroundTransparency = 1
            p4.TextColor3 = v5
        end
    })
end

return {
    MenuItem = src2.new(src)(v1)
}
