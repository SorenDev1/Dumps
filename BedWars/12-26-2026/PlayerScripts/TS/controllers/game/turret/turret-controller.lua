-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players = services.CollectionService, services.Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "TurretController"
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
    p1.Name = "TurretController"
end

function self.KnitStart(p2) -- line: 27
    -- upvalues: CollectionService (copy), KnitController (copy), ClientStore (copy)
    KnitController.KnitStart(p2)
    CollectionService:GetInstanceRemovedSignal("Turret"):Connect(function(p3) -- line: 30
        -- upvalues: ClientStore (copy)
        if ClientStore:getState().Game.selectedTurret ~= p3 then
            return nil
        end

        ClientStore:dispatch({
            type = "SetSpectatedTurret",
            selectedTurret = nil
        })
    end)
end

function self.getNextTurret(p4, p5) -- line: 40
    -- upvalues: ClientStore (copy)
    local v3 = p4:getTurrets(p5)
    local selectedTurret = ClientStore:getState().Game.selectedTurret

    if selectedTurret == nil then
        return v3[1]
    end

    local v4 = (table.find(v3, selectedTurret) or 0) - 1

    if v4 == -1 then
        v4 = 0
    end

    local v5 = v3[v4 + 1 + 1]

    if v5 == nil then
        return v3[1]
    end

    return v5
end

function self.getBackTurret(p6, p7) -- line: 57
    -- upvalues: ClientStore (copy)
    local v6 = p6:getTurrets(p7)
    local selectedTurret = ClientStore:getState().Game.selectedTurret

    if selectedTurret == nil then
        return v6[1]
    end

    local v7 = v6[(table.find(v6, selectedTurret) or 0) - 1 - 1 + 1]

    if v7 == nil then
        return v6[#v6 - 1 + 1]
    end

    return v7
end

function self.getTurrets(_, p9) -- line: 71
    -- upvalues: CollectionService (copy), Players (copy)
    local Tagged = CollectionService:GetTagged(p9)

    local function v8(p10) -- line: 73
        -- upvalues: Players (copy)
        return p10:GetAttribute("PlacedByUserId") == Players.LocalPlayer.UserId
    end

    local t4 = {}
    local n1 = 0

    for v9, v10 in Tagged do
        local _ = v9 - 1

        if v10:GetAttribute("PlacedByUserId") == Players.LocalPlayer.UserId == true then
            n1 += 1
            t4[n1] = v10
        end
    end

    return t4
end

KnitClient.CreateController(self.new())

return nil
