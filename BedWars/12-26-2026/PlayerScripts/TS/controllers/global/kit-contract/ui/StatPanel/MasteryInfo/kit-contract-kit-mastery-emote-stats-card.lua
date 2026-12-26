-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty = out.ColorUtil, out.Empty
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").BedwarsKitMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local KitContractUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "kit-contract", "kit-contract-utils").KitContractUtils
local RankMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-meta").RankMeta
local RankTier = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-tier").RankTier
local KitContractKitStatsCardRow = RuntimeLib.import(script, script.Parent.Parent, "KitStats", "kit-contract-kit-stats-card-row").KitContractKitStatsCardRow

local function v2(p1, p2) -- line: 15
    -- upvalues: ColorUtil (copy), Empty (copy), v1 (copy), src (copy), BedwarsKitMeta (copy), BedwarsImageId (copy), KitContractUtils (copy), RankMeta (copy), RankTier (copy), KitContractKitStatsCardRow (copy)
    local _ = p2.useState
    local v3 = KitContractUtils.getKitMasteryTierData(p1.SelectedKit, p1.UserKitStatProfile)
    local t1 = {}

    for v4, v5 in p1 do
        t1[v4] = v5
    end

    t1.SelectedKit = nil
    t1.UserKitStatProfile = nil

    local t2 = {}

    for v6, v7 in t1 do
        t2[v6] = v7
    end

    local t3 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0.05, 0)
        }),
        src.createElement("UIPadding", {
            PaddingRight = UDim.new(0.1, 0),
            PaddingLeft = UDim.new(0.1, 0),
            PaddingTop = UDim.new(0.05, 0),
            PaddingBottom = UDim.new(0.1, 0)
        })
    }
    local v8 = #t3
    local t4 = {
        LayoutOrder = 0,
        Size = UDim2.fromScale(1, 0.24)
    }
    local t5 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0.1, 0)
        }),
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            TextScaled = true,
            LayoutOrder = 0,
            Size = UDim2.fromScale(1, 0.445),
            Text = BedwarsKitMeta[p1.SelectedKit].name .. " Mastery",
            TextColor3 = ColorUtil.WHITE,
            Font = Enum.Font.SourceSansBold,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center
        })
    }
    local v9 = #t5
    local t6 = {
        Size = UDim2.new(1, -8, 0.545, 0),
        BackgroundColor3 = p1.BackgroundColor3 or ColorUtil.WHITE
    }
    local BackgroundTransparency = p1.BackgroundTransparency

    t6.BackgroundTransparency = if BackgroundTransparency == nil then 0.65 else BackgroundTransparency
    t6.LayoutOrder = 1

    local t7 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 4)
        }),
        src.createElement("UIPadding", {
            PaddingRight = UDim.new(0.025, 0),
            PaddingLeft = UDim.new(0.025, 0),
            PaddingTop = UDim.new(0.1, 0),
            PaddingBottom = UDim.new(0.1, 0)
        }),
        src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.075, 1),
            Position = UDim2.fromScale(0, 0.5),
            AnchorPoint = Vector2.new(0, 0.5),
            Image = BedwarsImageId.STAR_SOLID
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            })
        }),
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            TextScaled = true,
            Text = "  Unlocked Mastery Rank",
            LayoutOrder = 0,
            Size = UDim2.fromScale(0.6625, 1),
            Position = UDim2.fromScale(0.075, 0.5),
            AnchorPoint = Vector2.new(0, 0.5),
            TextColor3 = ColorUtil.darken(ColorUtil.WHITE, 0.8),
            Font = Enum.Font.SourceSans,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center
        })
    }
    local v10 = #t7
    local t8 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.2625, 1),
        Position = UDim2.fromScale(1, 0.5),
        AnchorPoint = Vector2.new(1, 0.5)
    }
    local v11

    for v12, v13 in (v1.values(RankMeta)) do
        local _ = v12 - 1
        local tier = v13.tier
        local v14 = if v3 == nil then v3 else v3.currentTierRank

        if v14 == nil then
            v14 = RankTier.BRONZE
        end

        if tier == v14 == true then
            v11 = v13
            break
        end

        v11 = nil
    end

    t8.Image = if v11 ~= nil then v11.image else v11
    t7[v10 + 1] = src.createElement("ImageLabel", t8, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        })
    })
    t5[v9 + 1] = src.createElement("Frame", t6, t7)

    local v15 = (if v3 == nil then v3 else v3.nextTierNumber) ~= nil

    v15 = v15 and src.createElement(KitContractKitStatsCardRow, {
        StatTitle = "Next Tier Unlock",
        LayoutOrder = 1,
        StatValue = tostring(v3.nextTierNumber),
        Size = UDim2.new(1, -8, 0.545, 0)
    })

    if v15 then
        t5[v9 + 2] = v15
    end

    t3[v8 + 1] = src.createElement(Empty, t4, t5)

    return src.createFragment({
        KitContractStatsCard = src.createElement(Empty, t2, t3)
    })
end

return {
    KitContractKitMasteryEmoteStatsCard = src2.new(src)(v2)
}
