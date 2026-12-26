-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, ColorUtil, DeviceUtil, Empty = out.AutoCanvasScrollingFrame, out.ColorUtil, out.DeviceUtil, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local KitSkinCard = RuntimeLib.import(script, script.Parent, "kit-skin-card").KitSkinCard

local function v1(p1, p2) -- line: 13
    -- upvalues: AutoCanvasScrollingFrame (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), src (copy), BedwarsKitSkin (copy), BedwarsKitSkinMeta (copy), KitSkinCard (copy)
    local _ = p2.useState
    local Skins = p1.Skins

    local function v2(p3) -- line: 17
        -- upvalues: BedwarsKitSkinMeta (copy)
        local variantOfSkin = BedwarsKitSkinMeta[p3].variantOfSkin

        if variantOfSkin ~= nil then
            variantOfSkin = variantOfSkin.parentSkin
        end

        if variantOfSkin then
            return variantOfSkin == p3
        end

        return true
    end

    local t1 = {}
    local n1 = 0

    for v3, v4 in Skins do
        local _ = v3 - 1
        local variantOfSkin = BedwarsKitSkinMeta[v4].variantOfSkin

        if variantOfSkin ~= nil then
            variantOfSkin = variantOfSkin.parentSkin
        end

        if (not variantOfSkin or variantOfSkin == v4) == true then
            n1 += 1
            t1[n1] = v4
        end
    end

    local t2 = {
        LayoutOrder = 0,
        Size = p1.Size
    }
    local t3 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            VerticalAlignment = "Bottom",
            Padding = UDim.new(0.03, 0)
        }),
        src.createElement("TextLabel", {
            Text = "Skins:",
            TextScaled = true,
            TextXAlignment = "Left",
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 0.17),
            TextColor3 = ColorUtil.WHITE,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
        })
    }
    local v5 = #t3
    local t4 = {}
    local n2 = 0

    for v6, v7 in t1 do
        local _ = v6 - 1
        local v8 = if BedwarsKitSkinMeta[v7].hideInShop then nil else src.createElement(KitSkinCard, {
            Kit = p1.Kit,
            Skin = v7,
            SelectedSkin = p1.SelectedSkin,
            SetSelectedSkin = p1.SetSelectedSkin,
            store = p1.store
        })

        if v8 ~= nil then
            n2 += 1
            t4[n2] = v8
        end
    end

    local t5 = {
        AdditionalSpace = 10,
        ScrollingFrameProps = {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 0.7999999999999999),
            CanvasSize = UDim2.fromScale(0, 0.7999999999999999),
            ScrollingDirection = Enum.ScrollingDirection.X,
            AutomaticCanvasSize = Enum.AutomaticSize.X
        }
    }
    local t7 = {
        src.createElement("UIPadding", {
            PaddingLeft = UDim.new(0.01, 0),
            PaddingTop = UDim.new(DeviceUtil.isSmallScreen() and 0.02 or 0.01, 0)
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Left",
            VerticalAlignment = "Top",
            Padding = UDim.new(0.03, 0)
        }),
        src.createElement(KitSkinCard, {
            Kit = p1.Kit,
            Skin = BedwarsKitSkin.DEFAULT,
            SelectedSkin = p1.SelectedSkin,
            SetSelectedSkin = p1.SetSelectedSkin,
            store = p1.store
        })
    }
    local v9 = #t7

    for v10, v11 in t4 do
        t7[v9 + v10] = v11
    end

    t3[v5 + 1] = src.createElement(AutoCanvasScrollingFrame, t5, t7)

    return src.createElement(Empty, t2, t3)
end

return {
    KitSkinList = src2.new(src)(v1)
}
