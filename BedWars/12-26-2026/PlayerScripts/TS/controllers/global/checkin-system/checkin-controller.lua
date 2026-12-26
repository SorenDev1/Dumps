-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 11
        return "CheckinController"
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
    p1.Name = "CheckinController"
end

function self.KnitStart(p2) -- line: 25
    -- upvalues: KnitController (copy), ClientStore (copy), default (copy)
    KnitController.KnitStart(p2)
    default.Client:Get("SendCheckInData"):Connect(function(p3) -- line: 27
        -- upvalues: ClientStore (copy)
        ClientStore:dispatch({
            type = "LobbySetCheckInData",
            system = p3.system,
            data = p3.profileData
        })
    end)
end

function self.recordCheckIn(_, p5) -- line: 35
    -- upvalues: ClientStore (copy), default (copy)
    print("[CheckinController] Recording check-in for system:")

    local v3 = default.Client:Get("RecordCheckIn"):CallServerAsync(p5):andThen(function(p6) -- line: 38
        return p6 ~= nil and p6
    end)

    v3:andThen(function(p7) -- line: 47
        -- upvalues: p5 (copy), ClientStore (copy)
        if not p7 then
            return nil
        end

        ClientStore:dispatch({
            type = "LobbyRecordCheckIn",
            system = p5
        })
    end)

    return v3
end

function self.requestCheckInData(_, p9) -- line: 59
    -- upvalues: ClientStore (copy), default (copy)
    local v4 = default.Client:WaitFor("RequestCheckInData"):andThen(function(p10) -- line: 61
        -- upvalues: p9 (copy)
        return p10:CallServerAsync(p9)
    end)

    v4:andThen(function(p11) -- line: 66
        -- upvalues: p9 (copy), ClientStore (copy)
        if not p11 then
            return nil
        end

        ClientStore:dispatch({
            type = "LobbySetCheckInData",
            system = p9,
            data = p11
        })
    end)

    return v4
end

KnitClient.CreateController(self.new())

return nil
