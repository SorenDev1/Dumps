-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local TitleType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "title", "title-type").TitleType
local RankCategory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-category").RankCategory
local RankTier = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-tier").RankTier
local t1 = {
    [RankCategory.RANKED_BETA] = {
        [RankTier.BRONZE] = {
            rank = RankTier.BRONZE,
            titles = { TitleType.RANK_BETA_BRONZE }
        },
        [RankTier.SILVER] = {
            rank = RankTier.SILVER,
            titles = { TitleType.RANK_BETA_SILVER }
        },
        [RankTier.GOLD] = {
            rank = RankTier.GOLD,
            titles = { TitleType.RANK_BETA_GOLD }
        },
        [RankTier.PLATINUM] = {
            rank = RankTier.PLATINUM,
            titles = { TitleType.RANK_BETA_PLATINUM }
        },
        [RankTier.DIAMOND] = {
            rank = RankTier.DIAMOND,
            titles = { TitleType.RANK_BETA_DIAMOND }
        },
        [RankTier.NIGHTMARE] = {
            rank = RankTier.NIGHTMARE,
            titles = { TitleType.RANK_BETA_NIGHTMARE },
            emotes = { EmoteType.VICTORIOUS_BETA },
            kitSkins = { BedwarsKitSkin.BARBARIAN_VICTORIOUS }
        }
    },
    [RankCategory.RANKED_S4] = {
        [RankTier.BRONZE] = {
            rank = RankTier.BRONZE,
            titles = { TitleType.RANK_S4_BRONZE }
        },
        [RankTier.SILVER] = {
            rank = RankTier.SILVER,
            titles = { TitleType.RANK_S4_SILVER }
        },
        [RankTier.GOLD] = {
            rank = RankTier.GOLD,
            titles = { TitleType.RANK_S4_GOLD }
        },
        [RankTier.PLATINUM] = {
            rank = RankTier.PLATINUM,
            titles = { TitleType.RANK_S4_PLATINUM }
        },
        [RankTier.DIAMOND] = {
            rank = RankTier.DIAMOND,
            titles = { TitleType.RANK_S4_DIAMOND }
        },
        [RankTier.NIGHTMARE] = {
            rank = RankTier.NIGHTMARE,
            titles = { TitleType.RANK_S4_NIGHTMARE },
            kitSkins = { BedwarsKitSkin.YUZI_VICTORIOUS }
        }
    },
    [RankCategory.RANKED_S5] = {
        [RankTier.BRONZE] = {
            rank = RankTier.BRONZE,
            titles = { TitleType.RANK_S5_BRONZE }
        },
        [RankTier.SILVER] = {
            rank = RankTier.SILVER,
            titles = { TitleType.RANK_S5_SILVER }
        },
        [RankTier.GOLD] = {
            rank = RankTier.GOLD,
            titles = { TitleType.RANK_S5_GOLD }
        },
        [RankTier.PLATINUM] = {
            rank = RankTier.PLATINUM,
            titles = { TitleType.RANK_S5_PLATINUM }
        },
        [RankTier.DIAMOND] = {
            rank = RankTier.DIAMOND,
            titles = { TitleType.RANK_S5_DIAMOND }
        },
        [RankTier.NIGHTMARE] = {
            rank = RankTier.NIGHTMARE,
            titles = { TitleType.RANK_S5_NIGHTMARE },
            kitSkins = { BedwarsKitSkin.HANNAH_VICTORIOUS }
        }
    },
    [RankCategory.RANKED_S6] = {
        [RankTier.BRONZE] = {
            rank = RankTier.BRONZE,
            titles = { TitleType.RANK_S6_BRONZE }
        },
        [RankTier.SILVER] = {
            rank = RankTier.SILVER,
            titles = { TitleType.RANK_S6_SILVER }
        },
        [RankTier.GOLD] = {
            rank = RankTier.GOLD,
            titles = { TitleType.RANK_S6_GOLD },
            kitSkins = { BedwarsKitSkin.GOLD_VICTORIOUS_SPIRIT_ASSASSIN }
        },
        [RankTier.PLATINUM] = {
            rank = RankTier.PLATINUM,
            titles = { TitleType.RANK_S6_PLATINUM },
            kitSkins = {
                BedwarsKitSkin.PLATINUM_VICTORIOUS_SPIRIT_ASSASSIN,
                BedwarsKitSkin.GOLD_VICTORIOUS_SPIRIT_ASSASSIN
            }
        },
        [RankTier.DIAMOND] = {
            rank = RankTier.DIAMOND,
            titles = { TitleType.RANK_S6_DIAMOND },
            kitSkins = {
                BedwarsKitSkin.DIAMOND_VICTORIOUS_SPIRIT_ASSASSIN,
                BedwarsKitSkin.PLATINUM_VICTORIOUS_SPIRIT_ASSASSIN,
                BedwarsKitSkin.GOLD_VICTORIOUS_SPIRIT_ASSASSIN
            }
        },
        [RankTier.EMERALD] = {
            rank = RankTier.EMERALD,
            titles = { TitleType.RANK_S6_DIAMOND },
            kitSkins = {
                BedwarsKitSkin.DIAMOND_VICTORIOUS_SPIRIT_ASSASSIN,
                BedwarsKitSkin.PLATINUM_VICTORIOUS_SPIRIT_ASSASSIN,
                BedwarsKitSkin.GOLD_VICTORIOUS_SPIRIT_ASSASSIN
            }
        },
        [RankTier.NIGHTMARE] = {
            rank = RankTier.NIGHTMARE,
            titles = { TitleType.RANK_S6_NIGHTMARE },
            kitSkins = {
                BedwarsKitSkin.NIGHTMARE_VICTORIOUS_SPIRIT_ASSASSIN,
                BedwarsKitSkin.DIAMOND_VICTORIOUS_SPIRIT_ASSASSIN,
                BedwarsKitSkin.PLATINUM_VICTORIOUS_SPIRIT_ASSASSIN,
                BedwarsKitSkin.GOLD_VICTORIOUS_SPIRIT_ASSASSIN
            },
            emotes = {
                EmoteType.NIGHTMARE_SEASON_6,
                EmoteType.VICTORIOUS_CELEBRATION_SEASON_6
            }
        }
    },
    [RankCategory.RANKED_S7] = {
        [RankTier.BRONZE] = {
            rank = RankTier.BRONZE,
            titles = { TitleType.RANK_S7_BRONZE }
        },
        [RankTier.SILVER] = {
            rank = RankTier.SILVER,
            titles = { TitleType.RANK_S7_SILVER }
        },
        [RankTier.GOLD] = {
            rank = RankTier.GOLD,
            titles = { TitleType.RANK_S7_GOLD },
            kitSkins = { BedwarsKitSkin.GOLD_VICTORIOUS_DAVEY }
        },
        [RankTier.PLATINUM] = {
            rank = RankTier.PLATINUM,
            titles = { TitleType.RANK_S7_PLATINUM },
            kitSkins = {
                BedwarsKitSkin.PLATINUM_VICTORIOUS_DAVEY,
                BedwarsKitSkin.GOLD_VICTORIOUS_DAVEY
            }
        },
        [RankTier.DIAMOND] = {
            rank = RankTier.DIAMOND,
            titles = { TitleType.RANK_S7_DIAMOND },
            kitSkins = {
                BedwarsKitSkin.DIAMOND_VICTORIOUS_DAVEY,
                BedwarsKitSkin.PLATINUM_VICTORIOUS_DAVEY,
                BedwarsKitSkin.GOLD_VICTORIOUS_DAVEY
            }
        },
        [RankTier.EMERALD] = {
            rank = RankTier.EMERALD,
            titles = { TitleType.RANK_S7_EMERALD },
            kitSkins = {
                BedwarsKitSkin.EMERALD_VICTORIOUS_DAVEY,
                BedwarsKitSkin.DIAMOND_VICTORIOUS_DAVEY,
                BedwarsKitSkin.PLATINUM_VICTORIOUS_DAVEY,
                BedwarsKitSkin.GOLD_VICTORIOUS_DAVEY
            }
        },
        [RankTier.NIGHTMARE] = {
            rank = RankTier.NIGHTMARE,
            titles = { TitleType.RANK_S7_NIGHTMARE },
            kitSkins = {
                BedwarsKitSkin.NIGHTMARE_VICTORIOUS_DAVEY,
                BedwarsKitSkin.EMERALD_VICTORIOUS_DAVEY,
                BedwarsKitSkin.DIAMOND_VICTORIOUS_DAVEY,
                BedwarsKitSkin.PLATINUM_VICTORIOUS_DAVEY,
                BedwarsKitSkin.GOLD_VICTORIOUS_DAVEY
            },
            emotes = {
                EmoteType.NIGHTMARE_DAVEY_FLEX,
                EmoteType.NIGHTMARE_DAVEY_THINK
            }
        }
    },
    [RankCategory.RANKED_S8] = {
        [RankTier.BRONZE] = {
            rank = RankTier.BRONZE,
            titles = { TitleType.RANK_S8_BRONZE }
        },
        [RankTier.SILVER] = {
            rank = RankTier.SILVER,
            titles = { TitleType.RANK_S8_SILVER }
        },
        [RankTier.GOLD] = {
            rank = RankTier.GOLD,
            titles = { TitleType.RANK_S8_GOLD },
            kitSkins = { BedwarsKitSkin.GRIM_REAPER_VICTORIOUS_GOLD }
        },
        [RankTier.PLATINUM] = {
            rank = RankTier.PLATINUM,
            titles = { TitleType.RANK_S8_PLATINUM },
            kitSkins = {
                BedwarsKitSkin.GRIM_REAPER_VICTORIOUS_PLATINUM,
                BedwarsKitSkin.GRIM_REAPER_VICTORIOUS_GOLD
            }
        },
        [RankTier.DIAMOND] = {
            rank = RankTier.DIAMOND,
            titles = { TitleType.RANK_S8_DIAMOND },
            kitSkins = {
                BedwarsKitSkin.GRIM_REAPER_VICTORIOUS_DIAMOND,
                BedwarsKitSkin.GRIM_REAPER_VICTORIOUS_PLATINUM,
                BedwarsKitSkin.GRIM_REAPER_VICTORIOUS_GOLD
            }
        },
        [RankTier.EMERALD] = {
            rank = RankTier.EMERALD,
            titles = { TitleType.RANK_S8_EMERALD },
            kitSkins = {
                BedwarsKitSkin.GRIM_REAPER_VICTORIOUS_EMERALD,
                BedwarsKitSkin.GRIM_REAPER_VICTORIOUS_DIAMOND,
                BedwarsKitSkin.GRIM_REAPER_VICTORIOUS_PLATINUM,
                BedwarsKitSkin.GRIM_REAPER_VICTORIOUS_GOLD
            }
        },
        [RankTier.NIGHTMARE] = {
            rank = RankTier.NIGHTMARE,
            titles = { TitleType.RANK_S8_NIGHTMARE },
            kitSkins = {
                BedwarsKitSkin.GRIM_REAPER_VICTORIOUS_NIGHTMARE,
                BedwarsKitSkin.GRIM_REAPER_VICTORIOUS_EMERALD,
                BedwarsKitSkin.GRIM_REAPER_VICTORIOUS_DIAMOND,
                BedwarsKitSkin.GRIM_REAPER_VICTORIOUS_PLATINUM,
                BedwarsKitSkin.GRIM_REAPER_VICTORIOUS_GOLD
            },
            emotes = { EmoteType.NIGHTMARE_GRIM_REAPER }
        }
    },
    [RankCategory.RANKED_S9] = {
        [RankTier.BRONZE] = {
            rank = RankTier.BRONZE,
            titles = { TitleType.RANK_S9_BRONZE }
        },
        [RankTier.SILVER] = {
            rank = RankTier.SILVER,
            titles = { TitleType.RANK_S9_SILVER }
        },
        [RankTier.GOLD] = {
            rank = RankTier.GOLD,
            titles = { TitleType.RANK_S9_GOLD },
            kitSkins = { BedwarsKitSkin.GOLD_VICTORIOUS_LYLA }
        },
        [RankTier.PLATINUM] = {
            rank = RankTier.PLATINUM,
            titles = { TitleType.RANK_S9_PLATINUM },
            kitSkins = {
                BedwarsKitSkin.GOLD_VICTORIOUS_LYLA,
                BedwarsKitSkin.PLATINUM_VICTORIOUS_LYLA
            }
        },
        [RankTier.DIAMOND] = {
            rank = RankTier.DIAMOND,
            titles = { TitleType.RANK_S9_DIAMOND },
            kitSkins = {
                BedwarsKitSkin.GOLD_VICTORIOUS_LYLA,
                BedwarsKitSkin.PLATINUM_VICTORIOUS_LYLA,
                BedwarsKitSkin.DIAMOND_VICTORIOUS_LYLA
            }
        },
        [RankTier.EMERALD] = {
            rank = RankTier.EMERALD,
            titles = { TitleType.RANK_S9_EMERALD },
            kitSkins = {
                BedwarsKitSkin.GOLD_VICTORIOUS_LYLA,
                BedwarsKitSkin.PLATINUM_VICTORIOUS_LYLA,
                BedwarsKitSkin.DIAMOND_VICTORIOUS_LYLA,
                BedwarsKitSkin.EMERALD_VICTORIOUS_LYLA
            }
        },
        [RankTier.NIGHTMARE] = {
            rank = RankTier.NIGHTMARE,
            titles = { TitleType.RANK_S9_NIGHTMARE },
            kitSkins = {
                BedwarsKitSkin.GOLD_VICTORIOUS_LYLA,
                BedwarsKitSkin.PLATINUM_VICTORIOUS_LYLA,
                BedwarsKitSkin.DIAMOND_VICTORIOUS_LYLA,
                BedwarsKitSkin.EMERALD_VICTORIOUS_LYLA,
                BedwarsKitSkin.NIGHTMARE_VICTORIOUS_LYLA
            },
            emotes = { EmoteType.NIGHTMARE_LYLA }
        }
    },
    [RankCategory.RANKED_S10] = {
        [RankTier.BRONZE] = {
            rank = RankTier.BRONZE,
            titles = { TitleType.RANK_S10_BRONZE }
        },
        [RankTier.SILVER] = {
            rank = RankTier.SILVER,
            titles = { TitleType.RANK_S10_SILVER }
        },
        [RankTier.GOLD] = {
            rank = RankTier.GOLD,
            titles = { TitleType.RANK_S10_GOLD },
            kitSkins = { BedwarsKitSkin.GOLD_VICTORIOUS_WIZARD }
        },
        [RankTier.PLATINUM] = {
            rank = RankTier.PLATINUM,
            titles = { TitleType.RANK_S10_PLATINUM },
            kitSkins = {
                BedwarsKitSkin.GOLD_VICTORIOUS_WIZARD,
                BedwarsKitSkin.PLATINUM_VICTORIOUS_WIZARD
            }
        },
        [RankTier.DIAMOND] = {
            rank = RankTier.DIAMOND,
            titles = { TitleType.RANK_S10_DIAMOND },
            kitSkins = {
                BedwarsKitSkin.GOLD_VICTORIOUS_WIZARD,
                BedwarsKitSkin.PLATINUM_VICTORIOUS_WIZARD,
                BedwarsKitSkin.DIAMOND_VICTORIOUS_WIZARD
            }
        },
        [RankTier.EMERALD] = {
            rank = RankTier.EMERALD,
            titles = { TitleType.RANK_S10_EMERALD },
            kitSkins = {
                BedwarsKitSkin.GOLD_VICTORIOUS_WIZARD,
                BedwarsKitSkin.PLATINUM_VICTORIOUS_WIZARD,
                BedwarsKitSkin.DIAMOND_VICTORIOUS_WIZARD,
                BedwarsKitSkin.EMERALD_VICTORIOUS_WIZARD
            }
        },
        [RankTier.NIGHTMARE] = {
            rank = RankTier.NIGHTMARE,
            titles = { TitleType.RANK_S10_NIGHTMARE },
            kitSkins = {
                BedwarsKitSkin.GOLD_VICTORIOUS_WIZARD,
                BedwarsKitSkin.PLATINUM_VICTORIOUS_WIZARD,
                BedwarsKitSkin.DIAMOND_VICTORIOUS_WIZARD,
                BedwarsKitSkin.EMERALD_VICTORIOUS_WIZARD,
                BedwarsKitSkin.NIGHTMARE_VICTORIOUS_WIZARD
            },
            emotes = { EmoteType.NIGHTMARE_ZENO }
        }
    },
    [RankCategory.RANKED_S11] = {
        [RankTier.BRONZE] = {
            rank = RankTier.BRONZE,
            titles = { TitleType.RANK_S11_BRONZE }
        },
        [RankTier.SILVER] = {
            rank = RankTier.SILVER,
            titles = { TitleType.RANK_S11_SILVER }
        },
        [RankTier.GOLD] = {
            rank = RankTier.GOLD,
            titles = { TitleType.RANK_S11_GOLD },
            kitSkins = { BedwarsKitSkin.GOLD_VICTORIOUS_TRITON }
        },
        [RankTier.PLATINUM] = {
            rank = RankTier.PLATINUM,
            titles = { TitleType.RANK_S11_PLATINUM },
            kitSkins = {
                BedwarsKitSkin.GOLD_VICTORIOUS_TRITON,
                BedwarsKitSkin.PLATINUM_VICTORIOUS_TRITON
            }
        },
        [RankTier.DIAMOND] = {
            rank = RankTier.DIAMOND,
            titles = { TitleType.RANK_S11_DIAMOND },
            kitSkins = {
                BedwarsKitSkin.GOLD_VICTORIOUS_TRITON,
                BedwarsKitSkin.PLATINUM_VICTORIOUS_TRITON,
                BedwarsKitSkin.DIAMOND_VICTORIOUS_TRITON
            }
        },
        [RankTier.EMERALD] = {
            rank = RankTier.EMERALD,
            titles = { TitleType.RANK_S11_EMERALD },
            kitSkins = {
                BedwarsKitSkin.GOLD_VICTORIOUS_TRITON,
                BedwarsKitSkin.PLATINUM_VICTORIOUS_TRITON,
                BedwarsKitSkin.DIAMOND_VICTORIOUS_TRITON,
                BedwarsKitSkin.EMERALD_VICTORIOUS_TRITON
            }
        },
        [RankTier.NIGHTMARE] = {
            rank = RankTier.NIGHTMARE,
            titles = { TitleType.RANK_S11_NIGHTMARE },
            kitSkins = {
                BedwarsKitSkin.GOLD_VICTORIOUS_TRITON,
                BedwarsKitSkin.PLATINUM_VICTORIOUS_TRITON,
                BedwarsKitSkin.DIAMOND_VICTORIOUS_TRITON,
                BedwarsKitSkin.EMERALD_VICTORIOUS_TRITON,
                BedwarsKitSkin.NIGHTMARE_VICTORIOUS_TRITON
            },
            emotes = { EmoteType.NIGHTMARE_TRITON }
        }
    },
    [RankCategory.RANKED_S12] = {
        [RankTier.BRONZE] = {
            rank = RankTier.BRONZE,
            titles = { TitleType.RANK_S12_BRONZE }
        },
        [RankTier.SILVER] = {
            rank = RankTier.SILVER,
            titles = { TitleType.RANK_S12_SILVER }
        },
        [RankTier.GOLD] = {
            rank = RankTier.GOLD,
            titles = { TitleType.RANK_S12_GOLD },
            kitSkins = { BedwarsKitSkin.AMY_VICTORIOUS_GOLD }
        },
        [RankTier.PLATINUM] = {
            rank = RankTier.PLATINUM,
            titles = { TitleType.RANK_S12_PLATINUM },
            kitSkins = {
                BedwarsKitSkin.AMY_VICTORIOUS_GOLD,
                BedwarsKitSkin.AMY_VICTORIOUS_PLATINUM
            }
        },
        [RankTier.DIAMOND] = {
            rank = RankTier.DIAMOND,
            titles = { TitleType.RANK_S12_DIAMOND },
            kitSkins = {
                BedwarsKitSkin.AMY_VICTORIOUS_GOLD,
                BedwarsKitSkin.AMY_VICTORIOUS_PLATINUM,
                BedwarsKitSkin.AMY_VICTORIOUS_DIAMOND
            }
        },
        [RankTier.EMERALD] = {
            rank = RankTier.EMERALD,
            titles = { TitleType.RANK_S12_EMERALD },
            kitSkins = {
                BedwarsKitSkin.AMY_VICTORIOUS_GOLD,
                BedwarsKitSkin.AMY_VICTORIOUS_PLATINUM,
                BedwarsKitSkin.AMY_VICTORIOUS_DIAMOND,
                BedwarsKitSkin.AMY_VICTORIOUS_EMERALD
            }
        },
        [RankTier.NIGHTMARE] = {
            rank = RankTier.NIGHTMARE,
            titles = { TitleType.RANK_S12_NIGHTMARE },
            kitSkins = {
                BedwarsKitSkin.AMY_VICTORIOUS_GOLD,
                BedwarsKitSkin.AMY_VICTORIOUS_PLATINUM,
                BedwarsKitSkin.AMY_VICTORIOUS_DIAMOND,
                BedwarsKitSkin.AMY_VICTORIOUS_EMERALD,
                BedwarsKitSkin.AMY_VICTORIOUS_NIGHTMARE
            }
        }
    },
    [RankCategory.RANKED_S13] = {
        [RankTier.BRONZE] = {
            rank = RankTier.BRONZE,
            titles = { TitleType.RANK_S13_BRONZE }
        },
        [RankTier.SILVER] = {
            rank = RankTier.SILVER,
            titles = { TitleType.RANK_S13_SILVER }
        },
        [RankTier.GOLD] = {
            rank = RankTier.GOLD,
            titles = { TitleType.RANK_S13_GOLD },
            kitSkins = { BedwarsKitSkin.ARCHER_VICTORIOUS_GOLD }
        },
        [RankTier.PLATINUM] = {
            rank = RankTier.PLATINUM,
            titles = { TitleType.RANK_S13_PLATINUM },
            kitSkins = {
                BedwarsKitSkin.ARCHER_VICTORIOUS_GOLD,
                BedwarsKitSkin.ARCHER_VICTORIOUS_PLATINUM
            }
        },
        [RankTier.DIAMOND] = {
            rank = RankTier.DIAMOND,
            titles = { TitleType.RANK_S13_DIAMOND },
            kitSkins = {
                BedwarsKitSkin.ARCHER_VICTORIOUS_GOLD,
                BedwarsKitSkin.ARCHER_VICTORIOUS_PLATINUM,
                BedwarsKitSkin.ARCHER_VICTORIOUS_DIAMOND
            }
        },
        [RankTier.EMERALD] = {
            rank = RankTier.EMERALD,
            titles = { TitleType.RANK_S13_EMERALD },
            kitSkins = {
                BedwarsKitSkin.ARCHER_VICTORIOUS_GOLD,
                BedwarsKitSkin.ARCHER_VICTORIOUS_PLATINUM,
                BedwarsKitSkin.ARCHER_VICTORIOUS_DIAMOND,
                BedwarsKitSkin.ARCHER_VICTORIOUS_EMERALD
            }
        },
        [RankTier.NIGHTMARE] = {
            rank = RankTier.NIGHTMARE,
            titles = { TitleType.RANK_S13_NIGHTMARE },
            kitSkins = {
                BedwarsKitSkin.ARCHER_VICTORIOUS_GOLD,
                BedwarsKitSkin.ARCHER_VICTORIOUS_PLATINUM,
                BedwarsKitSkin.ARCHER_VICTORIOUS_DIAMOND,
                BedwarsKitSkin.ARCHER_VICTORIOUS_EMERALD,
                BedwarsKitSkin.ARCHER_VICTORIOUS_NIGHTMARE
            }
        }
    },
    [RankCategory.RANKED_S14] = {
        [RankTier.BRONZE] = {
            rank = RankTier.BRONZE,
            titles = { TitleType.RANK_S14_BRONZE }
        },
        [RankTier.SILVER] = {
            rank = RankTier.SILVER,
            titles = { TitleType.RANK_S14_SILVER }
        },
        [RankTier.GOLD] = {
            rank = RankTier.GOLD,
            titles = { TitleType.RANK_S14_GOLD },
            kitSkins = { BedwarsKitSkin.BIGMAN_VICTORIOUS_GOLD }
        },
        [RankTier.PLATINUM] = {
            rank = RankTier.PLATINUM,
            titles = { TitleType.RANK_S14_PLATINUM },
            kitSkins = {
                BedwarsKitSkin.BIGMAN_VICTORIOUS_GOLD,
                BedwarsKitSkin.BIGMAN_VICTORIOUS_PLATINUM
            }
        },
        [RankTier.DIAMOND] = {
            rank = RankTier.DIAMOND,
            titles = { TitleType.RANK_S14_DIAMOND },
            kitSkins = {
                BedwarsKitSkin.BIGMAN_VICTORIOUS_GOLD,
                BedwarsKitSkin.BIGMAN_VICTORIOUS_PLATINUM,
                BedwarsKitSkin.BIGMAN_VICTORIOUS_DIAMOND
            }
        },
        [RankTier.EMERALD] = {
            rank = RankTier.EMERALD,
            titles = { TitleType.RANK_S14_EMERALD },
            kitSkins = {
                BedwarsKitSkin.BIGMAN_VICTORIOUS_GOLD,
                BedwarsKitSkin.BIGMAN_VICTORIOUS_PLATINUM,
                BedwarsKitSkin.BIGMAN_VICTORIOUS_DIAMOND,
                BedwarsKitSkin.BIGMAN_VICTORIOUS_EMERALD
            }
        },
        [RankTier.NIGHTMARE] = {
            rank = RankTier.NIGHTMARE,
            titles = { TitleType.RANK_S14_NIGHTMARE },
            kitSkins = {
                BedwarsKitSkin.BIGMAN_VICTORIOUS_GOLD,
                BedwarsKitSkin.BIGMAN_VICTORIOUS_PLATINUM,
                BedwarsKitSkin.BIGMAN_VICTORIOUS_DIAMOND,
                BedwarsKitSkin.BIGMAN_VICTORIOUS_EMERALD,
                BedwarsKitSkin.BIGMAN_VICTORIOUS_NIGHTMARE
            }
        }
    },
    [RankCategory.RANKED_S15] = {
        [RankTier.BRONZE] = {
            rank = RankTier.BRONZE,
            titles = { TitleType.RANK_S15_BRONZE }
        },
        [RankTier.SILVER] = {
            rank = RankTier.SILVER,
            titles = { TitleType.RANK_S15_SILVER }
        },
        [RankTier.GOLD] = {
            rank = RankTier.GOLD,
            titles = { TitleType.RANK_S15_GOLD },
            kitSkins = { BedwarsKitSkin.ICE_QUEEN_VICTORIOUS_GOLD }
        },
        [RankTier.PLATINUM] = {
            rank = RankTier.PLATINUM,
            titles = { TitleType.RANK_S15_PLATINUM },
            kitSkins = {
                BedwarsKitSkin.ICE_QUEEN_VICTORIOUS_GOLD,
                BedwarsKitSkin.ICE_QUEEN_VICTORIOUS_PLATINUM
            }
        },
        [RankTier.DIAMOND] = {
            rank = RankTier.DIAMOND,
            titles = { TitleType.RANK_S15_DIAMOND },
            kitSkins = {
                BedwarsKitSkin.ICE_QUEEN_VICTORIOUS_GOLD,
                BedwarsKitSkin.ICE_QUEEN_VICTORIOUS_PLATINUM,
                BedwarsKitSkin.ICE_QUEEN_VICTORIOUS_DIAMOND
            }
        },
        [RankTier.EMERALD] = {
            rank = RankTier.EMERALD,
            titles = { TitleType.RANK_S15_EMERALD },
            kitSkins = {
                BedwarsKitSkin.ICE_QUEEN_VICTORIOUS_GOLD,
                BedwarsKitSkin.ICE_QUEEN_VICTORIOUS_PLATINUM,
                BedwarsKitSkin.ICE_QUEEN_VICTORIOUS_DIAMOND,
                BedwarsKitSkin.ICE_QUEEN_VICTORIOUS_EMERALD
            }
        },
        [RankTier.NIGHTMARE] = {
            rank = RankTier.NIGHTMARE,
            titles = { TitleType.RANK_S15_NIGHTMARE },
            kitSkins = {
                BedwarsKitSkin.ICE_QUEEN_VICTORIOUS_GOLD,
                BedwarsKitSkin.ICE_QUEEN_VICTORIOUS_PLATINUM,
                BedwarsKitSkin.ICE_QUEEN_VICTORIOUS_DIAMOND,
                BedwarsKitSkin.ICE_QUEEN_VICTORIOUS_EMERALD,
                BedwarsKitSkin.ICE_QUEEN_VICTORIOUS_NIGHTMARE
            }
        }
    },
    [RankCategory.RANKED_S16] = {
        [RankTier.BRONZE] = {
            rank = RankTier.BRONZE,
            titles = { TitleType.RANK_S16_BRONZE }
        },
        [RankTier.SILVER] = {
            rank = RankTier.SILVER,
            titles = { TitleType.RANK_S16_SILVER }
        },
        [RankTier.GOLD] = {
            rank = RankTier.GOLD,
            titles = { TitleType.RANK_S16_GOLD },
            kitSkins = { BedwarsKitSkin.GOLD_VICTORIOUS_REBELLION_LEADER }
        },
        [RankTier.PLATINUM] = {
            rank = RankTier.PLATINUM,
            titles = { TitleType.RANK_S16_PLATINUM },
            kitSkins = {
                BedwarsKitSkin.GOLD_VICTORIOUS_REBELLION_LEADER,
                BedwarsKitSkin.PLATINUM_VICTORIOUS_REBELLION_LEADER
            }
        },
        [RankTier.DIAMOND] = {
            rank = RankTier.DIAMOND,
            titles = { TitleType.RANK_S16_DIAMOND },
            kitSkins = {
                BedwarsKitSkin.GOLD_VICTORIOUS_REBELLION_LEADER,
                BedwarsKitSkin.PLATINUM_VICTORIOUS_REBELLION_LEADER,
                BedwarsKitSkin.DIAMOND_VICTORIOUS_REBELLION_LEADER
            }
        },
        [RankTier.EMERALD] = {
            rank = RankTier.EMERALD,
            titles = { TitleType.RANK_S16_EMERALD },
            kitSkins = {
                BedwarsKitSkin.GOLD_VICTORIOUS_REBELLION_LEADER,
                BedwarsKitSkin.PLATINUM_VICTORIOUS_REBELLION_LEADER,
                BedwarsKitSkin.DIAMOND_VICTORIOUS_REBELLION_LEADER,
                BedwarsKitSkin.EMERALD_VICTORIOUS_REBELLION_LEADER
            }
        },
        [RankTier.NIGHTMARE] = {
            rank = RankTier.NIGHTMARE,
            titles = { TitleType.RANK_S16_NIGHTMARE },
            kitSkins = {
                BedwarsKitSkin.GOLD_VICTORIOUS_REBELLION_LEADER,
                BedwarsKitSkin.PLATINUM_VICTORIOUS_REBELLION_LEADER,
                BedwarsKitSkin.DIAMOND_VICTORIOUS_REBELLION_LEADER,
                BedwarsKitSkin.EMERALD_VICTORIOUS_REBELLION_LEADER,
                BedwarsKitSkin.NIGHTMARE_VICTORIOUS_REBELLION_LEADER
            }
        }
    },
    [RankCategory.RANKED_S17] = {
        [RankTier.BRONZE] = {
            rank = RankTier.BRONZE,
            titles = { TitleType.RANK_S17_BRONZE }
        },
        [RankTier.SILVER] = {
            rank = RankTier.SILVER,
            titles = { TitleType.RANK_S17_SILVER }
        },
        [RankTier.GOLD] = {
            rank = RankTier.GOLD,
            titles = { TitleType.RANK_S17_GOLD },
            kitSkins = { BedwarsKitSkin.GOLD_VICTORIOUS_COWGIRL }
        },
        [RankTier.PLATINUM] = {
            rank = RankTier.PLATINUM,
            titles = { TitleType.RANK_S17_PLATINUM },
            kitSkins = {
                BedwarsKitSkin.GOLD_VICTORIOUS_COWGIRL,
                BedwarsKitSkin.PLATINUM_VICTORIOUS_COWGIRL
            }
        },
        [RankTier.DIAMOND] = {
            rank = RankTier.DIAMOND,
            titles = { TitleType.RANK_S17_DIAMOND },
            kitSkins = {
                BedwarsKitSkin.GOLD_VICTORIOUS_COWGIRL,
                BedwarsKitSkin.PLATINUM_VICTORIOUS_COWGIRL,
                BedwarsKitSkin.DIAMOND_VICTORIOUS_COWGIRL
            }
        },
        [RankTier.EMERALD] = {
            rank = RankTier.EMERALD,
            titles = { TitleType.RANK_S17_EMERALD },
            kitSkins = {
                BedwarsKitSkin.GOLD_VICTORIOUS_COWGIRL,
                BedwarsKitSkin.PLATINUM_VICTORIOUS_COWGIRL,
                BedwarsKitSkin.DIAMOND_VICTORIOUS_COWGIRL,
                BedwarsKitSkin.EMERALD_VICTORIOUS_COWGIRL
            }
        },
        [RankTier.NIGHTMARE] = {
            rank = RankTier.NIGHTMARE,
            titles = { TitleType.RANK_S17_NIGHTMARE },
            kitSkins = {
                BedwarsKitSkin.GOLD_VICTORIOUS_COWGIRL,
                BedwarsKitSkin.PLATINUM_VICTORIOUS_COWGIRL,
                BedwarsKitSkin.DIAMOND_VICTORIOUS_COWGIRL,
                BedwarsKitSkin.EMERALD_VICTORIOUS_COWGIRL,
                BedwarsKitSkin.NIGHTMARE_VICTORIOUS_COWGIRL
            }
        }
    }
}
local v2 = v1.values(t1)

local function v3(p1, p2) -- line: 520
    local nightmare = p2.nightmare

    if nightmare ~= nil then
        local kitSkins = nightmare.kitSkins

        if kitSkins ~= nil then
            for v4, v5 in kitSkins do
                local _ = v4 - 1

                table.insert(p1, v5)

                local _ = #p1
            end
        end
    end

    return p1
end

local v6 = {}

for i = 1, #v2 do
    v6 = v3(v6, v2[i], i - 1, v2)
end

return {
    RankedRewardsMeta = t1,
    rankSkins = v6
}
