-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "ShipBarController"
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
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "ShipBarController"
    p1.maid = Maid.new()
end

function self.KnitStart(p2) -- line: 28
    -- upvalues: KnitController (copy)
    KnitController.KnitStart(p2)
end

function self.mountEntityBossBar(p3, p4, p5) -- line: 31
    p3:mountBossBar(p4:getHealth(), p4:getMaxHealth(), p5)
    p3.maid:GiveTask(p4:getInstance():GetAttributeChangedSignal("Health"):Connect(function() -- line: 33
        -- upvalues: p3 (copy), p4 (copy)
        p3:updateHealth(p4:getHealth())
    end))
    p3.maid:GiveTask(p4:getInstance():GetAttributeChangedSignal("MaxHealth"):Connect(function() -- line: 36
        -- upvalues: p3 (copy), p4 (copy)
        p3:updateHealth(p4:getHealth(), p4:getMaxHealth())
    end))
    p3.maid:GiveTask(p4:getInstance().AncestryChanged:Connect(function() -- line: 39
        -- upvalues: p3 (copy)
        p3:updateHealth(0)
    end))
end

function self.mountBossBar(p6, p7, p8, p9) -- line: 43
    -- upvalues: Flamework (copy), BedwarsAppIds (copy)
    p6:unmountBar()
    p6:updateHealth(p7, p8)

    local v4 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController")
    local BOSS_BAR = BedwarsAppIds.BOSS_BAR
    local t4 = {}

    if type(p9) == "table" then
        for v5, v6 in p9 do
            t4[v5] = v6
        end
    end

    v4:openApp(BOSS_BAR, t4)
end

function self.updateHealth(p10, p11, p12) -- line: 56
    -- upvalues: ClientStore (copy)
    local v7 = if p11 < 0 then 0 else p11

    if v7 == 0 then
        p10:unmountBar()
    end

    if p12 == 0 or p12 ~= p12 or not p12 then
        ClientStore:dispatch({
            type = "BedwarsUpdateBossBar",
            health = v7
        })

        return nil
    end

    ClientStore:dispatch({
        type = "BedwarsUpdateBossBar",
        health = v7,
        maxHealth = p12
    })
end

function self.unmountBar(p13) -- line: 76
    -- upvalues: Flamework (copy), BedwarsAppIds (copy)
    p13.maid:DoCleaning()
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.BOSS_BAR)
end

KnitClient.CreateController(self.new())

return nil
