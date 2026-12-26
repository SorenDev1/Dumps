-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local MatchEndScreenController = RuntimeLib.import(script, script.Parent.Parent.Parent, "match-end-screen-controller").MatchEndScreenController
local MatchEndSummaryAppWrapper = RuntimeLib.import(script, script.Parent, "match-end-summary").MatchEndSummaryAppWrapper
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "SummaryScreenController"
    end,
    __index = MatchEndScreenController
})

self.__index = self

function self.new(...) -- line: 20
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 24
    -- upvalues: MatchEndScreenController (copy)
    MatchEndScreenController.constructor(p1, 7)
    p1.Name = "SummaryScreenController"
    p1.matchEndMissionProgressData = {}
end

function self.KnitStart(p2) -- line: 29
    -- upvalues: KnitClient2 (copy), default (copy), MatchEndScreenController (copy)
    MatchEndScreenController.KnitStart(p2)
    default.Client:OnEvent("MatchEndEvent", function(_) -- line: 32
        -- upvalues: p2 (copy), default (copy)
        p2.trackedStats = default.Client:Get("GetMatchStats"):CallServer()
    end)
    default.Client:GetNamespace("BattlePass"):OnEvent("MatchExperienceEarned", function(p4) -- line: 36
        -- upvalues: p2 (copy)
        p2.battlePassMatchExperienceEarned = p4.matchExperienceEarned
    end)
    default.Client:OnEvent("PlayerLevelMatchXpFinalize", function(p5) -- line: 40
        -- upvalues: p2 (copy), KnitClient2 (copy)
        local v3 = KnitClient2.Controllers.PlayerLevelController:getPlayerLevelTotalExperience()

        if v3 == 0 or v3 ~= v3 or not v3 then
            return nil
        end

        p2.playerMatchExperienceEarned = {
            startingExperience = v3,
            totalExperienceEarned = p5.matchXpGained,
            reasons = p5.reasons
        }
    end)
    default.Client:OnEvent("ClanContributionProcessed", function(p6) -- line: 52
        -- upvalues: p2 (copy)
        p2.clanContributionEarned = p6.amount
    end)
    default.Client:OnEvent("BedCoinsProcessed", function(p7) -- line: 56
        -- upvalues: p2 (copy)
        p2.bedCoinsEarnedDto = p7.earned
    end)
    default.Client:OnEvent("MatchEndMissionProgressEvent", function(p8) -- line: 60
        -- upvalues: p2 (copy)
        p2.matchEndMissionProgressData = p8.progressedMissions
    end)
    default.Client:OnEvent("PostGameStatCardsGenerated", function(p9) -- line: 64
        -- upvalues: p2 (copy)
        p2.statCardsEvent = p9
    end)
    default.Client:OnEvent("ArmorTrimXpFinalized", function(p10) -- line: 68
        -- upvalues: p2 (copy)
        p2.armorTrimXpEarned = {
            kit = p10.kit,
            equipped = p10.equipped,
            xpEarned = p10.xpEarned
        }
    end)
    default.Client:OnEvent("KitStatsFinalized", function(p11) -- line: 76
        -- upvalues: p2 (copy)
        p2.kitStatsDelta = p11.statsDelta
        p2.equippedKit = p11.kit
    end)
end

function self.renderScreen(p12) -- line: 81
    -- upvalues: CreateRoduxApp (copy), MatchEndSummaryAppWrapper (copy)
    if not p12.matchEndEvent then
        return nil
    end

    if p12.tree then
        return
    end

    local t4 = {
        PlayerMatchExperienceEarned = p12.playerMatchExperienceEarned,
        BattlePassMatchExperienceEarned = p12.battlePassMatchExperienceEarned,
        WinningTeamId = p12.matchEndEvent.winningTeamId,
        RankChangeData = p12.rankChangeDto,
        BedCoinsEarned = p12.bedCoinsEarnedDto,
        ClanContributionEarned = p12.clanContributionEarned,
        MissionProgress = p12.matchEndMissionProgressData,
        TrackedStats = p12.trackedStats,
        PreviousLeaderboardPosition = p12.matchEndEvent.previousLeaderboardPosition,
        NewLeaderboardPosition = p12.matchEndEvent.newLeaderboardPosition
    }
    local statCardsEvent = p12.statCardsEvent

    t4.PlayerHighlights = if statCardsEvent ~= nil then statCardsEvent.cards else statCardsEvent
    t4.ArmorTrimXpEarned = p12.armorTrimXpEarned
    t4.KitStatsDelta = p12.kitStatsDelta
    t4.EquippedKit = p12.equippedKit
    p12.tree = CreateRoduxApp("MatchEndSummary", MatchEndSummaryAppWrapper, t4)
end

function self.unmountScreen(_) -- line: 110
end

KnitClient.CreateController(self.new())

return nil
