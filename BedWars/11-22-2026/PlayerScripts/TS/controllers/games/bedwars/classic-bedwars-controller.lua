-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local WatchCharacter = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCharacter
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local OGNameTag = RuntimeLib.import(script, script.Parent, "og", "og-nametag").OGNameTag
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "ClassicBedwarsController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 23
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 27
    -- upvalues: GameKnitController (copy), GameType (copy)
    GameKnitController.constructor(p1, { GameType.BEDWARS })
    p1.Name = "ClassicBedwarsController"
    p1.forceRescaleMaid = {}
end

function self.KnitStart(p2) -- line: 32
    -- upvalues: WatchCharacter (copy), KnitClient (copy), KnitClient2 (copy), GameKnitController (copy), EntityUtil (copy), QueueType (copy)
    GameKnitController.KnitStart(p2)
    WatchCharacter(function(p3, p4) -- line: 35
        -- upvalues: p2 (copy), KnitClient2 (copy), EntityUtil (copy), QueueType (copy)
        if KnitClient2.Controllers.MatchController:getQueueTypeAsync():expect() ~= QueueType.BEDWARS_OG_TO4 then
            return nil
        end

        local v3 = EntityUtil:getEntity(p3)

        if v3 then
            v3:hideNametag()
            p2:attachOGNametag(p4)
        end
    end)
    KnitClient2.Controllers.MatchController:getQueueTypeAsync():andThen(function(p5) -- line: 46
        -- upvalues: KnitClient (copy), QueueType (copy)
        if p5 == QueueType.BEDWARS_OG_TO4 then
            KnitClient.Controllers.BedHealthDisplayController:disableBedHealthBillboards()
            KnitClient.Controllers.BedHealthDisplayController:removeBedHealthBillboards()
        end
    end)
end

function self.attachOGNametag(_, p7) -- line: 54
    -- upvalues: src2 (copy), EntityUtil (copy), OGNameTag (copy)
    local v4 = EntityUtil:getEntity(p7)

    if v4 ~= nil then
        v4 = v4:getInstance()
    end

    if not v4 then
        return nil
    end

    task.spawn(function() -- line: 63
        -- upvalues: p7 (copy), v4 (ref), src2 (copy), OGNameTag (copy)
        src2.mount(src2.createElement(OGNameTag, {
            EntityInstance = v4
        }), p7:WaitForChild("Head", 3))
    end)
end

KnitClient.CreateController(self.new())

return nil
