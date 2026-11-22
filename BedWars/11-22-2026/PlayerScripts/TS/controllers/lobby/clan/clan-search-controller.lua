-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 11
        return "ClanSearchController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 17
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 21
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "ClanSearchController"
end

function self.KnitStart(p2) -- line: 25
    -- upvalues: KnitController (copy)
    KnitController.KnitStart(p2)
end

function self.searchClan(_, p4) -- line: 28
    -- upvalues: default (copy)
    return default.Client:GetNamespace("Clans"):Get("SearchClans"):CallServerAsync(p4)
end

function self.getRecommenedClans(_) -- line: 31
    -- upvalues: Flamework (copy), default (copy)
    local v3 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/friends/friends-controller@FriendsController"):getFriends()

    if v3 ~= nil then
        local function v4(p6) -- line: 34
            return p6.userId
        end

        local v5 = table.create(#v3)

        for v6, v7 in v3 do
            local _ = v6 - 1

            v5[v6] = v7.userId
        end

        v3 = v5
    end

    if v3 == nil then
        v3 = {}
    end

    return default.Client:GetNamespace("Clans"):Get("GetRecommendedClans"):CallServerAsync({
        friends = v3
    })
end

function self.getRandomClans(_) -- line: 54
    -- upvalues: default (copy)
    return default.Client:GetNamespace("Clans"):Get("GetRandomClans"):CallServerAsync()
end

KnitClient.CreateController(self.new())

return nil
