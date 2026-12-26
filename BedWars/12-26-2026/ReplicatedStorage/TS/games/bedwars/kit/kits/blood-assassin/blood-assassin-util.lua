-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local BloodUpgradeMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "blood-assassin", "blood-upgrade-meta").BloodUpgradeMeta
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 8
        return "BloodAssassinUtil"
    end
})

self.__index = self

function self.new(...) -- line: 13
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 17
end

function self.getDefaultAssassinUpgradeInfo(_) -- line: 19
    -- upvalues: v1 (copy), BloodUpgradeMeta (copy)
    local t4 = {}

    for _, v4 in v1.entries(BloodUpgradeMeta) do
        local v5 = v4[1]
        local initialValue = v4[2].initialValue

        if initialValue == nil then
            initialValue = 0
        end

        t4[v5] = initialValue
    end

    return t4
end

self.ABANDON_TIME_SEC = 60

local t5 = {}
local self2 = setmetatable({}, {
    __index = t5
})

self2.PLAYER_SELECTED_CONTRACT = 0
t5[0] = "PLAYER_SELECTED_CONTRACT"
self2.PLAYER_ABANDON_CONTRACT = 1
t5[1] = "PLAYER_ABANDON_CONTRACT"
self2.CONTRACT_SUCCESS = 2
t5[2] = "CONTRACT_SUCCESS"
self2.CONTRACT_TARGET_UNAVAILABLE = 3
t5[3] = "CONTRACT_TARGET_UNAVAILABLE"
self2.CONTRACT_TIMEOUT = 4
t5[4] = "CONTRACT_TIMEOUT"

return {
    BloodAssassinUtil = self,
    ContractChangeReason = self2
}
