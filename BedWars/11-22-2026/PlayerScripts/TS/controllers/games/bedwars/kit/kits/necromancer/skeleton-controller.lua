-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioManager, WatchCollectionTag = out.AudioManager, out.WatchCollectionTag
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage = services.Players, services.ReplicatedStorage
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local InventoryEntity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entities", "inventory-entity").InventoryEntity
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local ItemUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-util").ItemUtil
local MonsterType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "monster", "monster-type").MonsterType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 24
        return "SkeletonController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 30
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 34
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "SkeletonController"
end

function self.KnitStart(p2) -- line: 38
    -- upvalues: AudioManager (copy), WatchCollectionTag (copy), KnitClient (copy), KnitClient2 (copy), ReplicatedStorage (copy), KnitController (copy), InventoryEntity (copy), ItemType (copy), ItemUtil (copy), MonsterType (copy), GameSound (copy), WeldUtil (copy)
    KnitController.KnitStart(p2)
    KnitClient.Controllers.CombatController:onEntityDeath(function(p3) -- line: 41
        -- upvalues: AudioManager (copy), MonsterType (copy), GameSound (copy)
        if p3.entityInstance:GetAttribute("MonsterType") ~= MonsterType.SKELETON then
            return nil
        end

        AudioManager:playAudio(GameSound.SKELETON_DEATH, {
            position = p3.cframe.Position
        })
    end)
    WatchCollectionTag("Monster", function(p4) -- line: 49
        -- upvalues: p2 (copy), KnitClient2 (copy), ReplicatedStorage (copy), InventoryEntity (copy), ItemType (copy), ItemUtil (copy), MonsterType (copy), GameSound (copy), WeldUtil (copy)
        if p4:GetAttribute("MonsterType") == MonsterType.SKELETON then
            task.spawn(function() -- line: 51
                -- upvalues: p4 (copy), p2 (copy), KnitClient2 (copy), ReplicatedStorage (copy), InventoryEntity (copy), ItemUtil (copy), GameSound (copy), WeldUtil (copy)
                p2:setUpTeamColor(p4)

                local ArmorType = p4:GetAttribute("ArmorType")
                local WeaponType = p4:GetAttribute("WeaponType")

                if not InventoryEntity.new(p4) then
                    return nil
                end

                local v3 = p4:WaitForChild("Humanoid", 5)

                if v3 ~= nil then
                    v3 = v3:IsA("Humanoid")
                end

                if not v3 then
                    return nil
                end

                ItemUtil.createItemInstance(ArmorType).Parent = p4

                local v4 = ReplicatedStorage:WaitForChild("Assets", 10)

                if not v4 then
                    return nil
                end

                local v5 = v4:WaitForChild("Armor", 10)

                if not v5 then
                    return nil
                end

                local v6 = v5:WaitForChild(ArmorType, 10)

                if not v6 then
                    return nil
                end

                local v7 = v6:WaitForChild(ArmorType, 10)

                if not v7 then
                    return nil
                end

                v7:Clone().Parent = p4
                ItemUtil.createItemInstance(WeaponType).Parent = p4
                WeldUtil:weldCharacterAccessories(p4)
                KnitClient2.Controllers.FootstepsController:hookCharacter(nil, p4, {
                    walk = {
                        GameSound.SKELETON_FOOTSTEP_1,
                        GameSound.SKELETON_FOOTSTEP_2,
                        GameSound.SKELETON_FOOTSTEP_3,
                        GameSound.SKELETON_FOOTSTEP_4
                    },
                    run = {
                        GameSound.SKELETON_FOOTSTEP_1,
                        GameSound.SKELETON_FOOTSTEP_2,
                        GameSound.SKELETON_FOOTSTEP_3,
                        GameSound.SKELETON_FOOTSTEP_4
                    }
                })
            end)
        elseif p4:GetAttribute("MonsterType") == MonsterType.SKELETON_ARCHER then
            task.spawn(function() -- line: 96
                -- upvalues: p4 (copy), p2 (copy), InventoryEntity (copy), ItemType (copy), ItemUtil (copy), WeldUtil (copy)
                task.wait(1)
                p2:setUpTeamColor(p4)

                if not InventoryEntity.new(p4) then
                    return nil
                end

                local v8 = p4:WaitForChild("Humanoid", 5)

                if v8 ~= nil then
                    v8 = v8:IsA("Humanoid")
                end

                if not v8 then
                    return nil
                end

                local v9 = p4:GetAttribute("BowType") or ItemType.WOOD_BOW

                ItemUtil.createItemInstance(v9).Parent = p4
                WeldUtil:weldCharacterAccessories(p4)
            end)
        end
    end)
end

function self.setUpTeamColor(_, p6) -- line: 119
    -- upvalues: Players (copy), EntityUtil (copy)
    local v10 = EntityUtil:getEntity(Players.LocalPlayer)
    local Team = p6:GetAttribute("Team")

    if v10 ~= nil then
        v10 = v10:getInstance():GetAttribute("Team")
    end

    local v11, v12

    if Team == v10 then
        v11 = Color3.fromRGB(74, 255, 186)
        v12 = Color3.fromRGB(163, 250, 164)
    else
        v11 = Color3.fromRGB(192, 53, 49)
        v12 = Color3.fromRGB(210, 99, 102)
    end

    local v13 = p6:WaitForChild("3DClothing", 3)

    if not v13 then
        return nil
    end

    local v14 = v13:WaitForChild("Head", 3)

    if not v14 then
        return nil
    end

    local v15 = v14:WaitForChild("Neon", 3)

    if not (if v15 == nil then v15 else v15:IsA("BasePart")) then
        return nil
    end

    v15.Color = v11

    for _, descendant in v15:GetDescendants() do
        if descendant:IsA("ParticleEmitter") then
            descendant.Enabled = true
            descendant.Color = ColorSequence.new(v11, v12)
        end
    end

    local v16 = p6:WaitForChild("TeamIndicator", 3)

    if not (if v16 == nil then v16 else v16:IsA("BasePart")) then
        return nil
    end

    for _, descendant in v16:GetDescendants() do
        if descendant:IsA("ParticleEmitter") then
            descendant.Enabled = true
            descendant.Color = ColorSequence.new(v11, v12)
        end
    end
end

KnitClient.CreateController(self.new())

return nil
