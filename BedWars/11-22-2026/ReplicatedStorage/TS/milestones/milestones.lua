-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local BedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").BedwarsKitMeta
local BedwarsKitShop = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-shop").BedwarsKitShop
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local LobbyGadgetType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "lobby-gadget", "lobby-gadget-type").LobbyGadgetType
local TitleMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "title", "title-meta").TitleMeta
local TitleType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "title", "title-type").TitleType
local WinEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "win-effect", "win-effect-type").WinEffectType
local CrateType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-type").CrateType
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local MilestoneRewardId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "milestones", "milestone-reward-id").MilestoneRewardId
local t1 = {
    levelRequirement = 1,
    description = "Lucky Crate",
    instantClaim = true,
    id = MilestoneRewardId.GoldLuckyCrate,
    reward = {
        paid = false,
        crate = CrateType.LEVEL_UP_CRATE
    }
}
local t2 = {
    levelRequirement = 10,
    id = MilestoneRewardId.OwlKit,
    description = BedwarsKitMeta[BedwarsKit.OWL].name,
    reward = {
        paid = false,
        kit = BedwarsKit.OWL
    }
}
local t3 = {
    levelRequirement = 15,
    id = MilestoneRewardId.TaliyahKit,
    description = BedwarsKitMeta[BedwarsKit.TALIYAH].name,
    reward = {
        paid = false,
        kit = BedwarsKit.TALIYAH
    }
}
local t4 = {
    description = "+1 Weekly Kit",
    id = MilestoneRewardId.FreeKitSlot,
    levelRequirement = BedwarsKitShop.FreeKitRotation.FreeKitLevelReq[1],
    reward = {
        freeKitSlot = true,
        displayTitle = "Free Kit Slot",
        image = BedwarsImageId.FREE_KIT_SLOT
    }
}
local t5 = {
    levelRequirement = 25,
    description = "Diamond Crate",
    instantClaim = true,
    id = MilestoneRewardId.DiamondLuckyCrate_0,
    reward = {
        paid = false,
        crate = CrateType.DIAMOND_LUCKY_CRATE
    }
}
local t6 = {
    levelRequirement = 30,
    description = "Diamond Crate",
    instantClaim = true,
    id = MilestoneRewardId.DiamondLuckyCrate_1,
    reward = {
        paid = false,
        crate = CrateType.DIAMOND_LUCKY_CRATE
    }
}
local t7 = {
    levelRequirement = 40,
    description = "Mythic Dagger",
    id = MilestoneRewardId.MythicDaggerLobbyGadget,
    reward = {
        paid = false,
        lobbyGadget = LobbyGadgetType.MYTHIC_DAGGER
    }
}
local t8 = {
    levelRequirement = 50,
    id = MilestoneRewardId.HeroTitle
}
local name = TitleMeta[TitleType.HERO].name

t8.description = if name == nil then "" else name
t8.reward = {
    paid = false,
    title = TitleType.HERO
}

local t9 = {
    t1,
    t2,
    t3,
    t4,
    t5,
    t6,
    t7,
    t8,
    {
        levelRequirement = 75,
        description = "Infernal Whisper Kit Skin",
        id = MilestoneRewardId.InfernalWhisper,
        reward = {
            paid = false,
            kitSkin = BedwarsKitSkin.OWL_FIRE
        }
    },
    {
        levelRequirement = 100,
        description = "Angel Wings",
        id = MilestoneRewardId.AngelWings,
        reward = {
            paid = false,
            lobbyGadget = LobbyGadgetType.ANGEL_WINGS
        }
    },
    {
        levelRequirement = 125,
        description = "Angel Wings Win Effect",
        id = MilestoneRewardId.AngelWingWinEffect,
        reward = {
            paid = false,
            winEffect = WinEffectType.ANGEL_WINGS,
            image = images.locker.win_effects.angel_wings.angel_wings_win_effect_icon
        }
    },
    {
        levelRequirement = 150,
        description = "Win Effect Upgrade",
        id = MilestoneRewardId.AngelWingWinEffect2,
        reward = {
            paid = false,
            displayTitle = "Win Effect Upgrade",
            image = images.locker.win_effects.angel_wings.angel_wings_win_effect_icon
        }
    },
    {
        levelRequirement = 175,
        description = "Win Effect Upgrade 2",
        id = MilestoneRewardId.AngelWingWinEffect3,
        reward = {
            paid = false,
            displayTitle = "Win Effect Upgrade 2",
            image = images.locker.win_effects.angel_wings.angel_wings_win_effect_icon
        }
    },
    {
        levelRequirement = 200,
        description = "Angel Wings",
        id = MilestoneRewardId.CyanAngelWings,
        reward = {
            paid = false,
            displayTitle = "Cyan Angel Wings",
            image = images.ui.rewards.reward_image
        }
    }
}

local function v1(p1, p2) -- line: 150
    return p1.levelRequirement < p2.levelRequirement
end

table.sort(t9, v1)

return {
    countUnclaimedMilestones = function(p3, p4) -- countUnclaimedMilestones | line: 154
        -- upvalues: t9 (copy)
        if p3 == 0 or p3 ~= p3 or not p3 or not p4 then
            return 0
        end

        local n1 = 0

        local function v2(p5) -- line: 159
            -- upvalues: p3 (copy), p4 (copy), n1 (ref)
            local v3 = p3 >= p5.levelRequirement

            if v3 then
                local v4

                for v5, v6 in p4 do
                    local _ = v5 - 1

                    if v6 == p5.id == true then
                        v4 = v6
                        break
                    end

                    v4 = nil
                end

                v3 = not v4
            end

            if v3 then
                n1 += 1
            end
        end

        for v7, v8 in t9 do
            v2(v8, v7 - 1, t9)
        end

        return n1
    end,
    MilestoneRewardId = MilestoneRewardId,
    MilestoneRewards = t9
}
