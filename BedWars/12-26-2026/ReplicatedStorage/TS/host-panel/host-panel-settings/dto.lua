-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local EnvironmentPreset = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "environments", "map-environment-types").EnvironmentPreset
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.TeamOverflow = "TeamOverflow"
t1.TeamOverflow = "TeamOverflow"
self.TeamSwitching = "TeamSwitching"
t1.TeamSwitching = "TeamSwitching"
self.LateJoining = "LateJoining"
t1.LateJoining = "LateJoining"
self.HideAllNametags = "HideAllNametags"
t1.HideAllNametags = "HideAllNametags"
self.BypassPlacementLimits = "BypassPlacementLimits"
t1.BypassPlacementLimits = "BypassPlacementLimits"
self.LockServer = "LockServer"
t1.LockServer = "LockServer"
self.PvP = "PvP"
t1.PvP = "PvP"
self.Recalling = "Recalling"
t1.Recalling = "Recalling"
self.BedBreaking = "BedBreaking"
t1.BedBreaking = "BedBreaking"
self.BlockBreaking = "BlockBreaking"
t1.BlockBreaking = "BlockBreaking"
self.BlockPlacing = "BlockPlacing"
t1.BlockPlacing = "BlockPlacing"
self.IgnoreBuildRestrictedRegions = "IgnoreBuildRestrictedRegions"
t1.IgnoreBuildRestrictedRegions = "IgnoreBuildRestrictedRegions"
self.MapBorderDamage = "MapBorderDamage"
t1.MapBorderDamage = "MapBorderDamage"
self.KeepInventoryOnDeath = "KeepInventoryOnDeath"
t1.KeepInventoryOnDeath = "KeepInventoryOnDeath"
self.AllowRandomlySelectedShopItems = "AllowRandomlySelectedShopItems"
t1.AllowRandomlySelectedShopItems = "AllowRandomlySelectedShopItems"
self.Emotes = "Emotes"
t1.Emotes = "Emotes"
self.SpawnGuardians = "SpawnGuardians"
t1.SpawnGuardians = "SpawnGuardians"
self.SpawnTitan = "SpawnTitan"
t1.SpawnTitan = "SpawnTitan"
self.SpawnOres = "SpawnOres"
t1.SpawnOres = "SpawnOres"
self.SpawnVoidMonsters = "SpawnVoidMonsters"
t1.SpawnVoidMonsters = "SpawnVoidMonsters"
self.SpawnWinterCrown = "SpawnWinterCrown"
t1.SpawnWinterCrown = "SpawnWinterCrown"
self.PassiveWeatherEffectsEnabled = "PassiveWeatherEffectsEnabled"
t1.PassiveWeatherEffectsEnabled = "PassiveWeatherEffectsEnabled"
self.WeatherEventsEnabled = "WeatherEventsEnabled"
t1.WeatherEventsEnabled = "WeatherEventsEnabled"
self.GameVisibilityMode = "GameVisibilityMode"
t1.GameVisibilityMode = "GameVisibilityMode"
self.AutoRestartGame = "AutoRestartGame"
t1.AutoRestartGame = "AutoRestartGame"

local t4 = {}
local self2 = setmetatable({}, {
    __index = t4
})

self2.LateJoinTeam = "LateJoinTeam"
t4.LateJoinTeam = "LateJoinTeam"
self2.Weather = "Weather"
t4.Weather = "Weather"

local t7 = {
    [self2.LateJoinTeam] = { "Spectator", "AllowPick", "Random", "SmallestTeam" }
}
local Weather = self2.Weather
local v4 = v1.values(EnvironmentPreset)

local function v5(p1) -- line: 79
    -- upvalues: EnvironmentPreset (copy)
    return p1 ~= EnvironmentPreset.WinterSky
end

local t8 = {}
local n1 = 0

for v6, v7 in v4 do
    local _ = v6 - 1

    if v7 ~= EnvironmentPreset.WinterSky == true then
        n1 += 1
        t8[n1] = v7
    end
end

t7[Weather] = t8

local t9 = {}
local self3 = setmetatable({}, {
    __index = t9
})

self3.ON = "on"
t9.on = "ON"
self3.OFF = "off"
t9.off = "OFF"
self3.HOST_ONLY = "host_only"
t9.host_only = "HOST_ONLY"

local t12 = {
    deathmatchTime = 1200,
    randomlySelectedShopItemCount = 2,
    blockDecayTime = 1260,
    serverMaxPlayers = 1000,
    teamGenerators = {},
    globalGenerators = {
        [ItemType.EMERALD] = 1,
        [ItemType.DIAMOND] = 1
    },
    dropdowns = {
        [self2.LateJoinTeam] = "Spectator",
        [self2.Weather] = EnvironmentPreset.None
    },
    generalToggles = {
        [self.LockServer] = self3.OFF,
        [self.GameVisibilityMode] = self3.OFF,
        [self.LateJoining] = self3.ON,
        [self.TeamOverflow] = self3.OFF,
        [self.TeamSwitching] = self3.ON,
        [self.AutoRestartGame] = self3.OFF,
        [self.HideAllNametags] = self3.OFF,
        [self.PvP] = self3.ON,
        [self.Recalling] = self3.ON,
        [self.KeepInventoryOnDeath] = self3.OFF,
        [self.AllowRandomlySelectedShopItems] = self3.OFF,
        [self.SpawnGuardians] = self3.ON,
        [self.SpawnTitan] = self3.ON,
        [self.SpawnOres] = self3.ON,
        [self.SpawnVoidMonsters] = self3.ON,
        [self.SpawnWinterCrown] = self3.ON,
        [self.PassiveWeatherEffectsEnabled] = self3.ON,
        [self.WeatherEventsEnabled] = self3.ON,
        [self.BedBreaking] = self3.ON,
        [self.BlockBreaking] = self3.ON,
        [self.BlockPlacing] = self3.ON,
        [self.BypassPlacementLimits] = self3.OFF,
        [self.IgnoreBuildRestrictedRegions] = self3.OFF,
        [self.MapBorderDamage] = self3.ON,
        [self.Emotes] = self3.ON
    },
    disabledKits = {},
    disabledItems = {}
}
local t13 = {}
local self4 = setmetatable({}, {
    __index = t13
})

self4.HOST_PANEL = "host_panel"
t13.host_panel = "HOST_PANEL"
self4.COMMAND = "command"
t13.command = "COMMAND"
self4.SCRIPT = "script"
t13.script = "SCRIPT"

return {
    HostPanelToggle = self,
    HostPanelDropdown = self2,
    HostPanelDropdownMeta = t7,
    HostPanelToggleValue = self3,
    starterHostPanelSettings = t12,
    AuditTag = self4
}
