-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local WinterCrownUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match-event", "winter-crown", "winter-crown-util").WinterCrownUtil
local t2 = {}
local n1 = 0
local t1 = {}

function t1.setGraceSeconds(p1) -- line: 10
    -- upvalues: n1 (ref)
    n1 = p1
end

function t1.recordLoss(p2) -- line: 14
    -- upvalues: Workspace (copy), t2 (copy)
    t2[p2] = Workspace:GetServerTimeNow()
end

function t1.forget(p3) -- line: 21
    -- upvalues: t2 (copy)
    t2[p3] = nil
end

function t1.clear() -- line: 26
    -- upvalues: t2 (copy)
    table.clear(t2)
end

function t1.wasKingRecently(p4) -- line: 30
    -- upvalues: Workspace (copy), WinterCrownUtil (copy), t2 (copy), n1 (ref)
    if WinterCrownUtil.getKingUserId() == p4 then
        return true
    end

    local v1 = t2[p4]

    return v1 ~= nil and Workspace:GetServerTimeNow() - v1 <= n1
end

return {
    WinterCrownKingMemory = t1
}
