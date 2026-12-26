-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local preloadImages = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").preloadImages
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local RankMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-meta").RankMeta
local RankUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-util").RankUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local MatchEndScreenController = RuntimeLib.import(script, script.Parent.Parent.Parent, "match-end-screen-controller").MatchEndScreenController
local ProvisionalProgressBarApp = RuntimeLib.import(script, script.Parent, "ui", "provisional-progress-bar-app").ProvisionalProgressBarApp
local RankedProgressBarApp = RuntimeLib.import(script, script.Parent, "ui", "ranked-progress-bar-app").RankedProgressBarApp
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "RankedScreenController"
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
    MatchEndScreenController.constructor(p1, 3)
    p1.Name = "RankedScreenController"
end

function self.KnitStart(p2) -- line: 31
    -- upvalues: default (copy), MatchEndScreenController (copy)
    MatchEndScreenController.KnitStart(p2)
    default.Client:OnEvent("MatchRankReport", function(p3) -- line: 34
        -- upvalues: p2 (copy)
        p2.rankChangeDto = p3.rankChange
    end)
end

function self.renderScreen(p4) -- line: 38
    -- upvalues: Flamework (copy), KnitClient (copy), RankUtil (copy), ProvisionalProgressBarApp (copy), RankedProgressBarApp (copy)
    if not p4.rankChangeDto then
        KnitClient.Controllers.MatchEndController:skipCurrDisplay()

        return nil
    end

    if p4.rankChangeDto.matchesPlayed < RankUtil.NUM_PROVISIONAL_MATCHES then
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
            appId = "MatchEndProvisionalProgression",
            app = ProvisionalProgressBarApp
        }, {
            RankedMatchesPlayed = p4.rankChangeDto.matchesPlayed
        })
    else
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
            appId = "MatchEndRankedProgression",
            app = RankedProgressBarApp
        }, {
            RankChangeData = p4.rankChangeDto
        })
    end
end

function self.unmountScreen(_) -- line: 59
    -- upvalues: Flamework (copy)
    if Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):isAppOpen("MatchEndRankedProgression") then
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("MatchEndRankedProgression")
    end

    if Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):isAppOpen("MatchEndProvisionalProgression") then
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("MatchEndProvisionalProgression")
    end
end

function self.preRenderRankDivisionIcons(_, p7) -- line: 67
    -- upvalues: preloadImages (copy), BedwarsImageId (copy), RankMeta (copy)
    local function v3(p8, p9) -- line: 70
        -- upvalues: RankMeta (copy)
        local t4 = {}
        local v4 = #t4
        local v5 = #p8

        table.move(p8, 1, v5, v4 + 1, t4)
        t4[v4 + v5 + 1] = RankMeta[p9].image

        return t4
    end

    local t5 = {}

    for i = 1, #p7 do
        local v6 = p7[i]
        local _ = i - 1
        local t6 = {}
        local v7 = #t6
        local v8 = #t5

        table.move(t5, 1, v8, v7 + 1, t6)
        t5 = t6
        t6[v7 + v8 + 1] = RankMeta[v6].image
    end

    if p7[1] ~= p7[2] then
        table.insert(t5, BedwarsImageId.SHINING_SPINNER)
    end

    preloadImages(t5)
end

KnitClient.CreateController(self.new())

return nil
