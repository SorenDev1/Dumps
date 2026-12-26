-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ColorUtil, TooltipContainer = out.AutoSizedText, out.ColorUtil, out.TooltipContainer
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local ArmorEnchantMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "enchant", "enchant-meta").ArmorEnchantMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 13
    -- upvalues: AutoSizedText (copy), ColorUtil (copy), TooltipContainer (copy), src (copy), TweenService (copy), ArmorEnchantMeta (copy), BedwarsImageId (copy), Theme (copy)
    local _ = p2.useState
    local v2 = ArmorEnchantMeta[p1.ArmorEnchant]
    local BLACK = ColorUtil.BLACK

    local function v3() -- line: 17
        -- upvalues: v2 (copy), src (copy)
        return src.createElement("ImageLabel", {
            ScaleType = "Fit",
            BackgroundTransparency = 1,
            ZIndex = 10,
            Size = UDim2.fromScale(0.8, 0.8),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Image = v2.image
        })
    end

    return src.createElement("ImageButton", {
        Size = UDim2.fromScale(1, 1),
        Image = BedwarsImageId.STATUS_EFFECT_FRAME_2,
        ImageColor3 = BLACK,
        ImageTransparency = 0.3,
        ScaleType = "Fit",
        BackgroundTransparency = 1,
        SizeConstraint = "RelativeYY",
        ZIndex = 10,
        [src.Event.MouseEnter] = function(p3) -- line: 37
            -- upvalues: TweenService (copy), Theme (copy)
            TweenService:Create(p3, TweenInfo.new(0.15), {
                ImageColor3 = Theme.textPrimary
            }):Play()
        end,
        [src.Event.MouseLeave] = function(p4) -- line: 42
            -- upvalues: ColorUtil (copy), TweenService (copy)
            TweenService:Create(p4, TweenInfo.new(0.15), {
                ImageColor3 = ColorUtil.BLACK
            }):Play()
        end
    }, {
        v2 and v3(),
        src.createElement(TooltipContainer, {}, {
            src.createElement(AutoSizedText, {
                TextSize = 26,
                Text = v2.name,
                Font = Enum.Font.SourceSansBold,
                Limits = Vector2.new(300, 60)
            }),
            src.createElement(AutoSizedText, {
                TextSize = 24,
                Text = v2.description,
                Font = Enum.Font.SourceSans,
                TextColor3 = Color3.fromRGB(191, 191, 191),
                TextXAlignment = Enum.TextXAlignment.Left,
                Limits = Vector2.new(300, 150)
            })
        })
    })
end

return {
    ArmorEnchantItemFrame = src2.new(src)(v1)
}
