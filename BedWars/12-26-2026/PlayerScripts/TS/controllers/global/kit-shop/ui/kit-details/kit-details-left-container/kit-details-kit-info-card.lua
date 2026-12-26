-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty = out.ColorUtil, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BundleMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "bundle", "bundle-meta").BundleMeta
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local getBedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").getBedwarsKitMeta
local getBedwarsClassMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "class", "bedwars-class-meta").getBedwarsClassMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId

local function v1(p1, p2) -- line: 14
    -- upvalues: ColorUtil (copy), Empty (copy), src (copy), BundleMeta (copy), BedwarsKitSkin (copy), BedwarsKitSkinMeta (copy), getBedwarsKitMeta (copy), getBedwarsClassMeta (copy), BedwarsImageId (copy)
    local _ = p2.useState
    local v2 = if p1.SelectedKit then getBedwarsKitMeta(p1.SelectedKit) else nil
    local v3 = if p1.SelectedKitSkin then BedwarsKitSkinMeta[p1.SelectedKitSkin] else nil
    local v4 = if p1.SelectedKitBundle then BundleMeta[p1.SelectedKitBundle] else nil
    local difficulty, name, STAR_SOLID, v5, difficulty2, v6

    if v2 then
        local kitClass = v2.kitClass

        if kitClass == 0 then
            STAR_SOLID = ""
            v5 = ""
        elseif kitClass == kitClass and kitClass then
            STAR_SOLID = getBedwarsClassMeta(v2.kitClass).imageId
            v5 = getBedwarsClassMeta(v2.kitClass).display
        else
            STAR_SOLID = ""
            v5 = ""
        end

        if not p1.SelectedKitSkin or p1.SelectedKitSkin == BedwarsKitSkin.DEFAULT then
            name = if v2 ~= nil then v2.name else v2
        else
            if v3 ~= nil then
                v3 = v3.name
            end

            name = tostring(v3) .. " <font color=\"" .. ColorUtil.richTextColor(ColorUtil.darken(ColorUtil.WHITE, 0.5)) .. "\">(Skin)</font>"
        end

        local difficulty3 = v2.difficulty

        difficulty = difficulty3
        difficulty2 = difficulty3
        v6 = v2.description
    elseif v4 then
        STAR_SOLID = BedwarsImageId.STAR_SOLID
        v5 = "Bundle"

        if v4.kitShopBundle then
            name = v4.kitShopBundle.name
            difficulty2 = nil
            v6 = v4.kitShopBundle.description
        else
            name = ""
            v6 = ""
        end
    else
        STAR_SOLID = BedwarsImageId.SCROLL_SOLID
        v5 = "Miscellaneous"
        name = ""
        v6 = ""
    end

    local t1 = {}

    for v7, v8 in p1 do
        t1[v7] = v8
    end

    t1.SelectedKit = nil
    t1.SelectedKitSkin = nil
    t1.SelectedKitBundle = nil

    local t2 = {}

    for v9, v10 in t1 do
        t2[v9] = v10
    end

    local t3 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 3)
        })
    }
    local v11 = #t3
    local t4 = {
        Size = UDim2.fromScale(1, 0.125)
    }
    local t5 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 5)
        })
    }
    local v12 = #t5
    local v13 = STAR_SOLID ~= "" and src.createElement("ImageLabel", {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.15, 1),
        Image = STAR_SOLID
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        })
    })

    if v13 then
        t5[v12 + 1] = v13
    end

    t5[#t5 + 1] = src.createElement(Empty, {
        Size = UDim2.fromScale(0.75, 0.8),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }, {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0.05, 0),
            PaddingBottom = UDim.new(0.05, 0),
            PaddingLeft = UDim.new(0.025, 0)
        }),
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            TextScaled = true,
            TextTransparency = 0.5,
            Size = UDim2.fromScale(1, 1),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Text = string.upper(v5),
            TextColor3 = ColorUtil.WHITE,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center
        })
    })
    t3[v11 + 1] = src.createElement(Empty, t4, t5)
    t3[v11 + 2] = src.createElement(Empty, {
        Size = UDim2.fromScale(1, 0.15)
    }, {
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            TextScaled = true,
            RichText = true,
            Size = UDim2.fromScale(1, 1),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Text = name,
            TextColor3 = ColorUtil.WHITE,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center
        })
    })

    local v14 = difficulty2 ~= nil and difficulty2 > 0

    if v14 then
        local t6 = {
            Size = UDim2.fromScale(1, 0.15)
        }
        local t7 = {
            src.createElement("UIPadding", {
                PaddingTop = UDim.new(0.15, 0),
                PaddingBottom = UDim.new(0.15, 0)
            }),
            src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                TextScaled = true,
                Text = "DIFFICULTY",
                TextTransparency = 0.25,
                Size = UDim2.fromScale(1, 0.5),
                Position = UDim2.fromScale(0.5, 0),
                AnchorPoint = Vector2.new(0.5, 0),
                TextColor3 = ColorUtil.WHITE,
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Center
            })
        }
        local v15 = #t7
        local v16 = table.create(3, "")

        local function v17(_, p4) -- line: 175
            -- upvalues: difficulty (ref), ColorUtil (copy), src (copy)
            local v18 = p4 < difficulty

            return src.createElement("Frame", {
                Size = UDim2.fromScale(0.075, 1),
                BackgroundColor3 = if v18 then Color3.fromRGB(255, 235, 133) else ColorUtil.WHITE,
                BackgroundTransparency = v18 and 0 or 0.5
            }, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(1, 0)
                })
            })
        end

        local v20 = table.create(#v16)

        for v21, v22 in v16 do
            v20[v21] = v17(v22, v21 - 1, v16)
        end

        local t9 = {
            Size = UDim2.fromScale(1, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0)
        }
        local t10 = {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 5)
            }),
            src.createElement("UIPadding", {
                PaddingTop = UDim.new(0.15, 0),
                PaddingBottom = UDim.new(0.15, 0)
            })
        }
        local v23 = #t10

        for v24, v25 in v20 do
            t10[v23 + v24] = v25
        end

        t7[v15 + 1] = src.createElement(Empty, t9, t10)
        v14 = src.createElement(Empty, t6, t7)
    end

    if v14 then
        t3[v11 + 3] = v14
    end

    t3[#t3 + 1] = src.createElement(Empty, {
        Size = UDim2.fromScale(1, 0.575)
    }, {
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            TextScaled = true,
            RichText = true,
            TextTransparency = 0.25,
            Size = UDim2.fromScale(1, 1),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Text = v6,
            TextColor3 = ColorUtil.WHITE,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Regular),
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Top
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 28,
                MinTextSize = 8
            })
        })
    })

    return src.createElement(Empty, t2, t3)
end

return {
    KitDetailsKitInfoCard = src2.new(src)(v1)
}
