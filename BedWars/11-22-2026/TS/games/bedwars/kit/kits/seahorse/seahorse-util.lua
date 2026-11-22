-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local RunService, Workspace = services.RunService, services.Workspace
local SeahorseLevel = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "seahorse", "seahorse-level").SeahorseLevel
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "SeahorseUtil"
    end
})

self.__index = self

function self.new(...) -- line: 17
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 21
end

function self.getSeahorseDataObject(_, p3) -- line: 23
    -- upvalues: self (copy)
    local v3 = self:getSeahorseDataFolder()

    if v3 ~= nil then
        v3 = v3:FindFirstChild(p3.Name .. "-Seahorse")
    end

    return v3
end

function self.getSeahorseDataFolder(p4) -- line: 30
    -- upvalues: default (copy), make (copy), RunService (copy), Workspace (copy)
    if not p4.seahorseDataFolder then
        if RunService:IsServer() then
            p4.seahorseDataFolder = make("Folder", {
                Name = "SeahorseData",
                Parent = Workspace
            })
        else
            p4.seahorseDataFolder = Workspace:WaitForChild("SeahorseData", 5)

            if not p4.seahorseDataFolder then
                default.Warn("[SeahorseUtil] Timed out waiting for Workspace.SeahorseData")

                return nil
            end
        end
    end

    return p4.seahorseDataFolder
end

function self.getSeahorseLevelFromStackCount(p5, p6) -- line: 47
    -- upvalues: SeahorseLevel (copy)
    if p6 < p5.levelUpStacksRequired[SeahorseLevel.LEVEL_1] then
        return 0
    end

    if p6 < p5.levelUpStacksRequired[SeahorseLevel.LEVEL_2] then
        return 1
    end

    if p6 < p5.levelUpStacksRequired[SeahorseLevel.LEVEL_3] then
        return 2
    end

    return 3
end

function self.getSeahorseStackCountFromLevel(p7, p8) -- line: 60
    return p7.levelUpStacksRequired[p8]
end

function self.getStacksNeededToLevel(p9, p10) -- line: 63
    -- upvalues: SeahorseLevel (copy)
    local v4 = p9:getSeahorseLevelFromStackCount(p10) + 1
    local v5 = SeahorseLevel[v4]

    if v5 == "" or not v5 then
        return 0
    end

    return p9:getSeahorseStackCountFromLevel(v4) - p10
end

function self.getHitDamage(_, p12) -- line: 72
    return math.pow(p12 / 100, 0.5) * 0.8 + 3
end

function self.getHealAmount(_, p14, p15) -- line: 75
    local v7 = if p15 then 0.7 else 1

    return (math.pow(p14 / 100, 0.5) * 0.9 + 2) * v7 * 0.75
end

self.MAX_SEAHORSE_LEVEL = SeahorseLevel.LEVEL_3
self.BEAM_DURATION_SEC = 1.5
self.TIME_BETWEEN_BASIC_SHOT_SEC = 0.5
self.BASIC_SHOT_TRAVEL_DURATION_SEC = 0.2
self.BASE_DEATH_PENALTY_STACK_REDUCTION = 40
self.DEATH_PENALTY_STACK_REDUCTION_RATIO = 0.15
self.levelUpStacksRequired = {
    [SeahorseLevel.LEVEL_0] = 0,
    [SeahorseLevel.LEVEL_1] = 215,
    [SeahorseLevel.LEVEL_2] = 625,
    [SeahorseLevel.LEVEL_3] = 1240
}

return {
    SeahorseUtil = self
}
