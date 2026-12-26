-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local signal = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "signal")
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local PlayerLevelUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player-level", "player-level-util").PlayerLevelUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "PlayerLevelController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 20
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 24
    -- upvalues: signal (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "PlayerLevelController"
    p1.playerLevel = nil
    p1.playerLevelTotalExperience = nil
    p1.playerLevelUpdateSignal = signal.new()
    p1.matchXpGained = nil
    p1.xpFinalizedSignal = signal.new()
end

function self.KnitStart(p2) -- line: 33
    -- upvalues: Flamework (copy), KnitController (copy), ClientStore (copy), default (copy)
    KnitController.KnitStart(p2)
    default.Client:Get("PlayerLevelUpdate"):Connect(function(p3, p4) -- line: 35
        -- upvalues: p2 (copy), ClientStore (copy)
        ClientStore:dispatch({
            type = "BedwarsSetSome",
            data = {
                playerLevel = p3,
                playerLevelTotalExperience = p4
            }
        })
        p2.playerLevelUpdateSignal:Fire(p3, p4)
        p2.playerLevel = p3
        p2.playerLevelTotalExperience = p4
    end)
    default.Client:WaitFor("PlayerLevelMatchXpFinalize"):andThen(function(p5) -- line: 49
        -- upvalues: p2 (copy), Flamework (copy), ClientStore (copy)
        p5:Connect(function(p6) -- line: 50
            -- upvalues: p2 (copy), Flamework (copy), ClientStore (copy)
            p2.matchXpGained = p6.matchXpGained
            p2.xpFinalizedSignal:Fire(p6.matchXpGained)

            local v3 = Flamework.resolveDependency("@easy-games/lobby:client/controllers/lobby-client-controller@LobbyClientController"):getQueueMeta(ClientStore:getState().Game.queueType)
            local t4 = {}
            local playerLevelTotalExperience = p2.playerLevelTotalExperience

            if playerLevelTotalExperience == nil then
                playerLevelTotalExperience = 0
            end

            local t5 = {
                startingExperience = playerLevelTotalExperience - p6.matchXpGained,
                totalExperienceEarned = p6.matchXpGained
            }

            t5.reasons = p6.reasons
            t4.matchExperienceEarned = t5
            t4.reachedDailyCap = p6.reachedDailyCap

            if v3.rankCategory then
            end
        end)
    end)
end

function self.getPlayerLevel(p7) -- line: 74
    return p7.playerLevel
end

function self.getPlayerLevelTotalExperience(p8) -- line: 77
    return p8.playerLevelTotalExperience
end

function self.waitForPlayerLevel(p9) -- line: 80
    local playerLevel = p9.playerLevel

    if playerLevel ~= 0 and playerLevel == playerLevel and playerLevel then
        return p9.playerLevel
    end

    return (p9.playerLevelUpdateSignal:Wait())
end

function self.waitForPlayerLevelTotalExperience(p10) -- line: 88
    local playerLevelTotalExperience = p10.playerLevelTotalExperience

    if playerLevelTotalExperience ~= 0 and playerLevelTotalExperience == playerLevelTotalExperience and playerLevelTotalExperience then
        return p10.playerLevelTotalExperience
    end

    return (select(2, p10.playerLevelUpdateSignal:Wait()))
end

function self.waitForTotalMatchXpGained(p11) -- line: 96
    local matchXpGained = p11.matchXpGained

    if matchXpGained ~= 0 and matchXpGained == matchXpGained and matchXpGained then
        return p11.matchXpGained
    end

    return (p11.xpFinalizedSignal:Wait())
end

function self.isBeginner(p12) -- line: 104
    -- upvalues: PlayerLevelUtil (copy)
    return p12:waitForPlayerLevel() < PlayerLevelUtil.BEGINNER_LEVEL
end

KnitClient.CreateController(self.new())

return nil
