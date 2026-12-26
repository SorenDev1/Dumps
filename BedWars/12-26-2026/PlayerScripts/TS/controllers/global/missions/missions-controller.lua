-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 11
        return "MissionsController"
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
    p1.Name = "MissionsController"
end

function self.KnitStart(p2) -- line: 25
    -- upvalues: KnitController (copy), ClientStore (copy), default (copy)
    KnitController.KnitStart(p2)
    default.Client:OnEvent("SetAllMissionData", function(p3) -- line: 28
        -- upvalues: p2 (copy), ClientStore (copy)
        p2.missionData = p3.missionData
        ClientStore:dispatch({
            type = "LobbySetMissionsData",
            missionsData = p3.missionData
        })
    end)
    default.Client:OnEvent("UpdateMissionProgress", function(p4) -- line: 35
        -- upvalues: p2 (copy), ClientStore (copy)
        local missionData = p2.missionData

        if missionData ~= nil then
            missionData.progress[p4.missionId] = p4.progress
        end

        local nextStage = p4.nextStage

        if nextStage ~= 0 and nextStage == nextStage and nextStage then
            local missionData = p2.missionData

            if missionData ~= nil then
                missionData.stages[p4.missionId] = p4.nextStage
            end
        end

        if p2.missionData then
            ClientStore:dispatch({
                type = "LobbySetMissionsData",
                missionsData = p2.missionData
            })
        end
    end)
end

function self.getMissionData(p5) -- line: 61
    -- upvalues: RuntimeLib (copy), ClientStore (copy), default (copy)
    local missionData = p5.missionData

    if missionData then
        return RuntimeLib.Promise.new(function(p6) -- line: 64
            -- upvalues: missionData (copy)
            p6(missionData)
        end)
    end

    local v3 = default.Client:Get("LoadMissionData"):CallServerAsync()

    v3:andThen(function(p7) -- line: 69
        -- upvalues: p5 (copy), ClientStore (copy)
        if not p7 then
            return nil
        end

        ClientStore:dispatch({
            type = "LobbySetMissionsData",
            missionsData = p7
        })
        p5.missionData = p7
    end)

    return v3
end

KnitClient.CreateController(self.new())

return nil
