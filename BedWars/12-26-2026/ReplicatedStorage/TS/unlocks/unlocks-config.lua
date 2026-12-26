-- https://lua.expert

local Workspace = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local t2 = {
    startTime = 1785535200,
    endTime = 1785794400
}
local t1 = {
    FreeKitsEvent = t2
}

t1.isFreeKitsEventActive = function() -- line: 12
    -- upvalues: Workspace (copy), t2 (copy)
    return t2 ~= nil and Workspace:GetServerTimeNow() >= t2.startTime and Workspace:GetServerTimeNow() <= t2.endTime
end

return {
    UnlocksConfig = t1
}
