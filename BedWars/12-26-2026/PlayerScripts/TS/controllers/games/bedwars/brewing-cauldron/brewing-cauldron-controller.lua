-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local WatchCharacter = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCharacter
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, Workspace = services.CollectionService, services.Players, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local CraftingStatus = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "crafting-entity", "crafting-entity-types").CraftingStatus
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local isUsingKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "kit-util").isUsingKit
local BrewingCauldron = RuntimeLib.import(script, script.Parent, "ui", "brewing-cauldron").BrewingCauldron
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 26
        return "BrewingCauldronController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 32
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 36
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "BrewingCauldronController"
    p1.whitelist = {}
    p1.activeBillboards = {}
    p1.activeInteractivePrompts = {}
    p1.activeStatus = {}
end

function self.KnitStart(p2) -- line: 44
    -- upvalues: CollectionService (copy), Players (copy), Workspace (copy), KnitController (copy), CraftingStatus (copy), default2 (copy), isUsingKit (copy)
    KnitController.KnitStart(p2)
    CollectionService:GetInstanceRemovedSignal("brewing_cauldron"):Connect(function(p3) -- line: 52
        -- upvalues: p2 (copy), Workspace (copy)
        if p3.Parent == Workspace then
            return nil
        end

        local id = p3:GetAttribute("id")

        p2.activeBillboards[id] = nil
        p2.activeStatus[id] = nil
    end)
    default2.Client:WaitFor("CraftingEntityInventoryUpdate"):andThen(function(p4) -- line: 62
        -- upvalues: p2 (copy), CraftingStatus (copy)
        p4:Connect(function(p5) -- line: 63
            -- upvalues: p2 (copy), CraftingStatus (copy)
            local craftingEntity, inventory, status, timeToCraft = p5.craftingEntity, p5.inventory, p5.status, p5.timeToCraft
            local v3 = p2.activeInteractivePrompts[craftingEntity.id]

            if v3 == nil then
                return nil
            end

            if status == CraftingStatus.standby then
                p2.activeStatus[craftingEntity.id] = "STANDBY"
                p2:updateBillboard(craftingEntity, status, inventory)
                p2:updatePrompt(craftingEntity, "Deposit")
            elseif status == CraftingStatus.validate then
                p2:updateBillboard(craftingEntity, status, inventory)
                p2:updatePrompt(craftingEntity, "Deposit")
                p2.activeStatus[craftingEntity.id] = "VALIDATE"
            elseif status == CraftingStatus.crafting then
                p2.activeStatus[craftingEntity.id] = "CRAFTING"
                p2:updateBillboard(craftingEntity, CraftingStatus.crafting, inventory, "Crafting", timeToCraft)
                v3.Enabled = false
            elseif status == CraftingStatus.finished then
                v3.Enabled = true
                p2.activeStatus[craftingEntity.id] = "FINISHED"
                p2:updateBillboard(craftingEntity, CraftingStatus.finished, inventory, "Item Collection")
                p2:updatePrompt(craftingEntity, "Collect")
            end
        end)
    end)
    default2.Client:WaitFor("CraftingEntityAccess"):andThen(function(p6) -- line: 114
        -- upvalues: p2 (copy), Players (copy), CraftingStatus (copy), isUsingKit (copy)
        p6:Connect(function(p7) -- line: 115
            -- upvalues: p2 (copy), Players (copy), CraftingStatus (copy), isUsingKit (copy)
            local t4 = {}

            for v4, v5 in p7.craftingEntity do
                t4[v4] = v5
            end

            local owner = t4.owner
            local LocalPlayer = Players.LocalPlayer

            p2.whitelist = p7.whitelist

            local accessLevel = p7.accessLevel

            if accessLevel == "OWNER" then
                if isUsingKit(LocalPlayer, p7.kit) and owner == Players.LocalPlayer then
                    p2:updateBillboard(p7.craftingEntity, CraftingStatus.standby)
                    p2:createPrompts(p7.craftingEntity)
                end
            elseif accessLevel == "TEAM" then
                local Team = LocalPlayer.Team

                if Team ~= nil then
                    Team = Team:GetPlayers()
                end

                if Team ~= nil then
                    local v6 = false

                    for _, v7 in Team do
                        if isUsingKit(v7, p7.kit) then
                            v6 = true
                        end
                    end

                    if isUsingKit(LocalPlayer, p7.kit) or v6 then
                        p2:updateBillboard(p7.craftingEntity, CraftingStatus.standby)
                        p2:createPrompts(p7.craftingEntity)
                    end
                end
            elseif isUsingKit(LocalPlayer, p7.kit) then
                p2:updateBillboard(p7.craftingEntity, CraftingStatus.standby)
                p2:createPrompts(p7.craftingEntity)
            end
        end)
    end)
end

function self.updateBillboard(p8, p9, p10, p11, p12, p13) -- line: 174
    -- upvalues: src2 (copy), BrewingCauldron (copy)
    local v8 = p8.activeBillboards[p9.id]

    p11 = p11 or {}

    local v10 = if p12 == nil then "Ingredients" else p12
    local v11 = if p13 == nil then 8 else p13

    if v8 then
        src2.update(v8, src2.createElement(BrewingCauldron, {
            Inventory = p11,
            CraftingStatus = p10,
            Text = v10,
            timeToCraft = v11
        }))
    else
        p8.activeBillboards[p9.id] = src2.mount(src2.createElement(BrewingCauldron, {
            Text = "Deposit Ingredients",
            Inventory = p11,
            CraftingStatus = p10,
            timeToCraft = v11
        }), p9.craftingBlock)
    end
end

function self.updatePrompt(p14, p15, p16) -- line: 204
    -- upvalues: Players (copy), EntityUtil (copy)
    local v12 = p14.activeInteractivePrompts[p15.id]

    if v12 == nil then
        return nil
    end

    v12.ActionText = p16

    local v13 = EntityUtil:getEntity(Players.LocalPlayer)

    if v13 == nil then
        return nil
    end

    local v14 = v13:getItemInHand()

    if v14 ~= nil then
        v14 = v14.Name
    end

    if v14 == nil then
        return nil
    end

    if p14.activeStatus[p15.id] == "STANDBY" then
        p14:TogglePrompt(p15.id, v14, v12)
    end
end

function self.onItemSwap(p17, p18) -- line: 230
    -- upvalues: WatchCharacter (copy), default (copy), Players (copy), Workspace (copy), EntityUtil (copy)
    WatchCharacter(function(p19, p20) -- line: 231
        -- upvalues: p17 (copy), p18 (copy), default (copy), Players (copy), Workspace (copy), EntityUtil (copy)
        if p19 ~= Players.LocalPlayer then
            return nil
        end

        local v15 = EntityUtil:getEntity(p19)

        if not v15 then
            return nil
        end

        task.spawn(function() -- line: 239
            -- upvalues: p19 (copy), p20 (copy), v15 (copy), p17 (copy), p18 (copy), default (copy), Workspace (copy)
            local v16 = v15:getInstance()

            if not v16:WaitForChild("HandInvItem", 5) then
                if p19.Character == p20 and p20:IsDescendantOf(Workspace) then
                    default.Warn("Timed out waiting for " .. v16:GetFullName() .. ".HandInvItem")
                end

                return nil
            end

            v16.HandInvItem.Changed:Connect(function(p21) -- line: 249
                -- upvalues: p17 (copy), p18 (copy)
                local v17 = p17.activeInteractivePrompts[p18]

                if p21 == nil or v17 == nil then
                    return nil
                end

                p17:TogglePrompt(p18, p21.Name, v17)
            end)
        end)
    end)
end

function self.TogglePrompt(p22, p23, p24, p25) -- line: 261
    local v18 = p22.activeStatus[p23] == "CRAFTING"
    local v19 = p22.activeStatus[p23] == "VALIDATE"
    local v20 = p22.activeStatus[p23] == "STANDBY"

    if v18 or v19 then
        p25.Enabled = false
    elseif v20 then
        local whitelist = p22.whitelist

        if table.find(whitelist, p24) ~= nil then
            p25.Enabled = true
        else
            p25.Enabled = false
        end
    else
        p25.Enabled = true
    end
end

function self.createPrompts(p26, p27) -- line: 287
    -- upvalues: KnitClient (copy), KnitClient2 (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), InventoryUtil (copy), default2 (copy)
    local v21 = KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
        Name = "InteractPrompt",
        RequiresLineOfSight = false,
        MaxActivationDistance = 6,
        ActionText = "Deposit",
        ClickablePrompt = false,
        Parent = p27.craftingBlock
    })

    v21.Enabled = false
    v21.Triggered:Connect(function(p28) -- line: 297
        -- upvalues: p27 (copy), KnitClient (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), InventoryUtil (copy), default2 (copy)
        if p28 ~= Players.LocalPlayer then
            return
        end

        local v22 = InventoryUtil.getHandItem(p28)

        if v22 ~= nil then
            v22 = v22.itemType
        end

        GameAnimationUtil:playAnimation(p28, AnimationType.PUNCH)
        KnitClient.Controllers.ViewmodelController:playAnimation(AnimationType.FP_USE_ITEM)
        default2.Client:Get("CraftingEntityInteract"):SendToServer({
            craftingEntityId = p27.id,
            itemInHand = v22
        })
    end)
    p26.activeInteractivePrompts[p27.id] = v21
    p26.activeStatus[p27.id] = "STANDBY"
    p26:onItemSwap(p27.id)
end

KnitClient.CreateController(self.new())

return nil
