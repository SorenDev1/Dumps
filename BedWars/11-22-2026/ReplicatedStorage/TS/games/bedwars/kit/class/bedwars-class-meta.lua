-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local BedwarsClass = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "class", "bedwars-class").BedwarsClass
local t1 = {
    [BedwarsClass.MISC] = {
        display = "Misc",
        description = "",
        imageId = ""
    },
    [BedwarsClass.DEFENDER] = {
        display = "Defender",
        description = "Defend your bed!",
        imageId = BedwarsImageId.DEFENDER_KIT_ICON
    },
    [BedwarsClass.ECONOMY] = {
        display = "Economy",
        description = "Get extra resources!",
        imageId = BedwarsImageId.ECONOMY_KIT_ICON
    },
    [BedwarsClass.FIGHTER] = {
        display = "Fighter",
        description = "Brawl other players!",
        imageId = BedwarsImageId.FIGHTER_KIT_ICON
    },
    [BedwarsClass.MOVEMENT] = {
        display = "Movement",
        description = "Reposition quickly!",
        imageId = BedwarsImageId.MOVEMENT_KIT_ICON
    },
    [BedwarsClass.DESTROYER] = {
        display = "Destroyer",
        description = "Destroy enemy beds!",
        imageId = BedwarsImageId.DESTROYER_KIT_ICON
    },
    [BedwarsClass.SUPPORT] = {
        display = "Support",
        description = "Empower your team!",
        imageId = BedwarsImageId.SUPPORT_KIT_ICON
    },
    [BedwarsClass.TANK] = {
        display = "Tank",
        description = "Protect yourself from damage!",
        imageId = BedwarsImageId.TANK_KIT_ICON
    },
    [BedwarsClass.RANGED] = {
        display = "Ranged",
        description = "Attack players with projectiles!",
        imageId = BedwarsImageId.RANGED_KIT_ICON
    }
}

return {
    getBedwarsClassMeta = function(p1) -- getBedwarsClassMeta | line: 52
        -- upvalues: t1 (copy)
        return t1[p1]
    end,
    BedwarsClassMeta = t1
}
