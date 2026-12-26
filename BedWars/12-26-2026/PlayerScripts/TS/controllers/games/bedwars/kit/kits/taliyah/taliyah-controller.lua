-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local TaliyahUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "taliyah", "taliyah-util").TaliyahUtil
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local ChickenUi = RuntimeLib.import(script, script.Parent, "ui", "chicken-ui").ChickenUi
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "TaliyahController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 20
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 24
    -- upvalues: BedwarsKit (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.TALIYAH)
    p1.Name = "TaliyahController"
    p1.settingUpStackTree = false
end

function self.KnitStart(p2) -- line: 29
    -- upvalues: BaseKitController (copy)
    BaseKitController.KnitStart(p2)
end

function self.onKitLocalActivated(p3, p4) -- line: 32
    -- upvalues: KnitClient (copy), src (copy), Workspace (copy), TaliyahUtil (copy), ChickenUi (copy)
    if p3.priceTree or p3.settingUpStackTree then
        return nil
    end

    p3.settingUpStackTree = true

    local v3 = TaliyahUtil:getPrice()

    p3.priceTree = KnitClient.Controllers.StatusInfoListController:waitForSetupAddElement(src.createElement(ChickenUi, {
        chickenPrice = v3.price,
        currency = v3.currency
    }))
    p4:GiveTask(function() -- line: 42
        -- upvalues: p3 (copy), src (copy)
        if p3.priceTree then
            src.unmount(p3.priceTree)
        end
    end)
    p4:GiveTask(Workspace:GetAttributeChangedSignal("ChickenPrice"):Connect(function(_) -- line: 47
        -- upvalues: p3 (copy)
        p3:updateTree()
    end))
end

function self.onKitLocalDeactivated(_) -- line: 51
end

function self.onKitReplicationActivated(_, _) -- line: 53
end

function self.onKitReplicationDeactivated(_) -- line: 55
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 57
end

function self.onAbilityUsed(_, _, _) -- line: 59
end

function self.updateTree(p16) -- line: 61
    -- upvalues: src (copy), TaliyahUtil (copy), ChickenUi (copy)
    if p16.priceTree then
        local v4 = TaliyahUtil:getPrice()

        src.update(p16.priceTree, src.createElement(ChickenUi, {
            chickenPrice = v4.price,
            currency = v4.currency
        }))
    end
end

KnitClient.CreateController(self.new())

return nil
