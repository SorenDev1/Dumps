-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local WatchCollectionTag = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players = services.CollectionService, services.Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "util", "get-team-for-block").default
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local decodeTeamDoorTeamId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "team-door-data").decodeTeamDoorTeamId
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "TeamDoorController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 23
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 27
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "TeamDoorController"
    p1.teamDoorMaids = {}
end

function self.KnitStart(p2) -- line: 32
    -- upvalues: WatchCollectionTag (copy), Maid (copy), CollectionService (copy), Players (copy), KnitController (copy), ClientStore (copy)
    KnitController.KnitStart(p2)
    WatchCollectionTag("TeamDoor", function(p3) -- line: 34
        -- upvalues: p2 (copy), Maid (copy), CollectionService (copy)
        if not (p3:IsA("BasePart") and p3:IsDescendantOf(game) and CollectionService:HasTag(p3, "TeamDoor")) then
            return nil
        end

        p2:cleanupTeamDoor(p3)

        local v3 = Maid.new()

        p2.teamDoorMaids[p3] = v3
        v3:GiveTask(p3:GetAttributeChangedSignal("Data"):Connect(function() -- line: 42
            -- upvalues: p3 (copy), p2 (copy)
            return p2:updateTeamDoor(p3)
        end))
        v3:GiveTask(p3:GetAttributeChangedSignal("PlacedByUserId"):Connect(function() -- line: 45
            -- upvalues: p3 (copy), p2 (copy)
            return p2:updateTeamDoor(p3)
        end))
        p2:updateTeamDoor(p3)
    end)
    CollectionService:GetInstanceRemovedSignal("TeamDoor"):Connect(function(p4) -- line: 50
        -- upvalues: p2 (copy)
        if p4:IsA("BasePart") then
            p2:cleanupTeamDoor(p4)
        end
    end)
    ClientStore.changed:connect(function(p5, p6) -- line: 55
        -- upvalues: p2 (copy)
        if p5.Game.teams ~= p6.Game.teams then
            p2:updateAllTeamDoors()
        end
    end)
    Players.LocalPlayer:GetAttributeChangedSignal("Team"):Connect(function() -- line: 60
        -- upvalues: p2 (copy)
        return p2:updateAllTeamDoors()
    end)
end

function self.cleanupTeamDoor(p7, p8) -- line: 64
    local v4 = p7.teamDoorMaids[p8]

    if v4 ~= nil then
        v4:DoCleaning()
    end

    p7.teamDoorMaids[p8] = nil
end

function self.updateAllTeamDoors(p9) -- line: 75
    -- upvalues: CollectionService (copy)
    for _, v5 in CollectionService:GetTagged("TeamDoor") do
        if v5:IsA("BasePart") then
            p9:updateTeamDoor(v5)
        end
    end
end

function self.updateTeamDoor(_, p11) -- line: 82
    -- upvalues: Players (copy), default (copy), ClientStore (copy), decodeTeamDoorTeamId (copy)
    local v6 = decodeTeamDoorTeamId(p11:GetAttribute("Data"))
    local v7

    if v6 ~= nil then
        for v8, v9 in ClientStore:getState().Game.teams do
            local _ = v8 - 1

            if v9.id == v6 == true then
                v7 = v9
                break
            end

            v7 = nil
        end
    else
        v7 = default(p11)
    end

    if v7 then
        p11.Color = v7.color
    end

    local Team = Players.LocalPlayer:GetAttribute("Team")

    if v7 ~= nil then
        p11.CanCollide = v7.id ~= Team
    else
        p11.CanCollide = true
    end
end

KnitClient.CreateController(self.new())

return nil
