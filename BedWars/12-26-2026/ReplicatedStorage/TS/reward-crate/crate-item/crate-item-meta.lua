-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local ArmorTrimEffectMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-effect-meta").ArmorTrimEffectMeta
local ArmorTrimEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-effect-type").ArmorTrimEffectType
local ArmorTrimMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-meta").ArmorTrimMeta
local ArmorTrimType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-type").ArmorTrimType
local ArmorTrimUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-util").ArmorTrimUtil
local getConsumableMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "consumable", "consumable-type-meta").getConsumableMeta
local Consumable = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "consumable", "consumable-types").Consumable
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "item-skin", "item-skin-meta")
local getItemSkinDisplayName, getItemSkinMeta = v2.getItemSkinDisplayName, v2.getItemSkinMeta
local ItemSkinType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "item-skin", "item-skin-types").ItemSkinType
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local getBedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").getBedwarsKitMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local EmoteMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-meta").EmoteMeta
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local LobbyGadgetMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "lobby-gadget", "lobby-gadget-meta").LobbyGadgetMeta
local LobbyGadgetType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "lobby-gadget", "lobby-gadget-type").LobbyGadgetType
local TitleMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "title", "title-meta").TitleMeta
local TitleType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "title", "title-type").TitleType
local CrateItemRarity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-item", "crate-item-rarity").CrateItemRarity
local CrateItem = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-item", "crate-items").CrateItem
local t1 = {
    [CrateItemRarity.ONE_STAR] = 750,
    [CrateItemRarity.TWO_STAR] = 1200,
    [CrateItemRarity.THREE_STAR] = 3600,
    [CrateItemRarity.FOUR_STAR] = 9600,
    [CrateItemRarity.FIVE_STAR] = 28800,
    [CrateItemRarity.SIX_STAR] = 86400
}
local v3 = v1.values(Consumable)
local t2 = {}
local v4 = v1.values(ItemSkinType)

local function v5(p1) -- line: 41
    -- upvalues: getItemSkinMeta (copy), ItemType (copy)
    local v6 = getItemSkinMeta(p1)

    return not v6.kitSkinOnly and v6.itemType ~= ItemType.BED
end

local t3 = {}
local n1 = 0

for v7, v8 in v4 do
    local _ = v7 - 1
    local v9 = getItemSkinMeta(v8)

    if (not v9.kitSkinOnly and v9.itemType ~= ItemType.BED) == true then
        n1 += 1
        t3[n1] = v8
    end
end

for _, v10 in t3 do
    t2[v10] = true
end

local t4 = {
    [CrateItem.FLAT_BP_XP_1] = {
        description = "Instantly gives the player a flat amount of XP",
        displayName = tostring(t1[CrateItemRarity.ONE_STAR]) .. " Battlepass XP",
        itemDisplay = {
            image = BedwarsImageId.XP_PLUS
        }
    },
    [CrateItem.FLAT_BP_XP_2] = {
        description = "Instantly gives the player a flat amount of XP",
        displayName = tostring(t1[CrateItemRarity.TWO_STAR]) .. " Battlepass XP",
        itemDisplay = {
            image = BedwarsImageId.XP_PLUS
        }
    },
    [CrateItem.FLAT_BP_XP_3] = {
        description = "Instantly gives the player a flat amount of XP",
        displayName = tostring(t1[CrateItemRarity.THREE_STAR]) .. " Battlepass XP",
        itemDisplay = {
            image = BedwarsImageId.XP_PLUS
        }
    },
    [CrateItem.RANDOM_KIT] = {
        displayName = "Random Free Kit",
        description = "Permenantly unlocks a random purchaseable kit!",
        itemDisplay = {
            image = BedwarsImageId.RANDOM_KIT_RENDER
        }
    },
    [CrateItem.BED_COIN_100] = {
        displayName = "100 Bed Coin",
        description = "Contains 100 coins",
        itemDisplay = {
            image = BedwarsImageId.BED_COIN_ICON
        }
    },
    [CrateItem.BED_COIN_200] = {
        displayName = "200 Bed Coin",
        description = "Contains 200 coins",
        itemDisplay = {
            image = BedwarsImageId.BED_COIN_ICON
        }
    },
    [CrateItem.BED_COIN_350] = {
        displayName = "350 Bed Coin",
        description = "Contains 200 coins",
        itemDisplay = {
            image = BedwarsImageId.BED_COIN_ICON
        }
    },
    [CrateItem.BED_COIN_600] = {
        displayName = "600 Bed Coin",
        description = "Contains 500 coins",
        itemDisplay = {
            image = BedwarsImageId.BED_COIN_ICON
        }
    }
}

return {
    getCrateItemMeta = function(p2) -- getCrateItemMeta | line: 117
        -- upvalues: v1 (copy), default (copy), ArmorTrimEffectMeta (copy), ArmorTrimEffectType (copy), ArmorTrimMeta (copy), ArmorTrimType (copy), ArmorTrimUtil (copy), getConsumableMeta (copy), getItemSkinDisplayName (copy), getItemSkinMeta (copy), BedwarsKitSkin (copy), BedwarsKitSkinMeta (copy), BedwarsKit (copy), getBedwarsKitMeta (copy), EmoteMeta (copy), EmoteType (copy), LobbyGadgetMeta (copy), LobbyGadgetType (copy), TitleMeta (copy), TitleType (copy), CrateItem (copy), v3 (copy), t2 (copy), t4 (copy)
        if CrateItem[p2] ~= nil then
            return t4[p2]
        end

        if BedwarsKit[p2] ~= nil then
            local v24 = getBedwarsKitMeta(p2)

            if v24 then
                return {
                    disableDupe = true,
                    displayName = v24.name,
                    itemDisplay = {
                        image = v24.renderImage
                    }
                }
            end

            default.Warn("Crate Item Meta Error. " .. p2 .. " is not a valid Bedwars Kit")
        elseif BedwarsKitSkin[p2] ~= nil then
            local v23 = BedwarsKitSkinMeta[p2]

            if v23 then
                return {
                    disableDupe = true,
                    displayName = v23.name,
                    itemDisplay = {
                        image = v23.renderImage
                    }
                }
            end

            default.Warn("Crate Item Meta Error. " .. p2 .. " is not a valid Bedwars Kit Skin")
        elseif EmoteType[p2] ~= nil then
            local v22 = EmoteMeta[p2]

            if v22 then
                local t13 = {
                    displayName = v22.name .. " Emote"
                }
                local image = v22.image

                if image == nil then
                    image = ""
                end

                t13.itemDisplay = {
                    image = image
                }
                t13.disableDupe = true

                return t13
            end

            default.Warn("Crate Item Meta Error. " .. p2 .. " is not a valid Emote Type")
        elseif TitleType[p2] ~= nil then
            local v21 = TitleMeta[p2]

            if v21 then
                local t10 = {
                    displayName = tostring(v21.name) .. " Title"
                }
                local t11 = {}
                local name2 = v21.name

                if name2 == nil then
                    name2 = ""
                end

                local t12 = {
                    rawText = name2,
                    richText = v21.text
                }

                t12.color = v21.color
                t11.text = t12
                t10.itemDisplay = t11
                t10.disableDupe = true

                return t10
            end

            default.Warn("Crate Item Meta Error. " .. p2 .. " is not a valid Title Type")
        elseif LobbyGadgetType[p2] ~= nil then
            local v20 = LobbyGadgetMeta[p2]

            if v20 then
                return {
                    disableDupe = true,
                    displayName = v20.name,
                    itemDisplay = {
                        image = v20.image
                    }
                }
            end

            default.Warn("Crate Item Meta Error. " .. p2 .. " is not a valid LobbyGadget Type")
        elseif (table.find(v3, p2) or 0) - 1 == -1 then
            if t2[p2] ~= nil then
                local v14 = getItemSkinMeta(p2)

                return {
                    disableDupe = true,
                    displayName = getItemSkinDisplayName(p2),
                    itemDisplay = if v14.renderImage == nil then {
                        itemSkin = p2
                    } else {
                        image = v14.renderImage
                    }
                }
            end

            if ArmorTrimEffectType[p2] ~= nil then
                local v15 = ArmorTrimEffectMeta[p2]

                if v15 then
                    local v16 = v1.values(ArmorTrimType)
                    local t9 = {}
                    local n2 = 0

                    for v17, v18 in v16 do
                        local _ = v17 - 1

                        if ArmorTrimUtil.isArmorTrimEffectGrantableForTrim(v18, p2) == true then
                            n2 += 1
                            t9[n2] = v18
                        end
                    end

                    return {
                        disableDupe = true,
                        displayName = (if #t9 == 1 then ArmorTrimMeta[t9[1]].name .. " - " else "") .. v15.name .. " Armor Trim Effect",
                        itemDisplay = {
                            image = v15.image
                        }
                    }
                end

                default.Warn("Crate item meta error. " .. p2 .. " is not a valid ArmorTrimEffect Type")
            end
        else
            local v19 = getConsumableMeta(p2)

            if v19 then
                return {
                    displayName = v19.displayName,
                    itemDisplay = {
                        image = v19.image
                    },
                    description = v19.description
                }
            end

            default.Warn("Crate Item Meta Error. " .. p2 .. " is not a valid Consumable")
        end

        return {
            displayName = tostring(p2),
            itemDisplay = {
                image = ""
            }
        }
    end,
    FLAT_BP_XP_REWARD = t1,
    CrateItemMeta = t4
}
