-- https://lua.expert

local images = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.DAMAGE = "damage"
t1.damage = "DAMAGE"
self.HEALING = "healing"
t1.healing = "HEALING"
self.IRONCOLLECTED = "ironCollected"
t1.ironCollected = "IRONCOLLECTED"
self.DIAMONDCOLLECTED = "diamondCollected"
t1.diamondCollected = "DIAMONDCOLLECTED"
self.EMERALDCOLLECTED = "emeraldCollected"
t1.emeraldCollected = "EMERALDCOLLECTED"
self.BLOCKBREAKS = "blockBreaks"
t1.blockBreaks = "BLOCKBREAKS"
self.BLOCKSPLACED = "blocksPlaced"
t1.blocksPlaced = "BLOCKSPLACED"
self.PROJECTILESUSED = "projectilesUsed"
t1.projectilesUsed = "PROJECTILESUSED"
self.PROJECTILEDAMAGE = "projectileDamage"
t1.projectileDamage = "PROJECTILEDAMAGE"
self.DAMAGETAKEN = "damageTaken"
t1.damageTaken = "DAMAGETAKEN"
self.ARROWDAMAGE = "arrowDamage"
t1.arrowDamage = "ARROWDAMAGE"
self.TELEPEARLBLOCKSTRAVELLED = "telepearlBlocksTravelled"
t1.telepearlBlocksTravelled = "TELEPEARLBLOCKSTRAVELLED"
self.TELEPEARLSUSED = "telepearlsUsed"
t1.telepearlsUsed = "TELEPEARLSUSED"
self.KNOCKINTOVOID = "knockIntoVoid"
t1.knockIntoVoid = "KNOCKINTOVOID"
self.MULTIKILLS = "multiKills"
t1.multiKills = "MULTIKILLS"
self.HIGHESTMULTIKILLCHAIN = "highestMultiKillChain"
t1.highestMultiKillChain = "HIGHESTMULTIKILLCHAIN"
self.KILLS = "kills"
t1.kills = "KILLS"
self.PLAYTIME = "playTime"
t1.playTime = "PLAYTIME"
self.BEDBREAKS = "bedBreaks"
t1.bedBreaks = "BEDBREAKS"
self.FINALKILLS = "finalKills"
t1.finalKills = "FINALKILLS"
self.DIAMONDGUARDIANKILLS = "diamondGuardianKills"
t1.diamondGuardianKills = "DIAMONDGUARDIANKILLS"
self.TITANKILLS = "titanKills"
t1.titanKills = "TITANKILLS"
self.ENCHANTS = "enchants"
t1.enchants = "ENCHANTS"
self.HIGHESTKILLSTREAK = "highestKillStreak"
t1.highestKillStreak = "HIGHESTKILLSTREAK"

local t4 = {}
local self2 = setmetatable({}, {
    __index = t4
})

self2.NONE = "none"
t4.none = "NONE"
self2.COMBAT = "combat"
t4.combat = "COMBAT"
self2.BLOCKS = "blocks"
t4.blocks = "BLOCKS"
self2.ECONOMY = "economy"
t4.economy = "ECONOMY"
self2.BED = "bed"
t4.bed = "BED"
self2.PROJECTILE = "projectile"
t4.projectile = "PROJECTILE"
self2.TELEPEARL = "telepearl"
t4.telepearl = "TELEPEARL"
self2.ENCHANT = "enchant"
t4.enchant = "ENCHANT"
self2.VOID = "void"
t4.void = "VOID"
self2.TIME = "time"
t4.time = "TIME"

return {
    TrackType = self,
    TrackTypeCategory = self2,
    STAT_TO_CATEGORY = {
        player = self2.NONE,
        damage = self2.COMBAT,
        healing = self2.COMBAT,
        kills = self2.COMBAT,
        blockBreaks = self2.BLOCKS,
        bedBreaks = self2.BED,
        ironCollected = self2.ECONOMY,
        diamondCollected = self2.ECONOMY,
        emeraldCollected = self2.ECONOMY,
        blocksPlaced = self2.BLOCKS,
        projectilesUsed = self2.PROJECTILE,
        projectileDamage = self2.PROJECTILE,
        diamondGuardianKills = self2.COMBAT,
        titanKills = self2.COMBAT,
        damageTaken = self2.COMBAT,
        arrowDamage = self2.PROJECTILE,
        telepearlBlocksTravelled = self2.TELEPEARL,
        telepearlsUsed = self2.TELEPEARL,
        enchants = self2.ENCHANT,
        knockIntoVoid = self2.VOID,
        playTime = self2.TIME,
        finalKills = self2.COMBAT,
        multiKills = self2.COMBAT,
        highestKillStreak = self2.COMBAT,
        highestMultiKillChain = self2.COMBAT
    },
    CATEGORY_TO_ICON = {
        [self2.COMBAT] = images.ui.hud.combat,
        [self2.BLOCKS] = images.ui.common.icons.block_solid,
        [self2.BED] = images.ui.hud.beds.bed,
        [self2.VOID] = images.match_mechanics.status_effects.void_damage_icon,
        [self2.TELEPEARL] = images.weapons.telepearl.telepearl,
        [self2.ECONOMY] = images.ui.common.coins_icon,
        [self2.PROJECTILE] = images.weapons.bow.bow_arrow_icon_solid,
        [self2.NONE] = images.match_mechanics.status_effects.void_damage_icon,
        [self2.ENCHANT] = images.match_mechanics.enchantments.enchant,
        [self2.TIME] = images.ui.hud.hud_timer_icon
    },
    STAT_TO_DESCRIPTION = {
        player = "OMIT",
        damage = "Damage Dealt",
        healing = "Healing Done",
        kills = "Players Killed",
        blockBreaks = "Blocks Broken",
        bedBreaks = "Beds Broken",
        ironCollected = "Iron Collected",
        diamondCollected = "Diamonds Collected",
        emeraldCollected = "Emerald Collected",
        blocksPlaced = "Blocks Placed",
        projectilesUsed = "Projectiles Launched",
        projectileDamage = "Projectile Damage",
        diamondGuardianKills = "Diamond Guardian Kills",
        titanKills = "Titan Kills",
        damageTaken = "Damage Taken",
        arrowDamage = "Arrow Damage",
        telepearlBlocksTravelled = "Blocks Travelled w/ Telepearls",
        telepearlsUsed = "Telepearls Used",
        enchants = "Times Enchanted",
        knockIntoVoid = "Knock Into Void Kills",
        playTime = "Play Time",
        finalKills = "Final Kills",
        multiKills = "# Of Multikills",
        highestKillStreak = "Highest Kill Streak",
        highestMultiKillChain = "Highest Multikill Chain"
    },
    TYPE_PRIORITY = {
        self.PLAYTIME,
        self.DAMAGE,
        self.DAMAGETAKEN,
        self.ARROWDAMAGE,
        self.KILLS,
        self.FINALKILLS,
        self.MULTIKILLS,
        self.HIGHESTKILLSTREAK,
        self.HIGHESTMULTIKILLCHAIN,
        self.KNOCKINTOVOID,
        self.BEDBREAKS,
        self.HEALING,
        self.PROJECTILESUSED,
        self.PROJECTILEDAMAGE,
        self.BLOCKBREAKS,
        self.BLOCKSPLACED,
        self.IRONCOLLECTED,
        self.DIAMONDCOLLECTED,
        self.EMERALDCOLLECTED,
        self.DIAMONDGUARDIANKILLS,
        self.TITANKILLS,
        self.TELEPEARLBLOCKSTRAVELLED,
        self.TELEPEARLSUSED,
        self.ENCHANTS
    }
}
