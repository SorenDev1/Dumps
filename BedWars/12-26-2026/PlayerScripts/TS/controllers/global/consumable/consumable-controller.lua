-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local getConsumableMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "consumable", "consumable-type-meta").getConsumableMeta
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local ConsumableBoostList = RuntimeLib.import(script, script.Parent, "ui", "consumable-boost-list").ConsumableBoostList
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "ConsumableController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 23
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 27
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "ConsumableController"
    p1.displayBoostList = true
    p1.inventory = {}
    p1.record = {}
end

function self.KnitStart(p2) -- line: 34
    -- upvalues: Flamework (copy), KnitController (copy), ClientStore (copy), default (copy), ConsumableBoostList (copy)
    KnitController.KnitStart(p2)
    default.Client:Get("ConsumableUpdate"):Connect(function(p3) -- line: 36
        -- upvalues: p2 (copy), ClientStore (copy)
        p2.inventory = p3.inventory
        p2.record = p3.record
        ClientStore:dispatch({
            type = "ConsumableSetSome",
            data = {
                inventory = p3.inventory,
                record = p3.record
            }
        })
    end)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
        appId = "ConsumableBoostList",
        app = ConsumableBoostList
    }, {})
end

function self.setDisplayBoostList(p4, p5) -- line: 52
    p4.displayBoostList = p5
end

function self.getConsumablesOfTypeFromInv(p6, p7) -- line: 55
    -- upvalues: v1 (copy)
    local v4 = v1.entries(p6.inventory)
    local t4 = {}
    local n1 = 0

    for v5, v6 in v4 do
        local _ = v5 - 1
        local _ = v6[1]

        if v6[2].consumable == p7 == true then
            n1 += 1
            t4[n1] = v6
        end
    end

    return t4
end

function self.getConsumablesOfCategoryFromInv(p8, p9) -- line: 74
    -- upvalues: v1 (copy), getConsumableMeta (copy)
    local v7 = v1.entries(p8.inventory)
    local t5 = {}
    local n2 = 0

    for v8, v9 in v7 do
        local _ = v8 - 1
        local _ = v9[1]

        if getConsumableMeta(v9[2].consumable).category == p9 == true then
            n2 += 1
            t5[n2] = v9
        end
    end

    return t5
end

function self.getConsumablesOfCategoryFromRecord(p10, p11) -- line: 93
    -- upvalues: v1 (copy), getConsumableMeta (copy)
    local v11 = v1.entries(p10.record)
    local t6 = {}
    local n3 = 0

    for v12, v13 in v11 do
        local _ = v12 - 1
        local _ = v13[1]

        if getConsumableMeta(v13[2].consumable).category == p11 == true then
            n3 += 1
            t6[n3] = v13
        end
    end

    return t6
end

function self.useConsumableFromLocker(_, p13) -- line: 112
    -- upvalues: AudioManager (copy), default (copy), GameSound (copy)
    local v15 = default.Client:Get("LockerUseConsumabler"):CallServer(p13)

    if v15 then
        AudioManager:playAudio(GameSound.FLETCHERY_UPGRADE_BOARD_PLACE)
    end

    if v15 == nil then
        v15 = false
    end

    return v15
end

KnitClient.CreateController(self.new())

return nil
