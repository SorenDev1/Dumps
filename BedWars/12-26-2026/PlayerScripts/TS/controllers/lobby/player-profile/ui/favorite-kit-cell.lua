-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out", "shared", "util", "color-util").ColorUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local LabelledText = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "labelled-text", "labelled-text").LabelledText
local BedwarsClass = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "class", "bedwars-class").BedwarsClass
local getBedwarsClassMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "class", "bedwars-class-meta").getBedwarsClassMeta
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 10
    -- upvalues: ColorUtil (copy), src (copy), LabelledText (copy), BedwarsClass (copy), getBedwarsClassMeta (copy), Theme (copy)
    local _ = p2.useState
    local t1 = {
        BackgroundTransparency = 1,
        ClipsDescendants = true,
        Size = UDim2.fromScale(1, 1)
    }
    local t2 = {
        src.createElement("ImageLabel", {
            Image = p1.KitMeta.renderImage,
            Size = UDim2.fromScale(1.5, 1.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.6),
            LayoutOrder = p1.LayoutOrder,
            ScaleType = Enum.ScaleType.Fit,
            BackgroundColor3 = Theme.backgroundSecondary
        })
    }
    local v2 = #t2
    local t3 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.fromScale(0, 1)
    }
    local t5 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            VerticalAlignment = Enum.VerticalAlignment.Bottom,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0.03, 0)
        }),
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            TextScaled = true,
            Size = UDim2.fromScale(1, 0.16),
            Text = tostring(p1.Plays) .. " Plays",
            TextColor3 = ColorUtil.WHITE,
            Font = Enum.Font.Roboto
        }, {
            src.createElement("UIStroke", {
                Thickness = 2,
                Color = ColorUtil.BLACK
            })
        })
    }
    local v4 = #t5
    local t6 = {
        BackgroundTransparency = 0.5,
        Size = UDim2.fromScale(1, 0.22),
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.fromScale(0, 1),
        BackgroundColor3 = ColorUtil.BLACK
    }
    local t7 = {}
    local v5 = #t7
    local t8 = {
        TextScale = 0.7,
        FrameProps = {
            Size = UDim2.fromScale(1, 0.9),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5)
        },
        Text = "<b>" .. p1.KitMeta.name .. "</b>",
        TextProps = {
            RichText = true,
            Font = Enum.Font.Roboto,
            TextColor3 = ColorUtil.WHITE
        }
    }
    local kitClass = p1.KitMeta.kitClass

    if kitClass == nil then
        kitClass = BedwarsClass.MISC
    end

    t8.Image = getBedwarsClassMeta(kitClass).imageId
    t8.ImageLeft = true
    t8.Padding = UDim.new(0.02, 0)
    t7[v5 + 1] = src.createElement(LabelledText, t8)
    t5[v4 + 1] = src.createElement("Frame", t6, t7)
    t2[v2 + 1] = src.createElement("Frame", t3, t5)

    return src.createElement("Frame", t1, t2)
end

return {
    FavoriteKitCell = src2.new(src)(v1)
}
