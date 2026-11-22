-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 11
        return "FriendsListController"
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
    p1.Name = "FriendsListController"
end

function self.KnitStart(p2) -- line: 25
    -- upvalues: Flamework (copy), KnitController (copy), ClientStore (copy)
    KnitController.KnitStart(p2)
    ClientStore.changed:connect(function(p3, p4) -- line: 27
        -- upvalues: Flamework (copy)
        if p3.Settings.friendNotifications ~= p4.Settings.friendNotifications then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/friends/easy-friends-controller@EasyFriendsController"):setShowNotifications(p3.Settings.friendNotifications)
        end
    end)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/friends/easy-friends-controller@EasyFriendsController"):startFetchingFriends()
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/friends/easy-friends-controller@EasyFriendsController"):setFetchCooldown(7)
end

KnitClient.CreateController(self.new())

return nil
