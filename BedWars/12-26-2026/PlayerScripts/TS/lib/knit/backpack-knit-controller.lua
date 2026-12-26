-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent, "ui", "store").ClientStore
local KnitController = RuntimeLib.import(script, script.Parent, "knit-controller").KnitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 11
        return "BackpackKnitController"
    end,
    __index = KnitController
})

self.__index = self

function self.constructor(p1) -- line: 17
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "Controller"
    p1.enabled = false
    p1.enableSession = math.random()
    p1.sessionMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 24
    -- upvalues: ClientStore (copy)
    local function v2(p3) -- line: 25
        -- upvalues: p2 (copy)
        if p3.Inventory.observedInventory.inventory.backpack and p2:isRelevantItem(p3.Inventory.observedInventory.inventory.backpack) then
            local t3 = {}

            for v3, v4 in p3.Inventory.observedInventory.inventory.backpack do
                t3[v3] = v4
            end

            if p2.enabled then
                p2.sessionMaid:DoCleaning()
                p2.enabled = false
                p2.backpack = nil
                p2.enableSession = -1
                p2:onDisable()
            end

            local elapsed = os.clock()

            p2.enableSession = elapsed
            p2.backpack = t3
            p2.enabled = true
            p2:onEnable(t3, function() -- line: 44
                -- upvalues: elapsed (copy), p2 (copy)
                return p2.enableSession == elapsed
            end)

            return nil
        end

        p2.sessionMaid:DoCleaning()
        p2.enabled = false
        p2.backpack = nil
        p2.enableSession = -1
        p2:onDisable()
    end

    ClientStore.changed:connect(function(p4, p5) -- line: 56
        -- upvalues: v2 (copy)
        if p4.Inventory.observedInventory.inventory.backpack ~= p5.Inventory.observedInventory.inventory.backpack then
            v2(p4)
        end
    end)
    v2(ClientStore:getState())
end

function self.isInputAttackEquivalent(_, p7) -- line: 63
    -- upvalues: KnitClient (copy)
    local v5 = KnitClient.Controllers.KeybindLoadController:getKeybinds()
    local keyboard

    if v5 ~= nil then
        keyboard = v5.keyboard

        if keyboard ~= nil then
            keyboard = keyboard.controlActions.Attack
        end
    else
        keyboard = v5
    end

    local v6 = keyboard or Enum.UserInputType.MouseButton1

    if v5 ~= nil then
        v5 = v5.gamepad

        if v5 ~= nil then
            v5 = v5.controlActions.Attack
        end
    end

    local v7 = v5 or Enum.KeyCode.ButtonR2

    return p7.UserInputType == v6 or p7.KeyCode == v6 or p7.UserInputType == Enum.UserInputType.Touch or p7.KeyCode == v7
end

function self.setupYield(p8, p9) -- line: 107
    local enableSession = p8.enableSession

    task.spawn(function() -- line: 109
        -- upvalues: p8 (copy), p9 (copy), enableSession (copy)
        local v8 = p9()

        if p8.enableSession == enableSession then
            p8.sessionMaid:GiveTask(function() -- line: 112
                -- upvalues: v8 (copy)
                task.spawn(function() -- line: 113
                    -- upvalues: v8 (copy)
                    v8()
                end)
            end)
        else
            v8()
        end
    end)
end

function self.isEnabled(p10) -- line: 122
    return p10.enabled
end

function self.getBackpack(p11) -- line: 125
    return p11.backpack
end

return {
    BackpackKnitController = self
}
