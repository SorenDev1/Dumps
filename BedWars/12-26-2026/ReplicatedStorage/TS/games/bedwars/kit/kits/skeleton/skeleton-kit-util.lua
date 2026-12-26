-- https://lua.expert

local Workspace = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local t1 = {
    ReviveStateAttribute = "SkeletonKit_IsInReviveState",
    ReassembleEndTimeAttribute = "SkeletonKit_ReassembleEndTime"
}

function t1.isReassembling(p1) -- line: 11
    -- upvalues: Workspace (copy)
    local v1 = if p1 == nil then p1 else p1:GetAttribute("SkeletonKit_ReassembleEndTime")

    if type(v1) == "number" then
        return Workspace:GetServerTimeNow() < v1
    end

    return false
end

return {
    SkeletonKitUtil = t1
}
