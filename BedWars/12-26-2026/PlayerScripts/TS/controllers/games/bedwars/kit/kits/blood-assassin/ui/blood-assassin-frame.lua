-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

local function v1(p1, p2) -- line: 7
    -- upvalues: ColorUtil (copy), src (copy), images (copy)
    local _ = p2.useState
    local t1 = {
        AutoButtonColor = false,
        Active = true,
        Modal = true,
        Size = p1.Size,
        Position = p1.Position,
        AnchorPoint = p1.AnchorPoint
    }
    local t2 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 4)
        }),
        src.createElement("UIGradient", {
            Rotation = 25,
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(0.5, 0.25),
                NumberSequenceKeypoint.new(1, 0.7)
            }),
            Color = ColorSequence.new(ColorUtil.hexColor(1910065))
        }),
        src.createElement("Frame", {
            BackgroundTransparency = 0.7,
            Size = UDim2.new(1, 0, 0, p1.HeaderSizePixels),
            BackgroundColor3 = ColorUtil.BLACK
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 6)
            }),
            src.createElement("TextLabel", {
                TextScaled = true,
                BackgroundTransparency = 1,
                Text = p1.Title,
                Size = UDim2.fromScale(1, 0.65),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                TextXAlignment = Enum.TextXAlignment.Center,
                TextYAlignment = Enum.TextYAlignment.Center,
                TextColor3 = ColorUtil.hexColor(16729156),
                Font = Enum.Font.ArialBold
            })
        })
    }
    local v2 = #t2
    local t3 = {
        BackgroundTransparency = 1,
        ImageTransparency = 0.9,
        Image = images.kits.blood_assassin.blood_assassin_panel_background,
        Size = UDim2.new(1, 0, 1, -p1.HeaderSizePixels),
        Position = UDim2.fromOffset(0, p1.HeaderSizePixels)
    }
    local t4 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        })
    }
    local v3 = #t4
    local v4 = p1[src.Children]

    if v4 then
        for v5, v6 in v4 do
            if type(v5) == "number" then
                t4[v3 + v5] = v6
            else
                t4[v5] = v6
            end
        end
    end

    t2[v2 + 1] = src.createElement("ImageLabel", t3, t4)

    return src.createElement("ImageButton", t1, t2)
end

return {
    BloodAssassinFrame = src2.new(src)(v1)
}
