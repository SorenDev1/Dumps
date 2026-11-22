-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "EffectBootsController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 20
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 24
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "EffectBootsController"
    p1.maid = Maid.new()
end

function self.KnitStart(p2) -- line: 29
    -- upvalues: KnitClient2 (copy), KnitController (copy), ClientStore (copy), ItemType (copy)
    KnitController.KnitStart(p2)
    ClientStore.changed:connect(function(p3, p4) -- line: 31
        -- upvalues: p2 (copy), KnitClient2 (copy), ItemType (copy)
        local armor = p4.Inventory.observedInventory.inventory.armor
        local armor2 = p3.Inventory.observedInventory.inventory.armor

        if armor == armor2 then
            return nil
        end

        local speedModifier = p2.speedModifier

        if speedModifier ~= nil then
            speedModifier:Destroy()
        end

        local jumpModifier = p2.jumpModifier

        if jumpModifier ~= nil then
            jumpModifier:Destroy()
        end

        p2.maid:DoCleaning()

        local function v3(p5) -- line: 46
            -- upvalues: armor2 (copy)
            local v4

            for v5, v6 in armor2 do
                local _ = v5 - 1

                if (v6 ~= "empty" and v6.itemType == p5) == true then
                    v4 = v6
                    break
                end

                v4 = nil
            end

            return v4 ~= nil
        end

        if v3(ItemType.SPEED_BOOTS) then
            p2.speedModifier = KnitClient2.Controllers.SprintController:getMovementStatusModifier():addModifier({
                blockSprint = true,
                moveSpeedMultiplier = 2
            })
        end

        if v3(ItemType.JUMP_BOOTS) then
            p2.jumpModifier = KnitClient2.Controllers.JumpHeightController:getJumpModifier():addModifier({
                jumpHeightMultiplier = 2,
                airJumps = 1
            })
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
