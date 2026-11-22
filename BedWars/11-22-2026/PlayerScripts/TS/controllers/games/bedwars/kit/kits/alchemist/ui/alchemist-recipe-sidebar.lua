-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local getAlchemistFlaskRecipes = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "alchemist", "alchemist-brew-util").getAlchemistFlaskRecipes
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local v1 = UDim2.fromScale(0.012, 0.625)
local v2 = Color3.fromRGB(22, 24, 28)
local v3 = Color3.fromRGB(36, 44, 60)
local v4 = Color3.fromRGB(52, 60, 80)
local v5 = Color3.fromRGB(48, 42, 58)
local v6 = Color3.fromRGB(34, 38, 46)
local v7 = Color3.fromRGB(150, 158, 175)
local v8 = getAlchemistFlaskRecipes()

local function currentMixRowWidth() -- line: 36
    return 106
end

local function recipeIngredientsBoxWidth() -- line: 39
    return 114
end

local function recipeRowWidth() -- line: 42
    return 114 + 5 + 17 + 5 + 32
end

local function panelContentWidth() -- line: 45
    return (math.max(106, 114 + 5 + 17 + 5 + 32))
end

local function mixSlot(p1, p2, p3) -- line: 48
    -- upvalues: src (copy), getItemMeta (copy), v4 (copy)
    local v9 = if p1 == nil then nil else getItemMeta(p1)
    local v10 = v9 ~= nil

    if v10 then
        local t1 = {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.82, 0.82),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5)
        }
        local image = v9.image

        t1.Image = if image == nil then "" else image
        t1.ScaleType = Enum.ScaleType.Fit
        v10 = src.createFragment({
            ["MixIcon_" .. tostring(p2)] = src.createElement("ImageLabel", t1)
        })
    end

    local t2 = {
        BorderSizePixel = 0,
        LayoutOrder = p3,
        Size = UDim2.fromOffset(32, 32),
        BackgroundColor3 = v4,
        BackgroundTransparency = p1 == nil and 0.22 or 0.1
    }
    local t3 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 5)
        })
    }
    local v11 = #t3

    if v10 then
        t3[v11 + 1] = v10
    end

    return src.createFragment({
        ["MixSlot_" .. tostring(p2)] = src.createElement("Frame", t2, t3)
    })
end

local function recipeIngredientsBox(p4, p5) -- line: 88
    -- upvalues: src (copy), getItemMeta (copy), v6 (copy)
    local t4 = {}

    local function v12(p6, p7) -- line: 92
        -- upvalues: p4 (copy), t4 (copy), src (copy), getItemMeta (copy)
        local v13 = getItemMeta(p6)
        local t5 = {
            BackgroundTransparency = 1,
            LayoutOrder = p7,
            Size = UDim2.fromOffset(32, 32)
        }
        local image = v13.image

        t5.Image = if image == nil then "" else image
        t5.ScaleType = Enum.ScaleType.Fit
        table.insert(t4, (src.createFragment({
            ["Rec_" .. tostring(p4) .. "_IngIcon_" .. tostring(p7)] = src.createElement("ImageLabel", t5)
        })))
    end

    for v15, v16 in p5 do
        v12(v16, v15 - 1, p5)
    end

    local t7 = {
        LayoutOrder = 0,
        BackgroundTransparency = 0.28,
        BorderSizePixel = 0,
        Size = UDim2.fromOffset(114, 32),
        BackgroundColor3 = v6
    }
    local t8 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 5)
        }),
        src.createElement("UIPadding", {
            PaddingLeft = UDim.new(0, 5),
            PaddingRight = UDim.new(0, 5),
            PaddingTop = UDim.new(0, 0),
            PaddingBottom = UDim.new(0, 0)
        })
    }
    local v17 = #t8

    for v18, v19 in t4 do
        t8[v17 + v18] = v19
    end

    t8[#t8 + 1] = src.createElement("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal,
        HorizontalAlignment = Enum.HorizontalAlignment.Left,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        Padding = UDim.new(0, 4),
        SortOrder = Enum.SortOrder.LayoutOrder
    })

    return src.createFragment({
        ["RecBox_" .. tostring(p4)] = src.createElement("Frame", t7, t8)
    })
end

local function ingredientOwnedCell(p8, p9, p10, p11) -- line: 147
    -- upvalues: ColorUtil (copy), src (copy), getItemMeta (copy)
    local v20 = getItemMeta(p8)
    local t9 = {
        BackgroundTransparency = 1,
        LayoutOrder = p11,
        Size = UDim2.fromOffset(49, 22)
    }
    local t10 = {}
    local _ = #t10
    local t11 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromOffset(18, 18),
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 0, 0.5, 0)
    }
    local image = v20.image

    t11.Image = if image == nil then "" else image
    t11.ScaleType = Enum.ScaleType.Fit
    t10[p10 .. "_Icon"] = src.createElement("ImageLabel", t11)
    t10[p10 .. "_Count"] = src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        TextSize = 12,
        Size = UDim2.new(0, 26, 1, 0),
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.fromScale(1, 0.5),
        Text = tostring(p9),
        Font = Enum.Font.GothamBold,
        TextColor3 = ColorUtil.WHITE,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center
    })

    return src.createFragment({
        [p10] = src.createElement("Frame", t9, t10)
    })
end

local function recipeArrow(p12) -- line: 185
    -- upvalues: src (copy), BedwarsImageId (copy), v7 (copy)
    return src.createFragment({
        ["RecArrow_" .. tostring(p12)] = src.createElement("Frame", {
            LayoutOrder = 1,
            BackgroundTransparency = 1,
            Size = UDim2.fromOffset(17, 32)
        }, {
            ["RecArrowImg_" .. tostring(p12)] = src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                Size = UDim2.fromOffset(17, 12),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Image = BedwarsImageId.LONG_ARROW_RIGHT,
                ImageColor3 = v7,
                ScaleType = Enum.ScaleType.Fit
            })
        })
    })
end

local function v21(p13, _) -- line: 204
    -- upvalues: src (copy), getItemMeta (copy), ItemType (copy), v1 (copy), v2 (copy), v3 (copy), v5 (copy), v8 (copy), mixSlot (copy), recipeIngredientsBox (copy), ingredientOwnedCell (copy), recipeArrow (copy)
    local stagedIngredients = p13.stagedIngredients
    local v22 = math.max(106, 114 + 5 + 17 + 5 + 32) + 14
    local v23 = #v8
    local v24 = if v23 > 0 then v23 * 32 + math.max(0, v23 - 1) * 4 else 0
    local v27 = (if v23 > 0 then v24 + 7 else 0) + 56 + 7 + 22
    local t12 = {}

    local function v28(p15, p16) -- line: 213
        -- upvalues: t12 (copy), src (copy), getItemMeta (copy), v5 (copy), recipeIngredientsBox (copy), recipeArrow (copy)
        if p15.result == nil then
            return nil
        end

        local v29 = getItemMeta(p15.result)
        local t13 = {
            BackgroundTransparency = 1,
            LayoutOrder = p16,
            Size = UDim2.new(1, 0, 0, 32)
        }
        local t14 = {}
        local _ = #t14
        local t15 = {
            BackgroundTransparency = 1,
            Size = UDim2.fromOffset(114 + 5 + 17 + 5 + 32, 32),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5)
        }
        local t16 = {
            recipeIngredientsBox(p16, p15.ingredients),
            recipeArrow(p16)
        }
        local v30 = #t16
        local t17 = {
            LayoutOrder = 2,
            BackgroundTransparency = 0.08,
            BorderSizePixel = 0,
            Size = UDim2.fromOffset(32, 32),
            BackgroundColor3 = v5
        }
        local t18 = {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 5)
            })
        }
        local _ = #t18
        local t19 = {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.82, 0.82),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5)
        }
        local image = v29.image

        t19.Image = if image == nil then "" else image
        t19.ScaleType = Enum.ScaleType.Fit
        t18["RecipeRow_" .. tostring(p16) .. "_ResultIcon"] = src.createElement("ImageLabel", t19)
        t16["RecipeRow_" .. tostring(p16) .. "_Result"] = src.createElement("Frame", t17, t18)
        t16[v30 + 1] = src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0, 5),
            SortOrder = Enum.SortOrder.LayoutOrder
        })
        t14["RecipeRowInner_" .. tostring(p16)] = src.createElement("Frame", t15, t16)
        table.insert(t12, (src.createFragment({
            ["RecipeRow_" .. tostring(p16)] = src.createElement("Frame", t13, t14)
        })))
    end

    for v32, v33 in v8 do
        v28(v33, v32 - 1, v8)
    end

    local t20 = {
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    }
    local t21 = {}
    local _ = #t21
    local v34 = v23 > 0

    if v34 then
        local t22 = {
            LayoutOrder = 1,
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, v24)
        }
        local t23 = {}
        local v35 = #t23

        for v36, v37 in t12 do
            t23[v35 + v36] = v37
        end

        t23[#t23 + 1] = src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 4)
        })
        v34 = src.createFragment({
            RecipeList = src.createElement("Frame", t22, t23)
        })
    end

    local t24 = {
        BackgroundTransparency = 0.08,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0, 0.5),
        Position = v1,
        Size = UDim2.fromOffset(v22, v27),
        BackgroundColor3 = v2
    }
    local t25 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 7)
        }),
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 7),
            PaddingBottom = UDim.new(0, 7),
            PaddingLeft = UDim.new(0, 7),
            PaddingRight = UDim.new(0, 7)
        }),
        CurrentMixPanel = src.createElement("Frame", {
            LayoutOrder = 0,
            BackgroundTransparency = 0.04,
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 0, 42),
            BackgroundColor3 = v3
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 7)
            }),
            src.createElement("UIPadding", {
                PaddingTop = UDim.new(0, 5),
                PaddingBottom = UDim.new(0, 5),
                PaddingLeft = UDim.new(0, 5),
                PaddingRight = UDim.new(0, 5)
            }),
            CurrentMixRowHolder = src.createElement("Frame", {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1)
            }, {
                CurrentMixRow = src.createElement("Frame", {
                    BackgroundTransparency = 1,
                    Size = UDim2.fromOffset(106, 32),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5)
                }, {
                    mixSlot(stagedIngredients[1], 0, 0),
                    mixSlot(stagedIngredients[2], 1, 1),
                    mixSlot(stagedIngredients[3], 2, 2),
                    src.createElement("UIListLayout", {
                        FillDirection = Enum.FillDirection.Horizontal,
                        HorizontalAlignment = Enum.HorizontalAlignment.Left,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        Padding = UDim.new(0, 5),
                        SortOrder = Enum.SortOrder.LayoutOrder
                    })
                }),
                src.createElement("UIListLayout", {
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder
                })
            })
        })
    }
    local v38 = #t25

    if v34 then
        t25[v38 + 1] = v34
    end

    local v39 = #t25

    t25.OwnedIngredients = src.createElement("Frame", {
        BackgroundTransparency = 1,
        LayoutOrder = v23 > 0 and 2 or 1,
        Size = UDim2.new(1, 0, 0, 22)
    }, {
        ingredientOwnedCell(ItemType.WILD_FLOWER, p13.wildFlowerCount, "OwnFlower", 0),
        ingredientOwnedCell(ItemType.MUSHROOMS, p13.mushroomsCount, "OwnMush", 1),
        ingredientOwnedCell(ItemType.THORNS, p13.thornsCount, "OwnThorn", 2),
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0, 12),
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    })
    t25[v39 + 1] = src.createElement("UIListLayout", {
        FillDirection = Enum.FillDirection.Vertical,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        VerticalAlignment = Enum.VerticalAlignment.Top,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, 7)
    })
    t21.AlchemistRecipeRoot = src.createElement("Frame", t24, t25)

    return src.createElement("ScreenGui", t20, t21)
end

return {
    AlchemistRecipeSidebar = src2.new(src)(v21)
}
