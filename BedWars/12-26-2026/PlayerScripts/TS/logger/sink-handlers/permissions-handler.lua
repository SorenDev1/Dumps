-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local FailureReasonCodes = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "log", "sink-handlers", "failure-reason-codes").FailureReasonCodes
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 8
        return "PermissionsHandler"
    end
})

self.__index = self

function self.new(...) -- line: 13
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2, p3) -- line: 17
    p1.requiredPermissions = p2
    p1.minViewableLogLevel = p3
end

function self.handle(p4, p5) -- line: 21
    -- upvalues: KnitClient (copy), FailureReasonCodes (copy)
    local PermissionController = KnitClient.Controllers.PermissionController

    if PermissionController and (PermissionController:hasAnyPermissions(p4.requiredPermissions) or p5.Level >= p4.minViewableLogLevel) then
        return {
            success = true,
            logEvent = p5
        }
    end

    return {
        success = false,
        failureReason = FailureReasonCodes.InvalidEnvironment
    }
end

return {
    PermissionsHandler = self
}
