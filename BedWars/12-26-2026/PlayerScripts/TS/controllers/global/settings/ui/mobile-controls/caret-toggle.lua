-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, IconButton = out.ColorUtil, out.IconButton
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId

local function v1(p1, p2) -- line: 9
    -- upvalues: ColorUtil (copy), IconButton (copy), src (copy), BedwarsImageId (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local InitialValue = p1.InitialValue

    if InitialValue == nil then
        InitialValue = false
    end

    local v2, v3 = useState(InitialValue)

    useEffect(function() -- line: 17
        -- upvalues: p1 (copy), v2 (copy), v3 (copy)
        if p1.InitialValue ~= nil and p1.InitialValue ~= v2 then
            v3(p1.InitialValue)
        end
    end, { p1.InitialValue })

    local t1 = {
        ScaleType = "Fit",
        SizeConstraint = "RelativeYY",
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.fromScale(1, 0.5),
        Size = UDim2.fromScale(1, 1),
        Rotation = v2 and 0 or 180,
        ImageColor3 = ColorUtil.WHITE,
        OnClick = function() -- OnClick | line: 30
            -- upvalues: p1 (copy), v2 (copy), v3 (copy)
            local v4 = not v2

            p1.OnClick(v4)
            v3(v4)
        end
    }
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v5, v6 in FrameProps do
            t1[v5] = v6
        end
    end

    t1.Image = BedwarsImageId.ARROW_DOWN_1

    return src.createElement(IconButton, t1, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        })
    })
end

return {
    CaretToggle = src2.new(src)(v1)
}
