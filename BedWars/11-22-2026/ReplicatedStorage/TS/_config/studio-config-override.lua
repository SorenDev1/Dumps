-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local LogLevel = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").LogLevel
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local ItemSkinType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "item-skin", "item-skin-types").ItemSkinType
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local BedBreakEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "bed-break-effect", "bed-break-effect-type").BedBreakEffectType
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local KillEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "kill-effect", "kill-effect-type").KillEffectType
local LobbyGadgetType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "lobby-gadget", "lobby-gadget-type").LobbyGadgetType
local WinEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "win-effect", "win-effect-type").WinEffectType
local ConfigType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "_config", "config-type").ConfigType
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin

return {
    StudioQueueType = QueueType.BEDWARS_TO4,
    StudioStarterItems = {
        [ItemType.WOOL_BLUE] = 9999
    },
    StudioConfig = {
        [ConfigType.ForceLobbyServer] = true,
        [ConfigType.ForceGameServer] = false,
        [ConfigType.ForceAfkServer] = false,
        [ConfigType.Kit] = BedwarsKit.GUN_BLADE,
        [ConfigType.KitSkin] = BedwarsKitSkin.GUN_BLADE_HALLOWEEN,
        [ConfigType.UseKitSkinCharModel] = true,
        [ConfigType.StudioKitOverrides] = {},
        [ConfigType.EmoteType] = {
            EmoteType.CHAINSAW
        },
        [ConfigType.KillEffectType] = KillEffectType.BEE_STING,
        [ConfigType.WinEffectType] = WinEffectType.NONE,
        [ConfigType.BreakBedEffect] = BedBreakEffectType.POP,
        [ConfigType.BedSkin] = ItemSkinType.BED_LANTERNS_LAST_REST,
        [ConfigType.LobbyGadgetType] = LobbyGadgetType.CHICKEN,
        [ConfigType.ArmorTrimType] = nil,
        [ConfigType.ArmorTrimColor] = nil,
        [ConfigType.ArmorTrimLevel] = nil,
        [ConfigType.ArmorTrimEffect] = nil,
        [ConfigType.ForceCustomMatch] = false,
        [ConfigType.DisablePlacementLimits] = false,
        [ConfigType.LoadMap] = "",
        [ConfigType.LoadCustomMapSaveCode] = "",
        [ConfigType.DisablePermissions] = false,
        [ConfigType.DisableOwningAllKits] = false,
        [ConfigType.DisablePregameVoting] = true,
        [ConfigType.DisableBattlePassTimeCheck] = false,
        [ConfigType.SimulateLateJoin] = false,
        [ConfigType.SimulateFinalKill] = false,
        [ConfigType.DisablePlayerProfileSaving] = false,
        [ConfigType.SimulateRankPromotion] = false,
        [ConfigType.DisableBackgroundMusic] = true,
        [ConfigType.DisableClanWars] = false,
        [ConfigType.SimulateDummyClan] = false,
        [ConfigType.DisableBedPlating] = false,
        [ConfigType.DisableStudioStarterItemSkins] = false,
        [ConfigType.LogLevel] = LogLevel.Debugging
    }
}
