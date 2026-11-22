-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local BedBreakEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "bed-break-effect", "bed-break-effect-type").BedBreakEffectType
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local KillEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "kill-effect", "kill-effect-type").KillEffectType
local LobbyGadgetType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "lobby-gadget", "lobby-gadget-type").LobbyGadgetType
local TitleType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "title", "title-type").TitleType
local WinEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "win-effect", "win-effect-type").WinEffectType
local CrateType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-type").CrateType

return {
    KitContractRewards = {
        [BedwarsKit.BARBARIAN] = {
            rewards = {
                {
                    tier = 1,
                    paid = false,
                    emote = EmoteType.KIT_MASTERY_EMOTE,
                    task = {
                        wins = 3
                    }
                },
                {
                    tier = 2,
                    paid = false,
                    emote = EmoteType.RAGEBLADE_SWORDS,
                    task = {
                        kills = 20
                    }
                },
                {
                    tier = 3,
                    paid = false,
                    crate = CrateType.LEVEL_UP_CRATE,
                    task = {
                        wins = 10
                    }
                },
                {
                    tier = 4,
                    paid = true,
                    lobbyGadget = LobbyGadgetType.BARBARIAN_HELMET,
                    task = {
                        kills = 50,
                        wins = 20
                    }
                },
                {
                    tier = 5,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    emote = EmoteType.BARBARIAN_ON_FIRE,
                    task = {
                        kills = 150
                    }
                },
                {
                    tier = 6,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    killEffect = KillEffectType.RAGE_BLADE,
                    task = {
                        wins = 40,
                        kills = 300
                    }
                },
                {
                    tier = 7,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    crate = CrateType.LEVEL_UP_CRATE,
                    task = {
                        kills = 500,
                        wins = 70
                    }
                },
                {
                    tier = 8,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    emote = EmoteType.BARBARIAN_RAGEBLADE_MASTER,
                    task = {
                        kills = 750
                    }
                },
                {
                    tier = 9,
                    paid = false,
                    requiresPurchaseUnlock = true,
                    title = TitleType.BARBARIAN,
                    task = {
                        wins = 100
                    }
                },
                {
                    tier = 10,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    winEffect = WinEffectType.JUGGERNAUT_BARBARIAN,
                    task = {
                        kills = 1500,
                        wins = 150
                    }
                }
            }
        },
        [BedwarsKit.SPIRIT_ASSASSIN] = {
            kitStats = { "dashes", "dash kills" },
            rewards = {
                {
                    tier = 1,
                    paid = false,
                    emote = EmoteType.KIT_MASTERY_EMOTE,
                    task = {
                        wins = 3
                    }
                },
                {
                    tier = 2,
                    paid = false,
                    emote = EmoteType.SPIRIT_ASSASSIN_DAGGER,
                    task = {
                        kills = 20
                    }
                },
                {
                    tier = 3,
                    paid = false,
                    crate = CrateType.LEVEL_UP_CRATE,
                    task = {
                        wins = 10
                    }
                },
                {
                    tier = 4,
                    paid = true,
                    lobbyGadget = LobbyGadgetType.SPIRIT_ASSASSIN_DAGGER,
                    task = {
                        kills = 50,
                        wins = 20
                    }
                },
                {
                    tier = 5,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    emote = EmoteType.SPIRIT_ASSASSIN_HEARTS,
                    task = {
                        kills = 150,
                        dashes = 100,
                        ["dash kills"] = 5
                    }
                },
                {
                    tier = 6,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    killEffect = KillEffectType.SPIRIT_ASSASSIN,
                    task = {
                        wins = 40,
                        kills = 300
                    }
                },
                {
                    tier = 7,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    crate = CrateType.LEVEL_UP_CRATE,
                    task = {
                        kills = 500,
                        wins = 70
                    }
                },
                {
                    tier = 8,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    emote = EmoteType.SPIRIT_ASSASSIN_TOP_ASSASSIN,
                    task = {
                        kills = 750,
                        dashes = 300,
                        ["dash kills"] = 15
                    }
                },
                {
                    tier = 9,
                    paid = false,
                    requiresPurchaseUnlock = true,
                    title = TitleType.SPIRIT_ASSASSIN,
                    task = {
                        wins = 100
                    }
                },
                {
                    tier = 10,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    winEffect = WinEffectType.SPIRIT_ASSASSIN,
                    task = {
                        kills = 1500,
                        wins = 150,
                        dashes = 600,
                        ["dash kills"] = 30
                    }
                }
            }
        },
        [BedwarsKit.GRIM_REAPER] = {
            kitStats = { "souls", "damage healed" },
            rewards = {
                {
                    tier = 1,
                    paid = false,
                    emote = EmoteType.KIT_MASTERY_EMOTE,
                    task = {
                        wins = 3
                    }
                },
                {
                    tier = 2,
                    paid = false,
                    emote = EmoteType.GRIM_REAPER_SCYTHE,
                    task = {
                        kills = 20
                    }
                },
                {
                    tier = 3,
                    paid = false,
                    crate = CrateType.LEVEL_UP_CRATE,
                    task = {
                        wins = 10
                    }
                },
                {
                    tier = 4,
                    paid = true,
                    lobbyGadget = LobbyGadgetType.GRIM_REAPER_SCYTHE,
                    task = {
                        kills = 50,
                        wins = 20
                    }
                },
                {
                    tier = 5,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    emote = EmoteType.GRIM_REAPER_TAUNT,
                    task = {
                        kills = 150,
                        souls = 100,
                        ["damage healed"] = 2750
                    }
                },
                {
                    tier = 6,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    killEffect = KillEffectType.JUDGEMENT_DAY,
                    task = {
                        wins = 40,
                        kills = 300
                    }
                },
                {
                    tier = 7,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    crate = CrateType.LEVEL_UP_CRATE,
                    task = {
                        kills = 500,
                        wins = 70
                    }
                },
                {
                    tier = 8,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    emote = EmoteType.DEAD_TO_ME,
                    task = {
                        kills = 750,
                        souls = 200,
                        ["damage healed"] = 5750
                    }
                },
                {
                    tier = 9,
                    paid = false,
                    requiresPurchaseUnlock = true,
                    title = TitleType.GRIM_REAPER,
                    task = {
                        wins = 100
                    }
                },
                {
                    tier = 10,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    winEffect = WinEffectType.GRIM_REAPER,
                    task = {
                        kills = 1500,
                        wins = 150,
                        souls = 300,
                        ["damage healed"] = 8750
                    }
                }
            }
        },
        [BedwarsKit.DASHER] = {
            kitStats = { "dashes", "dash kills" },
            rewards = {
                {
                    tier = 1,
                    paid = false,
                    emote = EmoteType.KIT_MASTERY_EMOTE,
                    task = {
                        wins = 3
                    }
                },
                {
                    tier = 2,
                    paid = false,
                    emote = EmoteType.YUZI_LOVE_CHU,
                    task = {
                        kills = 20
                    }
                },
                {
                    tier = 3,
                    paid = false,
                    crate = CrateType.LEVEL_UP_CRATE,
                    task = {
                        wins = 10
                    }
                },
                {
                    tier = 4,
                    paid = true,
                    lobbyGadget = LobbyGadgetType.EMERALD_DAO,
                    task = {
                        kills = 50,
                        wins = 20
                    }
                },
                {
                    tier = 5,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    emote = EmoteType.YUZI_SNAKE_PET,
                    task = {
                        kills = 150,
                        dashes = 100,
                        ["dash kills"] = 5
                    }
                },
                {
                    tier = 6,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    killEffect = KillEffectType.YUZI_BLADE_STORM,
                    task = {
                        wins = 40,
                        kills = 300
                    }
                },
                {
                    tier = 7,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    crate = CrateType.LEVEL_UP_CRATE,
                    task = {
                        kills = 500,
                        wins = 70
                    }
                },
                {
                    tier = 8,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    emote = EmoteType.YUZI_FLIP,
                    task = {
                        kills = 750,
                        dashes = 300,
                        ["dash kills"] = 15
                    }
                },
                {
                    tier = 9,
                    paid = false,
                    title = TitleType.DASHER,
                    task = {
                        wins = 100
                    }
                },
                {
                    tier = 10,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    winEffect = WinEffectType.DRAGON_RIDER,
                    task = {
                        kills = 1500,
                        wins = 150,
                        dashes = 600,
                        ["dash kills"] = 30
                    }
                }
            }
        },
        [BedwarsKit.AERY] = {
            kitStats = { "butterflies stacked" },
            rewards = {
                {
                    tier = 1,
                    emote = EmoteType.KIT_MASTERY_EMOTE,
                    task = {
                        wins = 3
                    }
                },
                {
                    tier = 2,
                    emote = EmoteType.AERY_OUT_OF_BREATH,
                    task = {
                        kills = 20
                    }
                },
                {
                    tier = 3,
                    crate = CrateType.LEVEL_UP_CRATE,
                    task = {
                        wins = 10
                    }
                },
                {
                    tier = 4,
                    title = TitleType.FROST_QUEEN,
                    task = {
                        kills = 50,
                        wins = 20
                    }
                },
                {
                    tier = 5,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    lobbyGadget = LobbyGadgetType.AERY_CROWN,
                    task = {
                        kills = 150,
                        ["butterflies stacked"] = 200
                    }
                },
                {
                    tier = 6,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    emote = EmoteType.AERY_THINKING,
                    task = {
                        wins = 40,
                        kills = 300
                    }
                },
                {
                    tier = 7,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    crate = CrateType.LEVEL_UP_CRATE,
                    task = {
                        kills = 500,
                        wins = 70
                    }
                },
                {
                    tier = 8,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    killEffect = KillEffectType.BUTTERFLY_EXPLOSION,
                    task = {
                        kills = 750,
                        ["butterflies stacked"] = 1000
                    }
                },
                {
                    tier = 9,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    title = TitleType.AERY,
                    task = {
                        wins = 100
                    }
                },
                {
                    tier = 10,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    bedBreakEffect = BedBreakEffectType.BUTTERFLY_EXPLOSION,
                    task = {
                        kills = 1500,
                        wins = 150,
                        ["butterflies stacked"] = 2000
                    }
                }
            }
        },
        [BedwarsKit.BAKER] = {
            disabled = true,
            kitStats = { "apples consumed", "pies consumed", "golden apples consumed", "baguette damage" },
            rewards = {
                {
                    tier = 1,
                    emote = EmoteType.KIT_MASTERY_EMOTE,
                    task = {
                        wins = 3
                    }
                },
                {
                    tier = 2,
                    emote = EmoteType.BAKER_NOOO,
                    task = {
                        kills = 20
                    }
                },
                {
                    tier = 3,
                    crate = CrateType.LEVEL_UP_CRATE,
                    task = {
                        wins = 10,
                        ["apples consumed"] = 50,
                        ["pies consumed"] = 50
                    }
                },
                {
                    tier = 4,
                    title = TitleType.COOK,
                    task = {
                        kills = 50,
                        wins = 20
                    }
                },
                {
                    tier = 5,
                    lobbyGadget = nil,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    comingSoonReward = {
                        text = "Coming soon"
                    },
                    task = {
                        kills = 150,
                        ["baguette damage"] = 300,
                        ["golden apples consumed"] = 20
                    }
                },
                {
                    tier = 6,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    emote = EmoteType.BAKER_BAKING,
                    task = {
                        wins = 40,
                        kills = 300
                    }
                },
                {
                    tier = 7,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    crate = CrateType.LEVEL_UP_CRATE,
                    task = {
                        kills = 500,
                        wins = 70
                    }
                },
                {
                    tier = 8,
                    killEffect = nil,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    comingSoonReward = {
                        text = "Coming soon"
                    },
                    task = {
                        kills = 750,
                        ["apples consumed"] = 300,
                        ["pies consumed"] = 300
                    }
                },
                {
                    tier = 9,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    title = TitleType.BAKER,
                    task = {
                        wins = 100
                    }
                },
                {
                    tier = 10,
                    winEffect = nil,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    comingSoonReward = {
                        text = "Coming soon"
                    },
                    task = {
                        kills = 1500,
                        wins = 150,
                        ["baguette damage"] = 1000,
                        ["golden apples consumed"] = 100
                    }
                }
            }
        },
        [BedwarsKit.OWL] = {
            kitStats = { "players lifted", "healing total", "owl damage" },
            rewards = {
                {
                    tier = 1,
                    emote = EmoteType.KIT_MASTERY_EMOTE,
                    task = {
                        wins = 3
                    }
                },
                {
                    tier = 2,
                    emote = EmoteType.WHISPER_CHICKEN,
                    task = {
                        ["owl damage"] = 500
                    }
                },
                {
                    tier = 3,
                    crate = CrateType.LEVEL_UP_CRATE,
                    task = {
                        wins = 10,
                        ["healing total"] = 750
                    }
                },
                {
                    tier = 4,
                    title = TitleType.NIGHT_OWL,
                    task = {
                        wins = 20
                    }
                },
                {
                    tier = 5,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    lobbyGadget = LobbyGadgetType.OWL,
                    task = {
                        ["players lifted"] = 50
                    }
                },
                {
                    tier = 6,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    emote = EmoteType.GOOD_WHISPER,
                    task = {
                        wins = 40
                    }
                },
                {
                    tier = 7,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    crate = CrateType.LEVEL_UP_CRATE,
                    task = {
                        wins = 70
                    }
                },
                {
                    tier = 8,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    emote = EmoteType.SPIRIT_OWL,
                    task = {
                        kills = 750,
                        ["owl damage"] = 5000
                    }
                },
                {
                    tier = 9,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    title = TitleType.WHISPER,
                    task = {
                        wins = 100
                    }
                },
                {
                    tier = 10,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    winEffect = WinEffectType.OWL,
                    task = {
                        wins = 150,
                        ["players lifted"] = 500,
                        ["healing total"] = 50000,
                        ["owl damage"] = 50000
                    }
                }
            }
        },
        [BedwarsKit.COWGIRL] = {
            disabled = true,
            kitStats = { "players wrangled" },
            rewards = {
                {
                    tier = 1,
                    emote = EmoteType.KIT_MASTERY_EMOTE,
                    task = {
                        wins = 3
                    }
                },
                {
                    tier = 2,
                    emote = EmoteType.LASSY_SHOCKED,
                    task = {
                        kills = 20
                    }
                },
                {
                    tier = 3,
                    crate = CrateType.LEVEL_UP_CRATE,
                    task = {
                        wins = 10,
                        ["players wrangled"] = 50
                    }
                },
                {
                    tier = 4,
                    title = TitleType.COW_GIRL,
                    task = {
                        kills = 50,
                        wins = 20
                    }
                },
                {
                    tier = 5,
                    lobbyGadget = nil,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    comingSoonReward = {
                        text = "Coming soon"
                    },
                    task = {
                        kills = 150,
                        ["players wrangled"] = 300
                    }
                },
                {
                    tier = 6,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    emote = EmoteType.LASSY_FAN,
                    task = {
                        wins = 40,
                        kills = 300
                    }
                },
                {
                    tier = 7,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    crate = CrateType.LEVEL_UP_CRATE,
                    task = {
                        kills = 500,
                        wins = 70,
                        ["players wrangled"] = 1000
                    }
                },
                {
                    tier = 8,
                    killEffect = nil,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    comingSoonReward = {
                        text = "Coming soon"
                    },
                    task = {
                        kills = 750
                    }
                },
                {
                    tier = 9,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    title = TitleType.LASSY,
                    task = {
                        wins = 100
                    }
                },
                {
                    tier = 10,
                    winEffect = nil,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    comingSoonReward = {
                        text = "Coming soon"
                    },
                    task = {
                        kills = 1500,
                        wins = 150,
                        ["players wrangled"] = 5000
                    }
                }
            }
        },
        [BedwarsKit.AIRBENDER] = {
            disabled = true,
            kitStats = { "sand tornado damage", "sand tornado kills" },
            rewards = {
                {
                    tier = 1,
                    emote = EmoteType.KIT_MASTERY_EMOTE,
                    task = {
                        wins = 3
                    }
                },
                {
                    tier = 2,
                    emote = EmoteType.RAMIL_ANGRY_KITTY,
                    task = {
                        kills = 20
                    }
                },
                {
                    tier = 3,
                    crate = CrateType.LEVEL_UP_CRATE,
                    task = {
                        wins = 10,
                        ["players wrangled"] = 50
                    }
                },
                {
                    tier = 4,
                    title = TitleType.SANDBENDER,
                    task = {
                        kills = 50,
                        wins = 20
                    }
                },
                {
                    tier = 5,
                    lobbyGadget = nil,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    comingSoonReward = {
                        text = "Coming soon"
                    },
                    task = {
                        kills = 150,
                        ["players wrangled"] = 300
                    }
                },
                {
                    tier = 6,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    emote = EmoteType.RAMIL_SANDBENDER,
                    task = {
                        wins = 40,
                        kills = 300
                    }
                },
                {
                    tier = 7,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    crate = CrateType.LEVEL_UP_CRATE,
                    task = {
                        kills = 500,
                        wins = 70,
                        ["players wrangled"] = 1000
                    }
                },
                {
                    tier = 8,
                    killEffect = nil,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    comingSoonReward = {
                        text = "Coming soon"
                    },
                    task = {
                        kills = 750
                    }
                },
                {
                    tier = 9,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    title = TitleType.RAMIL,
                    task = {
                        wins = 100
                    }
                },
                {
                    tier = 10,
                    winEffect = nil,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    comingSoonReward = {
                        text = "Coming soon"
                    },
                    task = {
                        kills = 1500,
                        wins = 150,
                        ["players wrangled"] = 5000
                    }
                }
            }
        },
        [BedwarsKit.JELLYFISH] = {
            kitStats = { "jellyfish damage", "jellyfish kills" },
            rewards = {
                {
                    tier = 1,
                    emote = EmoteType.KIT_MASTERY_EMOTE,
                    task = {
                        wins = 3
                    }
                },
                {
                    tier = 2,
                    emote = EmoteType.MARINA_HAPPY,
                    task = {
                        kills = 20
                    }
                },
                {
                    tier = 3,
                    crate = CrateType.LEVEL_UP_CRATE,
                    task = {
                        wins = 10,
                        ["jellyfish damage"] = 500
                    }
                },
                {
                    tier = 4,
                    title = TitleType.JELLY,
                    task = {
                        kills = 50,
                        wins = 20
                    }
                },
                {
                    tier = 5,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    lobbyGadget = LobbyGadgetType.JELLYFISH,
                    task = {
                        kills = 150,
                        ["jellyfish kills"] = 5
                    }
                },
                {
                    tier = 6,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    emote = EmoteType.MARINA_BLOW_BUBBLES,
                    task = {
                        wins = 40,
                        kills = 300
                    }
                },
                {
                    tier = 7,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    crate = CrateType.LEVEL_UP_CRATE,
                    task = {
                        kills = 500,
                        wins = 70,
                        ["jellyfish damage"] = 8000
                    }
                },
                {
                    tier = 8,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    killEffect = KillEffectType.JELLYFISH,
                    task = {
                        kills = 750
                    }
                },
                {
                    tier = 9,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    title = TitleType.MARINA,
                    task = {
                        wins = 100
                    }
                },
                {
                    tier = 10,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    bedBreakEffect = BedBreakEffectType.JELLYFISH,
                    task = {
                        kills = 1500,
                        wins = 150,
                        ["jellyfish kills"] = 100
                    }
                }
            }
        },
        [BedwarsKit.SUMMONER] = {
            kitStats = { "dragon damage", "claw damage", "emerald claw reached", "dragon kills" },
            rewards = {
                {
                    tier = 1,
                    emote = EmoteType.KIT_MASTERY_EMOTE,
                    task = {
                        wins = 3
                    }
                },
                {
                    tier = 2,
                    emote = EmoteType.KAIDA_LAUGH,
                    task = {
                        kills = 20
                    }
                },
                {
                    tier = 3,
                    crate = CrateType.LEVEL_UP_CRATE,
                    task = {
                        wins = 10,
                        ["claw damage"] = 1000
                    }
                },
                {
                    tier = 4,
                    title = TitleType.DRAGON_SUMMONER,
                    task = {
                        kills = 50,
                        wins = 20
                    }
                },
                {
                    tier = 5,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    lobbyGadget = LobbyGadgetType.DRAGON,
                    task = {
                        kills = 150,
                        ["dragon damage"] = 1000,
                        ["emerald claw reached"] = 10
                    }
                },
                {
                    tier = 6,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    emote = EmoteType.KAIDA_SERIOUS_SUMMON,
                    task = {
                        wins = 40,
                        kills = 300
                    }
                },
                {
                    tier = 7,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    crate = CrateType.LEVEL_UP_CRATE,
                    task = {
                        kills = 500,
                        wins = 70,
                        ["claw damage"] = 7000
                    }
                },
                {
                    tier = 8,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    killEffect = KillEffectType.DRAGON_INCINERATE,
                    task = {
                        kills = 750
                    }
                },
                {
                    tier = 9,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    title = TitleType.KAIDA,
                    task = {
                        wins = 100
                    }
                },
                {
                    tier = 10,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    bedBreakEffect = BedBreakEffectType.DRAGON_INCINERATE,
                    task = {
                        kills = 1500,
                        wins = 150,
                        ["claw damage"] = 25000,
                        ["dragon damage"] = 5000,
                        ["emerald claw reached"] = 100
                    }
                }
            }
        },
        [BedwarsKit.ELEKTRA] = {
            kitStats = { "player dash hits", "dashes", "dash kills" },
            rewards = {
                {
                    tier = 1,
                    emote = EmoteType.KIT_MASTERY_EMOTE,
                    task = {
                        wins = 3
                    }
                },
                {
                    tier = 2,
                    emote = EmoteType.ELEKTRA_WRATH,
                    task = {
                        kills = 20
                    }
                },
                {
                    tier = 3,
                    crate = CrateType.LEVEL_UP_CRATE,
                    task = {
                        wins = 10,
                        ["player dash hits"] = 20
                    }
                },
                {
                    tier = 4,
                    title = TitleType.ELECTRIC,
                    task = {
                        kills = 50,
                        wins = 20
                    }
                },
                {
                    tier = 5,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    lobbyGadget = LobbyGadgetType.ELEKTRA_CROWN,
                    task = {
                        kills = 150,
                        dashes = 100
                    }
                },
                {
                    tier = 6,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    emote = EmoteType.ELEKTRA_TP,
                    task = {
                        wins = 40,
                        kills = 300
                    }
                },
                {
                    tier = 7,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    crate = CrateType.LEVEL_UP_CRATE,
                    task = {
                        kills = 500,
                        wins = 70
                    }
                },
                {
                    tier = 8,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    killEffect = KillEffectType.ELECTROCUTED,
                    task = {
                        kills = 750,
                        dashes = 300
                    }
                },
                {
                    tier = 9,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    title = TitleType.ELEKTRA,
                    task = {
                        wins = 100
                    }
                },
                {
                    tier = 10,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    bedBreakEffect = BedBreakEffectType.ELECTROCUTED,
                    task = {
                        kills = 1500,
                        wins = 150,
                        dashes = 600,
                        ["player dash hits"] = 300
                    }
                }
            }
        },
        [BedwarsKit.WIND_WALKER] = {
            disabled = true,
            kitStats = { "kills at max stacks", "windstrike damage" },
            rewards = {
                {
                    tier = 1,
                    emote = EmoteType.KIT_MASTERY_EMOTE,
                    task = {
                        wins = 3
                    }
                },
                {
                    tier = 2,
                    emote = EmoteType.MARINA_HAPPY,
                    task = {
                        kills = 20
                    }
                },
                {
                    tier = 3,
                    crate = CrateType.LEVEL_UP_CRATE,
                    task = {
                        wins = 10,
                        ["windstrike damage"] = 500,
                        ["kills at max stacks"] = 10
                    }
                },
                {
                    tier = 4,
                    title = TitleType.JELLY,
                    task = {
                        kills = 50,
                        wins = 20
                    }
                },
                {
                    tier = 5,
                    lobbyGadget = nil,
                    paid = true,
                    comingSoonReward = {
                        text = "Coming soon"
                    },
                    task = {
                        kills = 150,
                        ["windstrike damage"] = 2500,
                        ["kills at max stacks"] = 100
                    }
                },
                {
                    tier = 6,
                    paid = true,
                    emote = EmoteType.MARINA_BLOW_BUBBLES,
                    task = {
                        wins = 40,
                        kills = 300
                    }
                },
                {
                    tier = 7,
                    paid = true,
                    crate = CrateType.LEVEL_UP_CRATE,
                    task = {
                        kills = 500,
                        wins = 70,
                        ["windstrike damage"] = 10000,
                        ["kills at max stacks"] = 200
                    }
                },
                {
                    tier = 8,
                    killEffect = nil,
                    paid = true,
                    comingSoonReward = {
                        text = "Coming soon"
                    },
                    task = {
                        kills = 750
                    }
                },
                {
                    tier = 9,
                    paid = true,
                    title = TitleType.MARINA,
                    task = {
                        wins = 100
                    }
                },
                {
                    tier = 10,
                    winEffect = nil,
                    paid = true,
                    comingSoonReward = {
                        text = "Coming soon"
                    },
                    task = {
                        kills = 1500,
                        wins = 150,
                        ["windstrike damage"] = 25000,
                        ["kills at max stacks"] = 400
                    }
                }
            }
        },
        [BedwarsKit.MIMIC] = {
            kitStats = { "seconds hidden", "resources stolen" },
            rewards = {
                {
                    tier = 1,
                    emote = EmoteType.KIT_MASTERY_EMOTE,
                    task = {
                        wins = 3
                    }
                },
                {
                    tier = 2,
                    emote = EmoteType.MILO_HELLO,
                    task = {
                        kills = 20
                    }
                },
                {
                    tier = 3,
                    crate = CrateType.LEVEL_UP_CRATE,
                    task = {
                        wins = 10,
                        ["seconds hidden"] = 600
                    }
                },
                {
                    tier = 4,
                    title = TitleType.HIDDEN,
                    task = {
                        kills = 50,
                        wins = 20
                    }
                },
                {
                    tier = 5,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    lobbyGadget = LobbyGadgetType.CHAMELEON,
                    task = {
                        kills = 150,
                        ["resources stolen"] = 500
                    }
                },
                {
                    tier = 6,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    emote = EmoteType.MILO_YIPPEE,
                    task = {
                        wins = 40,
                        kills = 300
                    }
                },
                {
                    tier = 7,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    crate = CrateType.LEVEL_UP_CRATE,
                    task = {
                        kills = 500,
                        wins = 70,
                        ["seconds hidden"] = 3000
                    }
                },
                {
                    tier = 8,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    killEffect = KillEffectType.BLOCK_TRANSFORMATION,
                    task = {
                        kills = 750
                    }
                },
                {
                    tier = 9,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    title = TitleType.MILO,
                    task = {
                        wins = 100
                    }
                },
                {
                    tier = 10,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    winEffect = WinEffectType.MEGA_BLOCK,
                    task = {
                        kills = 1500,
                        wins = 150,
                        ["seconds hidden"] = 10000,
                        ["resources stolen"] = 3000
                    }
                }
            }
        },
        [BedwarsKit.FROSTY_HAMMER] = {
            kitStats = { "crystals collected", "frosty hammer upgrades", "max upgrades reached" },
            rewards = {
                {
                    tier = 1,
                    emote = EmoteType.KIT_MASTERY_EMOTE,
                    task = {
                        wins = 3
                    }
                },
                {
                    tier = 2,
                    emote = EmoteType.ADETUNDE_ANNOYED,
                    task = {
                        kills = 20
                    }
                },
                {
                    tier = 3,
                    crate = CrateType.LEVEL_UP_CRATE,
                    task = {
                        wins = 10,
                        ["crystals collected"] = 100
                    }
                },
                {
                    tier = 4,
                    title = TitleType.ICE_KING,
                    task = {
                        kills = 50,
                        wins = 20
                    }
                },
                {
                    tier = 5,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    lobbyGadget = LobbyGadgetType.ADETUNDE_CROWN,
                    task = {
                        kills = 150,
                        ["frosty hammer upgrades"] = 40
                    }
                },
                {
                    tier = 6,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    emote = EmoteType.ADETUNDE_COLD,
                    task = {
                        wins = 40,
                        kills = 300
                    }
                },
                {
                    tier = 7,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    crate = CrateType.LEVEL_UP_CRATE,
                    task = {
                        kills = 500,
                        wins = 70,
                        ["max upgrades reached"] = 40
                    }
                },
                {
                    tier = 8,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    killEffect = KillEffectType.FROZEN,
                    task = {
                        kills = 750
                    }
                },
                {
                    tier = 9,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    title = TitleType.ADETUNDE,
                    task = {
                        wins = 100,
                        ["crystals collected"] = 1500
                    }
                },
                {
                    tier = 10,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    bedBreakEffect = BedBreakEffectType.FROZEN,
                    task = {
                        kills = 1500,
                        wins = 150,
                        ["crystals collected"] = 4000,
                        ["frosty hammer upgrades"] = 400,
                        ["max upgrades reached"] = 100
                    }
                }
            }
        },
        [BedwarsKit.VOID_KNIGHT] = {
            kitStats = { "resource consumed", "void knight upgrades", "void knight max upgrades reached" },
            rewards = {
                {
                    tier = 1,
                    emote = EmoteType.KIT_MASTERY_EMOTE,
                    task = {
                        wins = 3
                    }
                },
                {
                    tier = 2,
                    emote = EmoteType.VOID_KNIGHT,
                    task = {
                        kills = 20
                    }
                },
                {
                    tier = 3,
                    crate = CrateType.LEVEL_UP_CRATE,
                    task = {
                        wins = 10,
                        ["resource consumed"] = 300
                    }
                },
                {
                    tier = 4,
                    title = TitleType.THE_VOID_BRINGER,
                    task = {
                        kills = 50,
                        wins = 20
                    }
                },
                {
                    tier = 5,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    lobbyGadget = LobbyGadgetType.VOID_KNIGHT_SWORD,
                    task = {
                        kills = 150,
                        ["void knight max upgrades reached"] = 30
                    }
                },
                {
                    tier = 6,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    emote = EmoteType.VOID_HUNTER_ABSORB,
                    task = {
                        wins = 40,
                        kills = 300
                    }
                },
                {
                    tier = 7,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    crate = CrateType.LEVEL_UP_CRATE,
                    task = {
                        kills = 500,
                        wins = 70,
                        ["void knight max upgrades reached"] = 40
                    }
                },
                {
                    tier = 8,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    killEffect = KillEffectType.VOID_KNIGHT,
                    task = {
                        kills = 750
                    }
                },
                {
                    tier = 9,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    bedBreakEffect = BedBreakEffectType.VOID_CREATURES,
                    task = {
                        wins = 100,
                        ["resource consumed"] = 4000
                    }
                },
                {
                    tier = 10,
                    paid = true,
                    requiresPurchaseUnlock = true,
                    lobbyGadget = LobbyGadgetType.VOID_KNIGHT_ARMOR,
                    task = {
                        kills = 1500,
                        wins = 150,
                        ["resource consumed"] = 8000,
                        ["void knight upgrades"] = 300,
                        ["void knight max upgrades reached"] = 80
                    }
                }
            }
        }
    }
}
