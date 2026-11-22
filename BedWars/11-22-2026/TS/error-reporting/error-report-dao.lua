-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ExpireMap = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ExpireMap
local inspect = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "inspect", "inspect")
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "mockdatastoreservice", "out")
local HttpService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").HttpService
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 11
        return "ErrorReportDao"
    end
})

self.__index = self

function self.new(...) -- line: 16
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2, p3) -- line: 20
    -- upvalues: ExpireMap (copy), out (copy)
    if p3 ~= nil then
        p1.delaySeconds = p3
    else
        p1.delaySeconds = 0
    end

    p1.errorDataStore = out:GetDataStore("ErrorReporting")
    p1.ignoreCooldown = p2 <= 0
    p1.namespaceCooldowns = ExpireMap.new(if p1.ignoreCooldown then 1 else p2)
end

function self.logError(p4, p5, p6) -- line: 29
    -- upvalues: RuntimeLib (copy), inspect (copy)
    if not p4.ignoreCooldown and p4.namespaceCooldowns:has(p5) then
        return RuntimeLib.Promise.resolve()
    end

    if not p4.ignoreCooldown then
        p4.namespaceCooldowns:set(p5, nil)
    end

    local v3 = p5 .. "/" .. p4:getKeyName()
    local t4 = {
        message = p6,
        serverId = game.JobId
    }

    return RuntimeLib.Promise.delay((math.max(0, p4.delaySeconds))):andThen(function() -- line: 41
        -- upvalues: p4 (copy), v3 (copy), t4 (copy)
        p4.errorDataStore:SetAsync(v3, t4)
    end):catch(function(p7) -- line: 44
        -- upvalues: inspect (copy)
        warn("Failed to write error to error reporting data store with reason " .. inspect(p7))
    end)
end

function self.getKeyName(_) -- line: 48
    -- upvalues: HttpService (copy)
    return os.date("!%Y%m%dT%H%M%SZ", os.time()) .. "/" .. string.sub(string.gsub(HttpService:GenerateGUID(false), "-", ""), 1, 16)
end

return {
    ErrorReportDao = self
}
