-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")

local function v1(p1, p2) -- line: 6
    -- upvalues: ColorUtil (copy), src (copy)
    local _ = p2.useState
    local t1 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.3, 1)
    }
    local t2 = {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        }),
        src.createElement("UIStroke", {
            Thickness = 2,
            Color = ColorUtil.WHITE
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.1, 0)
        })
    }
    local v2 = #t2
    local v3 = p1.Image ~= nil and src.createElement("ImageLabel", {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Image = p1.Image,
        Size = UDim2.fromScale(0.8, 0.8)
    })

    if v3 then
        t2[v2 + 1] = v3
    end

    local v4 = #t2
    local v5 = p1.Amount ~= nil and src.createElement("TextLabel", {
        SizeConstraint = "RelativeYY",
        TextXAlignment = "Right",
        TextScaled = true,
        RichText = true,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 0.2),
        AnchorPoint = Vector2.new(1, 1),
        Position = UDim2.fromScale(0.9, 0.95),
        Text = "<b>" .. tostring(p1.Amount) .. "</b>",
        TextColor3 = ColorUtil.WHITE
    })

    if v5 then
        t2[v4 + 1] = v5
    end

    return src.createFragment({
        IngredientBox = src.createElement("Frame", t1, t2)
    })
end

return {
    IngredientBox = src2.new(src)(v1)
}
