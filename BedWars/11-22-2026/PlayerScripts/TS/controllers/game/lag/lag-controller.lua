-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ExpireList = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ExpireList
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.HEALTHY = 60
t1[60] = "HEALTHY"
self.LAGGING = 50
t1[50] = "LAGGING"
self.CRITICAL = 30
t1[30] = "CRITICAL"

local self2 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 29
        return "LagController"
    end,
    __index = KnitController
})

self2.__index = self2

function self2.new(...) -- line: 35
    -- upvalues: self2 (copy)
    local self = setmetatable({}, self2)

    return self:constructor(...) or self
end

function self2.constructor(p1) -- line: 39
    -- upvalues: ExpireList (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "LagController"
    p1.elapsedTime = 0
    p1.frameList1 = ExpireList.new(10)
    p1.frameList2 = ExpireList.new(30)
    p1.frameList3 = ExpireList.new(60)
    p1.frameList4 = ExpireList.new(180)
    p1.frameList5 = ExpireList.new(600)
end

function self2.KnitStart(_) -- line: 49
end

function self2.snapshotFPSAverages(p3) -- line: 51
    local t7 = {}
    local t8 = {
        10, 30, 60, 180, 600
    }
    local t9 = {
        #p3.frameList1:getValues(),
        #p3.frameList2:getValues(),
        #p3.frameList3:getValues(),
        #p3.frameList4:getValues(),
        #p3.frameList5:getValues()
    }
    local n1 = 0
    local v4 = false

    while true do
        if v4 then
            n1 += 1
        else
            v4 = true
        end

        if not (n1 < #t8) then
            break
        end

        local v5 = t9[n1 + 1] / t8[n1 + 1]

        if p3.elapsedTime > t8[n1 + 1] then
            table.insert(t7, {
                t8[n1 + 1],
                v5
            })
        else
            table.insert(t7, {
                t8[n1 + 1],
                -1
            })
        end
    end

    return t7
end

function self2.getFPSHealth(p4) -- line: 79
    -- upvalues: self (copy)
    local v6 = self.HEALTHY

    for v7, v8 in (p4:snapshotFPSAverages()) do
        local _ = v7 - 1
        local v9 = v8[1]
        local v10 = v8[2]

        if v10 ~= -1 then
            if v10 < self.LAGGING and v9 > 10 then
                v6 = self.LAGGING
            end

            if v10 < self.CRITICAL and v9 > 30 then
                v6 = self.CRITICAL
            end
        end
    end

    return v6
end

KnitClient.CreateController(self2.new())

return {
    RenderHealth = self
}
