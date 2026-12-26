-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local SceneKey = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "scene", "scene-key").SceneKey
local t1 = {
    [SceneKey.HALLOWEEN_GRAVEYARD] = {
        loadingScreen = {
            Title = "GRAVEYARD",
            Description = "Beware of the grave keeper. Dig up the correct grave or die.",
            BackgroundImage = images.events.halloween.halloween_event_background,
            TitleColor = Color3.fromHex("89ffd4")
        },
        deathScreen = {
            deathMessages = { "Don't get too close to the keeper.", "Be on the look out for clues." }
        }
    },
    [SceneKey.HALLOWEEN_GRAVEYARD_2023] = {
        loadingScreen = {
            Title = "GRAVEYARD",
            Description = "Find candles and satisfy the Skull Altar.",
            BackgroundImage = images.events.halloween.halloween_event_background,
            TitleColor = Color3.fromHex("89ffd4")
        },
        deathScreen = {
            deathMessages = { "Keep a vigilant eye for the altar candles.", "Let the colored flames guide your path." }
        }
    },
    [SceneKey.HALLOWEEN_OBBY] = {
        loadingScreen = {
            Title = "CRYPT ESCAPE",
            Description = "RUN!",
            BackgroundImage = images.events.halloween.halloween_obby_background,
            TitleColor = Color3.fromHex("89ffd4")
        },
        deathScreen = {
            deathMessages = { "Be hasty. The fog will catch up to you", "Look for ghosts on the bridge" }
        }
    },
    [SceneKey.HALLOWEEN_MAZE] = {
        loadingScreen = {
            Title = "MAZE",
            Description = "Follow the light!",
            BackgroundImage = images.events.halloween.halloween_maze_background,
            TitleColor = Color3.fromHex("89ffd4")
        },
        deathScreen = {
            deathMessages = { "Follow the light", "Shine your teammates to the end" }
        }
    },
    [SceneKey.HALLOWEEN_BOSS] = {
        loadingScreen = {
            Title = "FINAL TRIAL",
            Description = "???",
            BackgroundImage = images.events.halloween.halloween_boss_background,
            TitleColor = Color3.fromHex("89ffd4")
        },
        deathScreen = {
            deathMessages = { "Spot large clues spawned in the air", "Look for ghosts on the stone platforms", "Spot the clue when cursed by Eldric" }
        }
    },
    [SceneKey.SKELETON_BOSS] = {
        loadingScreen = {
            Title = "FINAL TRIAL",
            Description = "???",
            BackgroundImage = images.events.halloween.halloween_boss_background,
            TitleColor = Color3.fromHex("89ffd4")
        },
        deathScreen = {
            deathMessages = {}
        }
    },
    [SceneKey.HALLOWEEN_2024_STAGE_1] = {
        loadingScreen = {
            Title = "The Dark Forest",
            Description = "Find crystals and avoid the guards to open the gate.",
            BackgroundImage = images.events.halloween.halloween_2024_stage_1_background,
            TitleColor = Color3.fromHex("89ffd4")
        },
        deathScreen = {
            deathMessages = { "Guards are extremely dangerous. Try to just avoid them!" }
        }
    },
    [SceneKey.HALLOWEEN_2024_STAGE_2] = {
        loadingScreen = {
            Title = "The Crystal CAVERN",
            Description = "Gather crystals to open the gate to the Queen's LAIR",
            BackgroundImage = images.events.halloween.halloween_cavern_background,
            TitleColor = Color3.fromHex("89ffd4")
        },
        deathScreen = {
            deathMessages = { "Keep an eye on the above.", "Sharp Stalactite hang from above... Perhaps a well-aimed shot could dislodge them?", "When the ground falls away, sometimes you must build your own way across." }
        }
    },
    [SceneKey.HALLOWEEN_2024_STAGE_3] = {
        loadingScreen = {
            Title = "Queen's Lair",
            Description = "Glowing crystals fuel a dark power",
            BackgroundImage = images.events.halloween.halloween_2024_stage_3_background,
            TitleColor = Color3.fromHex("89ffd4")
        },
        deathScreen = {
            deathMessages = { "Beware of dust on the ground", "Spiders live in webs" }
        }
    },
    [SceneKey.HALLOWEEN_2025_STAGE_2] = {
        loadingScreen = {
            Title = "The Crystal CAVERN",
            Description = "Gather crystals to open the gate to the Queen's LAIR",
            BackgroundImage = images.events.halloween.halloween_cavern_background,
            TitleColor = Color3.fromHex("89ffd4")
        },
        deathScreen = {
            deathMessages = { "Keep an eye on the above.", "Sharp Stalactite hang from above... Perhaps a well-aimed shot could dislodge them?", "When the ground falls away, sometimes you must build your own way across." }
        }
    }
}

return {
    SceneMeta = t1,
    getSceneMeta = function(p1) -- line: 117
        -- upvalues: t1 (copy)
        return t1[p1]
    end
}
