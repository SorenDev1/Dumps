-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local KitContractRewards = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "kit-contract", "kit-contract-rewards").KitContractRewards
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local MatchEndScreenController = RuntimeLib.import(script, script.Parent.Parent.Parent, "match-end-screen-controller").MatchEndScreenController
local MatchEndProgressWrapper = RuntimeLib.import(script, script.Parent, "ui", "match-end-progress").MatchEndProgressWrapper
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "ProgressScreenController"
    end,
    __index = MatchEndScreenController
})

self.__index = self

function self.new(...) -- line: 23
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 27
    -- upvalues: MatchEndScreenController (copy)
    MatchEndScreenController.constructor(p1, 5)
    p1.Name = "ProgressScreenController"
    p1.matchEndMissionProgressData = {}
end

function self.KnitStart(p2) -- line: 32
    -- upvalues: KnitClient2 (copy), BedwarsKit (copy), KitContractRewards (copy), default (copy), MatchEndScreenController (copy)
    MatchEndScreenController.KnitStart(p2)
    default.Client:GetNamespace("BattlePass"):OnEvent("MatchExperienceEarned", function(p3) -- line: 35
        -- upvalues: p2 (copy)
        p2.battlePassMatchExperienceEarned = p3.matchExperienceEarned
    end)
    default.Client:OnEvent("ClanContributionProcessed", function(p4) -- line: 39
        -- upvalues: p2 (copy)
        p2.clanContributionEarned = p4.amount
    end)
    default.Client:OnEvent("BedCoinsProcessed", function(p5) -- line: 43
        -- upvalues: p2 (copy)
        p2.bedCoinsEarnedDto = p5.earned
    end)
    default.Client:OnEvent("PlayerLevelMatchXpFinalize", function(p6) -- line: 47
        -- upvalues: p2 (copy), KnitClient2 (copy)
        local v3 = KnitClient2.Controllers.PlayerLevelController:getPlayerLevelTotalExperience()

        if v3 == 0 or v3 ~= v3 or not v3 then
            return nil
        end

        p2.playerMatchExperienceEarned = {
            startingExperience = v3,
            totalExperienceEarned = p6.matchXpGained,
            reasons = p6.reasons
        }
    end)
    default.Client:OnEvent("MatchEndMissionProgressEvent", function(p7) -- line: 59
        -- upvalues: p2 (copy)
        p2.matchEndMissionProgressData = p7.progressedMissions
    end)
    default.Client:OnEvent("ArmorTrimXpFinalized", function(p8) -- line: 63
        -- upvalues: p2 (copy)
        p2.armorTrimXpEarned = {
            kit = p8.kit,
            equipped = p8.equipped,
            xpEarned = p8.xpEarned
        }
    end)
    default.Client:OnEvent("KitStatsFinalized", function(p9) -- line: 71
        -- upvalues: p2 (copy), BedwarsKit (copy), KitContractRewards (copy)
        local v4 = if p9.kit == BedwarsKit.NONE then nil else KitContractRewards[p9.kit]

        if v4 == nil or v4.disabled then
            return nil
        end

        p2.kitStatsDelta = p9.statsDelta
        p2.equippedKit = p9.kit
    end)
end

function self.renderScreen(p10) -- line: 81
    -- upvalues: CreateRoduxApp (copy), MatchEndProgressWrapper (copy)
    if not p10.matchEndEvent then
        return nil
    end

    if not p10.tree then
        p10.tree = CreateRoduxApp("MatchEndProgress", MatchEndProgressWrapper, {
            PlayerMatchExperienceEarned = p10.playerMatchExperienceEarned,
            BattlePassMatchExperienceEarned = p10.battlePassMatchExperienceEarned,
            WinningTeamId = p10.matchEndEvent.winningTeamId,
            RankChangeData = p10.rankChangeDto,
            BedCoinsEarned = p10.bedCoinsEarnedDto,
            ClanContributionEarned = p10.clanContributionEarned,
            MissionProgress = p10.matchEndMissionProgressData,
            ArmorTrimXpEarned = p10.armorTrimXpEarned,
            KitStatsDelta = p10.kitStatsDelta,
            EquippedKit = p10.equippedKit
        })
    end
end

function self.unmountScreen(p11) -- line: 100
    -- upvalues: src2 (copy)
    if p11.tree then
        src2.unmount(p11.tree)
        p11.tree = nil
    end
end

KnitClient.CreateController(self.new())

return nil
