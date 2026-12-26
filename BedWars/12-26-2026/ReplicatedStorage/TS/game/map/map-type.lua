-- https://lua.expert

local v1 = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.BEDWARS_SQUADS = "to4"
t1.to4 = "BEDWARS_SQUADS"
self.BEDWARS_DOUBLES = "to2"
t1.to2 = "BEDWARS_DOUBLES"
self.BEDWARS_DUELS = "duels"
t1.duels = "BEDWARS_DUELS"
self.BEDWARS_THIRTY_VS_THIRTY = "to30"
t1.to30 = "BEDWARS_THIRTY_VS_THIRTY"
self.BEDWARS_FIVE_VS_FIVE = "to5"
t1.to5 = "BEDWARS_FIVE_VS_FIVE"
self.OG_BEDWARS = "to4OG"
t1.to4OG = "OG_BEDWARS"
self.BEDWARS_NO_BUILD_4 = "nb4"
t1.nb4 = "BEDWARS_NO_BUILD_4"
self.BEDWARS_RANKED_S18 = "to4_ranked_s18"
t1.to4_ranked_s18 = "BEDWARS_RANKED_S18"

local t4 = {}
local self2 = setmetatable({}, {
    __index = t4
})

self2.SKYWARS = "sw"
t4.sw = "SKYWARS"
self2.SKYWARS_SQUADS = "sw4"
t4.sw4 = "SKYWARS_SQUADS"
self2.SKYWARS_ROYALE = "swroyale"
t4.swroyale = "SKYWARS_ROYALE"

local t7 = {}
local self3 = setmetatable({}, {
    __index = t7
})

self3.FLAG_CAPTURE_MAP_TYPE = "ctf_to12"
t7.ctf_to12 = "FLAG_CAPTURE_MAP_TYPE"

local t10 = {}
local self4 = setmetatable({}, {
    __index = t10
})

self4.DOMINATION_MAP_TYPE = "domination"
t10.domination = "DOMINATION_MAP_TYPE"

local t13 = {}
local self5 = setmetatable({}, {
    __index = t13
})

self5.JUGGERNAUT_TDM = "jugg_tdm"
t13.jugg_tdm = "JUGGERNAUT_TDM"
self5.JUGGERNAUT_FFA = "jugg_ffa"
t13.jugg_ffa = "JUGGERNAUT_FFA"

local t16 = {}
local self6 = setmetatable({}, {
    __index = t16
})

self6.ROYALE = "royale"
t16.royale = "ROYALE"
self6.INFECTED = "infected"
t16.infected = "INFECTED"
self6.ONE_IN_THE_CHAMBER = "oitc"
t16.oitc = "ONE_IN_THE_CHAMBER"
self6.PVE = "pve"
t16.pve = "PVE"
self6.GUN_GAME = "gg"
t16.gg = "GUN_GAME"
self6.TNT_WARS = "tnt"
t16.tnt = "TNT_WARS"
self6.BLOCK_HUNT = "bh"
t16.bh = "BLOCK_HUNT"
self6.MURDER_GAME = "nm"
t16.nm = "MURDER_GAME"
self6.BRIDGE_DUEL = "bridgeDuel"
t16.bridgeDuel = "BRIDGE_DUEL"
self6.EGG_HUNT = "egg"
t16.egg = "EGG_HUNT"
self6.LASSO_WARS = "LassoWars"
t16.LassoWars = "LASSO_WARS"
self6.PVP_ARENA = "pvpArena"
t16.pvpArena = "PVP_ARENA"
self6.BED_ROYALE = "bedRoyale"
t16.bedRoyale = "BED_ROYALE"
self6.MINE_WARS = "mw"
t16.mw = "MINE_WARS"
self6.SUMMER_WARS = "summerWars"
t16.summerWars = "SUMMER_WARS"
self6.SKULL_DROP = "sd"
t16.sd = "SKULL_DROP"

local t19 = {}

for v8, v9 in self do
    t19[v8] = v9
end

for v10, v11 in self2 do
    t19[v10] = v11
end

for v12, v13 in self6 do
    t19[v12] = v13
end

for v14, v15 in self3 do
    t19[v14] = v15
end

for v16, v17 in self5 do
    t19[v16] = v17
end

for v18, v19 in self4 do
    t19[v18] = v19
end

return {
    BedwarsMapType = self,
    SkywarsMapType = self2,
    FlagCaptureMapType = self3,
    DominationMapType = self4,
    JuggernautMapType = self5,
    MiscMapType = self6,
    MapType = t19,
    getMapTypeFromPrefix = function(p1) -- line: 131
        -- upvalues: v1 (copy), t19 (copy)
        local v20

        for v21, v22 in (v1.entries(t19)) do
            local _ = v21 - 1
            local _ = v22[1]

            if p1 == v22[2] == true then
                v20 = v22
                break
            end

            v20 = nil
        end

        if v20 ~= nil then
            v20 = v20[2]
        end

        return v20
    end
}
