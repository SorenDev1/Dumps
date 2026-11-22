-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DarkBackground, DeviceUtil, SlideIn = out.ColorUtil, out.DarkBackground, out.DeviceUtil, out.SlideIn
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local CardUpgrades = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "card", "card-util").CardUpgrades
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local useCardUiTheme = RuntimeLib.import(script, script.Parent, "use-card-ui-theme").useCardUiTheme
local card_info_box, card_image_box = images.kits.card.card_info_box, images.kits.card.card_image_box

local function v1(p1, p2) -- line: 16
    -- upvalues: ColorUtil (copy), DarkBackground (copy), DeviceUtil (copy), SlideIn (copy), src (copy), CardUpgrades (copy), useCardUiTheme (copy), card_info_box (copy), card_image_box (copy)
    local v2 = useCardUiTheme(p2, p1.kitSkin)
    local v3 = if v2 == nil then v2 else v2.baseColor

    if v3 == nil then
        v3 = Color3.fromHex("F7F9F1")
    end

    local v4 = if v2 == nil then v2 else v2.primaryColor

    if v4 == nil then
        v4 = Color3.fromHex("A26318")
    end

    local v5 = if v2 == nil then v2 else v2.secondaryColor

    if v5 == nil then
        v5 = Color3.fromHex("45361A")
    end

    local t1 = {
        src.createElement(DarkBackground, {
            AppId = p1.AppId
        })
    }
    local v6 = #t1
    local t2 = {}
    local v7 = #t2
    local t3 = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.45)
    }

    if DeviceUtil.isSmallScreen() then
    end

    t3.Size = UDim2.fromScale(0.7, 0.7)

    local t4 = {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1.9878640776699028
        })
    }
    local _ = #t4
    local t5 = {
        Text = "<b>Current Upgrades</b>",
        RichText = true,
        Size = UDim2.fromScale(0.9, 0.08),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0),
        Font = Enum.Font.Roboto
    }
    local v8 = if v2 == nil then v2 else v2.baseColor

    t5.TextColor3 = if v8 == nil then ColorUtil.WHITE else v8
    t5.TextScaled = true
    t5.TextXAlignment = Enum.TextXAlignment.Center
    t5.TextYAlignment = Enum.TextYAlignment.Center
    t5.BackgroundTransparency = 1
    t4.CardUpgradeText = src.createElement("TextLabel", t5)

    local t6 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ClipsDescendants = false,
        Size = UDim2.fromScale(0.8, 0.7),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }
    local t7 = {}
    local v9 = #t7
    local t8 = {}
    local n1 = 0
    local v10 = false

    while true do
        if v10 then
            n1 += 1
        else
            v10 = true
        end

        if not (n1 < #p1.cardUpgrades) then
            break
        end

        local v11 = CardUpgrades[p1.cardUpgrades[n1 + 1]]
        local t9 = {
            BorderSizePixel = 0,
            Transparency = 0,
            Size = UDim2.fromScale(0.3, 1),
            BackgroundColor3 = v4
        }
        local t10 = {}
        local v12 = #t10
        local t11 = {
            BorderSizePixel = 0,
            Transparency = 0,
            Size = UDim2.fromScale(0.9, 0.9),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            BackgroundColor3 = v3
        }
        local t12 = {}
        local _ = #t12
        local t13 = {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.3),
            Image = card_image_box
        }
        local v13 = if v2 == nil then v2 else v2.artTint

        t13.ImageColor3 = if v13 == nil then ColorUtil.WHITE else v13
        t13.ScaleType = Enum.ScaleType.Fit
        t12["CardImageContainer" .. tostring(n1)] = src.createElement("ImageLabel", t13, {
            ["CardImage" .. tostring(n1)] = src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(0.8, 0.8),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Image = v11.image,
                ImageColor3 = v11.color or v4,
                ScaleType = Enum.ScaleType.Fit
            })
        })

        local t14 = {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.95, 0.4),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.78),
            Image = card_info_box
        }
        local v14 = if v2 == nil then v2 else v2.artTint

        t14.ImageColor3 = if v14 == nil then ColorUtil.WHITE else v14

        local t15 = {}
        local _ = #t15
        local t16 = {
            Size = UDim2.fromScale(0.9, 0.25),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.2),
            BackgroundColor3 = v4
        }
        local t17 = {}
        local v15 = #t17
        local t18 = {
            RichText = true,
            Size = UDim2.fromScale(0.9, 0.8),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Text = "<b>" .. v11.title .. "</b>",
            Font = Enum.Font.Roboto
        }
        local v16 = if v2 == nil then v2 else v2.baseColor

        t18.TextColor3 = if v16 == nil then ColorUtil.WHITE else v16
        t18.TextScaled = true
        t18.TextXAlignment = Enum.TextXAlignment.Center
        t18.TextYAlignment = Enum.TextYAlignment.Center
        t18.BackgroundTransparency = 1
        t17[v15 + 1] = src.createElement("TextLabel", t18)
        t17[v15 + 2] = src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 10)
        })
        t15["CardTitle" .. tostring(n1)] = src.createElement("Frame", t16, t17)
        t15["CardDescription" .. tostring(n1)] = src.createElement("TextLabel", {
            RichText = true,
            TextScaled = true,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.9, 0.55),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.65),
            Text = "<b>" .. v11.description .. "</b>",
            Font = Enum.Font.Roboto,
            TextColor3 = v5,
            TextXAlignment = Enum.TextXAlignment.Center,
            TextYAlignment = Enum.TextYAlignment.Center
        })
        t12["CardInfo" .. tostring(n1)] = src.createElement("ImageLabel", t14, t15)
        t10["CardBase" .. tostring(n1)] = src.createElement("Frame", t11, t12)
        t10[v12 + 1] = src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 10)
        })
        table.insert(t8, (src.createFragment({
            ["Card" .. tostring(n1)] = src.createElement("ImageLabel", t9, t10)
        })))
    end

    for v18, v19 in t8 do
        t7[v9 + v18] = v19
    end

    t7[#t7 + 1] = src.createElement("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        Padding = UDim.new(0.05)
    })
    t4.CardContainer = src.createElement("Frame", t6, t7)
    t2[v7 + 1] = src.createElement("Frame", t3, t4)
    t1[v6 + 1] = src.createElement(SlideIn, {}, t2)

    return src.createFragment({
        CardUpgrades = src.createElement("ScreenGui", {}, t1)
    })
end

local v20 = src2.new(src)(v1)

return {
    CardUpgradesApp = src3.connect(function(p3, p4) -- line: 252
        local t19 = {}

        for v21, v22 in p4 do
            t19[v21] = v22
        end

        t19.cardUpgrades = p3.Kit.cardUpgrades

        return t19
    end)(v20)
}
