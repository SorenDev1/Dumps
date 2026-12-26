-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, Promise = src.KnitClient, src.Promise
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "UgcController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 19
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 23
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "UgcController"
    p1.cachedOwnedUgcData = false
end

function self.KnitStart(p2) -- line: 28
    -- upvalues: KnitController (copy), ClientStore (copy), default (copy)
    KnitController.KnitStart(p2)
    default.Client:Get("SendOwnedUGC"):Connect(function(p3) -- line: 30
        -- upvalues: p2 (copy), ClientStore (copy)
        ClientStore:dispatch({
            type = "LobbySetOwnedUGC",
            ugc = p3
        })
        p2.cachedOwnedUgcData = true
    end)
end

function self.hasRequestedOwnedUgcData(p4) -- line: 38
    return p4.cachedOwnedUgcData
end

function self.getOwnedUGC(p5, p6) -- line: 41
    -- upvalues: Promise (copy), ClientStore (copy)
    if not p5.cachedOwnedUgcData or p6 then
        return p5:requestOwnedUgcData():andThen(function(p7) -- line: 48
            -- upvalues: ClientStore (copy)
            return p7 or ClientStore:getState().Lobby.ownedUGC
        end)
    end

    return Promise.new(function(p8) -- line: 43
        -- upvalues: ClientStore (copy)
        return p8(ClientStore:getState().Lobby.ownedUGC)
    end)
end

function self.requestOwnedUgcData(p9) -- line: 53
    -- upvalues: ClientStore (copy), default (copy)
    local v3 = default.Client:Get("GetOwnedUGCRequest"):CallServerAsync()

    v3:andThen(function(p10) -- line: 55
        -- upvalues: p9 (copy), ClientStore (copy)
        if not p10 then
            return nil
        end

        ClientStore:dispatch({
            type = "LobbySetOwnedUGC",
            ugc = p10
        })
        p9.cachedOwnedUgcData = true
    end)

    return v3
end

KnitClient.CreateController(self.new())

return nil
