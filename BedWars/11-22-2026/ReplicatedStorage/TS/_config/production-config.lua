-- https://lua.expert

local ConfigType = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "_config", "config-type").ConfigType

return {
    ProductionConfig = {
        [ConfigType.ForceLobbyServer] = false,
        [ConfigType.ForceGameServer] = false,
        [ConfigType.ForceAfkServer] = false,
        [ConfigType.LoadMap] = "",
        [ConfigType.Kit] = nil,
        [ConfigType.StudioKitOverrides] = nil,
        [ConfigType.KitSkin] = nil,
        [ConfigType.UseKitSkinCharModel] = nil,
        [ConfigType.LobbyGadgetType] = nil,
        [ConfigType.EmoteType] = nil,
        [ConfigType.KillEffectType] = nil,
        [ConfigType.WinEffectType] = nil,
        [ConfigType.BreakBedEffect] = nil,
        [ConfigType.BedSkin] = nil,
        [ConfigType.ArmorTrimType] = nil,
        [ConfigType.ArmorTrimColor] = nil,
        [ConfigType.ArmorTrimLevel] = nil,
        [ConfigType.ArmorTrimEffect] = nil,
        [ConfigType.LuckyBlock] = nil,
        [ConfigType.ForceCustomMatch] = false,
        [ConfigType.LoadCustomMapSaveCode] = "",
        [ConfigType.LoadPublishedMapCode] = "",
        [ConfigType.DisablePlacementLimits] = false,
        [ConfigType.DisablePermissions] = false,
        [ConfigType.DisableOwningAllKits] = nil,
        [ConfigType.DisableBattlePassTimeCheck] = false,
        [ConfigType.SimulateLateJoin] = false,
        [ConfigType.SimulateFinalKill] = false,
        [ConfigType.DisablePlayerProfileSaving] = false,
        [ConfigType.SimulateRankPromotion] = false,
        [ConfigType.SimulateRankedMatch] = false,
        [ConfigType.DisableBackgroundMusic] = false,
        [ConfigType.DisableClanWars] = false,
        [ConfigType.SimulateDummyClan] = false,
        [ConfigType.DisableTournaments] = false,
        [ConfigType.DisableBedPlating] = false,
        [ConfigType.DisablePregameVoting] = false,
        [ConfigType.DisableStudioStarterItemSkins] = false,
        [ConfigType.SimulateMatchCancelled] = false,
        [ConfigType.TerminalFallSpeed] = 150,
        [ConfigType.LogLevel] = nil
    }
}
