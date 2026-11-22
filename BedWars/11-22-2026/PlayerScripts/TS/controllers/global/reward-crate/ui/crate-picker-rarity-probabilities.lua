-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty, StringUtil = out.ColorUtil, out.Empty, out.StringUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "upgrade", "clan-upgrade-type")
local ClanUpgradeTier, ClanUpgradeType = v2.ClanUpgradeTier, v2.ClanUpgradeType
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local CrateItemRarity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-item", "crate-item-rarity").CrateItemRarity
local getCrateItemRarityMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-item", "crate-item-rarity-meta").getCrateItemRarityMeta
local CrateStarTierColors = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-item", "crate-item-tier-types").CrateStarTierColors
local v3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-meta")
local AltarUpgradeTier, CrateMeta = v3.AltarUpgradeTier, v3.CrateMeta
local v4 = Color3.fromHex("16ADED")

local function v5(p1, p2) -- line: 23
    -- upvalues: ColorUtil (copy), Empty (copy), StringUtil (copy), KnitClient (copy), v1 (copy), src (copy), ClientStore (copy), ClanUpgradeTier (copy), ClanUpgradeType (copy), BedwarsImageId (copy), CrateItemRarity (copy), getCrateItemRarityMeta (copy), CrateStarTierColors (copy), AltarUpgradeTier (copy), CrateMeta (copy), v4 (copy)
    local useState, useEffect = p2.useState, p2.useEffect

    if not p1.selectedCrate then
        return src.createFragment()
    end

    local v6, v7 = useState(AltarUpgradeTier.TIER_0)
    local v8 = v1.values(CrateItemRarity)

    useEffect(function() -- line: 31
        -- upvalues: v7 (copy), KnitClient (copy), ClientStore (copy), ClanUpgradeTier (copy), ClanUpgradeType (copy), AltarUpgradeTier (copy)
        if not KnitClient.Controllers.ClanHqLobby:isClanHq() then
            return nil
        end

        local myClan = ClientStore:getState().Clans.myClan

        if myClan ~= nil then
            myClan = myClan.upgrades[ClanUpgradeType.CRATE_ALTAR]
        end

        v7(if myClan == ClanUpgradeTier.CRATE_ALTAR_3 then AltarUpgradeTier.TIER_3
            elseif myClan == ClanUpgradeTier.CRATE_ALTAR_2 then AltarUpgradeTier.TIER_2
            elseif myClan == ClanUpgradeTier.CRATE_ALTAR_1 then AltarUpgradeTier.TIER_1
            else AltarUpgradeTier.TIER_0)
    end, {})
    table.sort(v8)

    local function v10(p3) -- line: 47
        -- upvalues: p1 (copy), v6 (copy), v8 (copy), ColorUtil (copy), Empty (copy), StringUtil (copy), src (copy), BedwarsImageId (copy), getCrateItemRarityMeta (copy), CrateStarTierColors (copy), AltarUpgradeTier (copy), CrateMeta (copy), v4 (copy)
        local v11 = CrateMeta[p1.selectedCrate].raritySettings[AltarUpgradeTier.TIER_0][p3]
        local v12 = CrateMeta[p1.selectedCrate].raritySettings[v6][p3]
        local t1 = {}
        local v13 = getCrateItemRarityMeta(p3)
        local v14 = CrateStarTierColors[v13.tier]
        local n1 = 0
        local v15 = false

        while true do
            if v15 then
                n1 += 1
            else
                v15 = true
            end

            if n1 < v13.stars then
                table.insert(t1, (src.createElement("ImageLabel", {
                    SizeConstraint = "RelativeYY",
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(1, 1),
                    Image = BedwarsImageId.STAR_SOLID,
                    ImageColor3 = v14
                }, {
                    src.createElement("UIAspectRatioConstraint", {
                        AspectRatio = 1
                    })
                })))
                continue
            end

            break
        end

        local t2 = {
            Size = UDim2.fromScale(1, 1 / #v8)
        }
        local t3 = {}
        local _ = #t3
        local t4 = {
            Size = UDim2.fromScale(0.8, 1)
        }
        local t5 = {
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                HorizontalAlignment = "Left",
                Padding = UDim.new(0, 2)
            })
        }
        local v17 = #t5

        for v18, v19 in t1 do
            t5[v17 + v18] = v19
        end

        t3.StarsList = src.createElement(Empty, t4, t5)
        t3.ProbabilityValue = src.createElement("TextLabel", {
            Font = "Roboto",
            TextXAlignment = "Right",
            TextScaled = true,
            RichText = true,
            BackgroundTransparency = 1,
            Position = UDim2.fromScale(1, 0.5),
            AnchorPoint = Vector2.new(1, 0.5),
            Size = UDim2.fromScale(0.2, 1),
            Text = "<b>" .. StringUtil.roundNumber(v11 * 100, 2) .. "%</b>" .. (if v6 == AltarUpgradeTier.TIER_0 then "" else " -> <font color=\"" .. ColorUtil.richTextColor(v4) .. "\"><b>" .. StringUtil.roundNumber(v12 * 100, 2) .. "%</b></font>"),
            TextColor3 = Color3.fromRGB(134, 255, 104)
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 14
            })
        })

        return src.createFragment({
            ProbabilityWrapper = src.createElement(Empty, t2, t3)
        })
    end

    local v20 = table.create(#v8)

    for v21, v22 in v8 do
        v20[v21] = v10(v22, v21 - 1, v8)
    end

    local t7 = {
        LayoutOrder = 3,
        Size = UDim2.fromScale(1, 0.2)
    }
    local t8 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 0.04)
        })
    }
    local v23 = #t8

    for v24, v25 in v20 do
        t8[v23 + v24] = v25
    end

    return src.createFragment({
        CrateProbabilities = src.createElement(Empty, t7, t8)
    })
end

return {
    CratePickerRarityProbabilities = src2.new(src)(v5)
}
