-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId

local function v1(p1, p2) -- line: 8
    -- upvalues: ColorUtil (copy), src (copy), BedwarsImageId (copy)
    local _ = p2.useState
    local t1 = {
        Size = UDim2.new(1, 0, 0, p1.Disabled and 0 or 32),
        LayoutOrder = p1.LayoutOrder,
        [src.Event.Activated] = p1.OnClick,
        [src.Event.MouseEnter] = function(p3) -- line: 14
            p3.BackgroundTransparency = 0.7
        end,
        [src.Event.MouseLeave] = function(p4) -- line: 17
            p4.BackgroundTransparency = 1
        end,
        BorderSizePixel = 0,
        BackgroundColor3 = ColorUtil.WHITE,
        BackgroundTransparency = 1,
        Visible = not p1.Disabled
    }
    local t2 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 4)
        }),
        src.createElement("UIPadding", {
            PaddingLeft = UDim.new(0, 8),
            PaddingRight = UDim.new(0, 8)
        }),
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0, 8)
        })
    }
    local v2 = #t2
    local Image = p1.Image

    if Image == nil then
        Image = BedwarsImageId.STAR_ALT_SOLID
    end

    local t3 = {
        Image = Image,
        Size = UDim2.new(0, 16, 0, 16),
        BackgroundTransparency = 1,
        BorderSizePixel = 0
    }

    t2[v2 + 1] = src.createElement("ImageLabel", t3)
    t2[v2 + 2] = src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        TextSize = 16,
        Text = tostring(p1.Text),
        AutomaticSize = Enum.AutomaticSize.X,
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
        TextXAlignment = Enum.TextXAlignment.Left,
        TextColor3 = ColorUtil.WHITE
    })

    return src.createElement("ImageButton", t1, t2)
end

local v4 = src2.new(src)(v1)

return {
    TopBarDropdownItem = src3.connect(function(_, p6) -- line: 64
        local t5 = {}

        for v5, v6 in p6 do
            t5[v5] = v6
        end

        return t5
    end)(v4)
}
