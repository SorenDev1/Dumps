-- https://lua.expert

local out = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "net", "out")

return {
    Halloween2025Remotes = out.Definitions.Namespace({
        ExperienceGained = out.Definitions.ServerToClientEvent(),
        PlayerSelectKit = out.Definitions.ClientToServerEvent(),
        PlayerLevelUp = out.Definitions.ServerToClientEvent(),
        RequestSkillUpgrade = out.Definitions.ClientToServerEvent(),
        GiveSkillUpgrade = out.Definitions.ServerToClientEvent(),
        SpeedRegistered = out.Definitions.ServerToClientEvent(),
        ShowInitialKitSelection = out.Definitions.ServerToClientEvent(),
        EnteredBossFight = out.Definitions.ServerToClientEvent(),
        Stage1StartExitCutscene = out.Definitions.ServerToClientEvent(),
        HalloweenEntitySpawned = out.Definitions.ServerToClientEvent(),
        NazarEntityPunched = out.Definitions.ServerToClientEvent(),
        SilasEnemyHexed = out.Definitions.ServerToClientEvent(),
        SilasAllyBuffed = out.Definitions.ServerToClientEvent(),
        SilasHexActivate = out.Definitions.ServerToClientEvent(),
        SilasBuffActivate = out.Definitions.ServerToClientEvent(),
        CrystalBroken = out.Definitions.ServerToClientEvent(),
        CrystalTurnedIn = out.Definitions.ServerToClientEvent(),
        SkeletonBossGasCloudCurse = out.Definitions.ServerToClientEvent(),
        SkeletonBossAction = out.Definitions.ServerToClientEvent(),
        HitBoneObstacle = out.Definitions.ClientToServerEvent()
    })
}
