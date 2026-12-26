-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local ArmorTrimPlayerViewport = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "armor-trim", "ui", "armor-trim-player-viewport").ArmorTrimPlayerViewport
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-rank")
local ArmorTrimEffectRank, ArmorTrimEffectRankMeta = v2.ArmorTrimEffectRank, v2.ArmorTrimEffectRankMeta
local ArmorTrimType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-type").ArmorTrimType
local ArmorTrimProgressUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "progress", "armor-trim-progress-util").ArmorTrimProgressUtil
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local KitDetailsButton = RuntimeLib.import(script, script.Parent.Parent, "kit-details-button").KitDetailsButton

local function v3(p1, p2) -- line: 17
    -- upvalues: Flamework (copy), ColorUtil (copy), v1 (copy), src (copy), ArmorTrimPlayerViewport (copy), BedwarsAppIds (copy), ArmorTrimEffectRank (copy), ArmorTrimEffectRankMeta (copy), ArmorTrimType (copy), ArmorTrimProgressUtil (copy), BedwarsKit (copy), KitDetailsButton (copy)
    local _ = p2.useState
    local v4 = p1.store.ArmorTrim.selectedArmorTrimConfigs[p1.SelectedKit]
    local v5 = p1.store.ArmorTrim.allKitProgress[p1.SelectedKit]

    if v5 ~= nil then
        for v6, v7 in v5 do
            local _ = v6 - 1

            if v7.trim == (if v4 == nil then v4 else v4.type) == true then
                break
            end
        end
    end

    local v8 = p1.store.ArmorTrim.selectedArmorTrimConfigs[p1.SelectedKit]

    if v5 ~= nil then
        local v9

        for v10, v11 in v5 do
            local _ = v10 - 1

            if v11.trim == (if v8 == nil then v8 else v8.type) == true then
                v9 = v11
                break
            end

            v9 = nil
        end

        v5 = v9
    end

    local v12 = if v5 == nil then v5 else v5.xpEarned

    if v12 == nil then
        v12 = 0
    end

    local v13 = ArmorTrimProgressUtil.getTier(v12)
    local v14 = v1.values(ArmorTrimEffectRank)

    local function v15(p3, p4) -- line: 77
        return p3 < p4
    end

    table.sort(v14, v15)

    local v17 = v14[math.min(#v14 - 1, v13) + 1]
    local v19 = ArmorTrimEffectRankMeta[if v17 == nil then ArmorTrimEffectRank.T1 else v17]
    local v20 = ArmorTrimProgressUtil.getXpAtTier(v13)
    local v22 = math.min(ArmorTrimProgressUtil.getXpAtTier(v13 + 1), ArmorTrimProgressUtil.getXpAtTier(ArmorTrimProgressUtil.getMaxTier())) - v20
    local t1 = {}

    for v23, v24 in p1 do
        t1[v23] = v24
    end

    t1.SelectedKit = nil
    t1.store = nil

    local t2 = {}

    for v25, v26 in t1 do
        t2[v25] = v26
    end

    t2.Title = "ARMOR TRIM"
    t2.Subtitle = "VIEW"

    t2.OnClick = function() -- line: 104
        -- upvalues: p1 (copy), Flamework (copy), BedwarsAppIds (copy)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.ARMOR_TRIM_APP, {
            SelectedKit = p1.SelectedKit
        })
    end

    local v27 = if v5 == nil then v5 else v5.xpEarned

    t2.Progress = if v27 ~= 0 and v27 == v27 and v27 then (v5.xpEarned - v20) / v22 else nil

    local t3 = {}
    local v28 = #t3
    local t4 = {
        ButtonMode = "NONE",
        BackgroundTransparency = 0,
        SelectedKit = BedwarsKit.NONE,
        Size = UDim2.fromScale(1, 0.7),
        Position = UDim2.fromScale(0, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = Color3.fromRGB(87, 87, 87)
    }
    local v29 = if v8 == nil then v8 else v8.type

    t4.ArmorTrimType = if v29 == nil then ArmorTrimType.TRIM_1 else v29
    t4.ArmorTrimEffectRank = v17
    t4.Rotate = false
    t4.ViewportProps = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1)
    }

    local t5 = {
        armorSet = "IRON"
    }

    t5.armorTrimColor = if if v8 == nil then v8 else v8.color then Color3.new(v8.color.r, v8.color.g, v8.color.b) else ColorUtil.WHITE
    t4.StartingSelection = t5
    t3[v28 + 1] = src.createElement(ArmorTrimPlayerViewport, t4, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(1, 0)
        }),
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        }),
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            TextScaled = true,
            TextStrokeTransparency = 0,
            TextTransparency = 0.25,
            ZIndex = 100,
            Size = UDim2.fromScale(1, 0.35),
            Position = UDim2.fromScale(0.5, 1),
            AnchorPoint = Vector2.new(0.5, 0.8),
            Text = v19.text,
            TextColor3 = ColorUtil.WHITE,
            TextStrokeColor3 = ColorUtil.BLACK,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.ExtraBold),
            TextXAlignment = Enum.TextXAlignment.Center,
            TextYAlignment = Enum.TextYAlignment.Center
        })
    })

    return src.createElement(KitDetailsButton, t2, t3)
end

return {
    KitDetailsArmorTrimButton = src2.new(src)(v3)
}
