-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, Signal = src.KnitClient, src.Signal
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "PermissionController"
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
    -- upvalues: Signal (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "PermissionController"
    p1.permissions = {}
    p1.isReady = false
    p1.onPlayerReady = Signal.new()
end

function self.KnitStart(p2) -- line: 30
    -- upvalues: KnitController (copy), default (copy)
    KnitController.KnitStart(p2)
    default.Client:Get("PlayerPermsUpdate"):Connect(function(p3) -- line: 32
        -- upvalues: p2 (copy)
        p2.permissions = p3
        p2.isReady = true
        p2.onPlayerReady:Fire(p3)
    end)
end

function self.waitForLocalPermissions(p4) -- line: 38
    if p4.isReady then
        return p4.permissions
    end

    return (p4.onPlayerReady:Wait())
end

function self.getLocalPermissions(p5) -- line: 45
    return p5.permissions
end

function self.hasPermission(p6, p7) -- line: 48
    local v3 = p6:getLocalPermissions()

    if v3 then
        return table.find(v3, p7) ~= nil
    end

    return false
end

function self.hasPermissions(p8, p9) -- line: 56
    local v4 = p8:getLocalPermissions()

    if not v4 then
        return false
    end

    local v5 = true

    for v6, v7 in p9 do
        local _ = v6 - 1

        if table.find(v4, v7) == nil then
            v5 = false
            break
        end
    end

    return v5
end

function self.hasAnyPermissions(p10, p11) -- line: 78
    local v8 = p10:getLocalPermissions()

    if not v8 then
        return false
    end

    local v9 = false

    for v10, v11 in p11 do
        local _ = v10 - 1

        if table.find(v8, v11) ~= nil then
            v9 = true
            break
        end
    end

    return v9
end

function self.isStaffMember(p12) -- line: 100
    return p12:hasAnyPermissions({ "admin", "anticheat_mod", "artist", "director", "filmer", "mod" })
end

function self.hasAllKitsUnlocked(p13) -- line: 103
    local v12 = p13:getLocalPermissions()

    if v12 ~= nil then
        v12 = table.find(v12, "all_kits") ~= nil
    end

    return not not v12
end

function self.hasAllKitSkinsUnlocked(p14) -- line: 114
    local v13 = p14:getLocalPermissions()

    if v13 ~= nil then
        v13 = table.find(v13, "all_kit_skins") ~= nil
    end

    return not not v13
end

function self.canTesterAccessRankedSkins(p15) -- line: 125
    -- upvalues: PlaceUtil (copy)
    local v14 = p15:waitForLocalPermissions()
    local v15 = PlaceUtil.isStaging()

    if not v15 then
        return v15
    end

    local v16 = table.find(v14, "tester") ~= nil

    return v16 ~= nil and v16
end

KnitClient.CreateController(self.new())

return nil
