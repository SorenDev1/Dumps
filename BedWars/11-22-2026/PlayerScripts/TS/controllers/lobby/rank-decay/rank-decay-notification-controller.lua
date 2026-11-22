-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local RankMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-meta").RankMeta
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "RankDecayNotificationController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 19
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 23
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "RankDecayNotificationController"
end

function self.KnitStart(p2) -- line: 27
    -- upvalues: KnitController (copy), RankMeta (copy), default (copy)
    KnitController.KnitStart(p2)
    default.Client:Get("RankDecayWarning"):Connect(function(p3) -- line: 29
        -- upvalues: p2 (copy), RankMeta (copy)
        local name = RankMeta[p3.rankDivision].name

        p2:showNotification("Rank decay warning", "You will start decaying in " .. (if p3.daysUntilDecay == 1 then "1 day" else tostring(p3.daysUntilDecay) .. " days") .. ". Play a ranked match to keep " .. name .. ".", Color3.fromRGB(255, 196, 79), p3.rankDivision)
    end)
    default.Client:Get("RankDecayApplied"):Connect(function(p4) -- line: 34
        -- upvalues: p2 (copy), RankMeta (copy)
        local name = RankMeta[p4.newDivision].name
        local name2 = RankMeta[p4.oldDivision].name

        p2:showNotification("Rank decay applied", "-" .. tostring(p4.decayAmount) .. " RP. New rank: " .. name .. " " .. tostring(p4.newRankPoints % 100) .. "RP from " .. name2 .. " " .. tostring(p4.oldRankPoints % 100) .. "RP.", Color3.fromRGB(255, 84, 84), p4.newDivision)
    end)
end

function self.showNotification(_, p6, p7, p8, p9, p10) -- line: 40
    -- upvalues: Flamework (copy), BedwarsAppIds (copy), default (copy)
    local v8 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController")

    if v8:isAppOpen(BedwarsAppIds.RANK_DECAY_NOTIFICATION_APP) then
        v8:closeApp(BedwarsAppIds.RANK_DECAY_NOTIFICATION_APP)
    end

    v8:openApp(BedwarsAppIds.RANK_DECAY_NOTIFICATION_APP, {
        title = p6,
        body = p7,
        accentColor = p8,
        durationSeconds = p10,
        rankDivision = p9,
        onClose = function() -- onClose | line: 51
            -- upvalues: default (copy)
            return default.Client:Get("RankDecayNotificationClosed"):SendToServer()
        end
    })
end

KnitClient.CreateController(self.new())

return nil
