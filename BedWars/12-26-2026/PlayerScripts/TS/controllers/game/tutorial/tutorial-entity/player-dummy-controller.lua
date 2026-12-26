-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local WatchCollectionTag = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCollectionTag
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local ReplicatedStorage = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").ReplicatedStorage
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local InventoryEntity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entities", "inventory-entity").InventoryEntity
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedWarsArmor = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "bedwars-armor-set").BedWarsArmor
local ItemUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-util").ItemUtil
local MonsterType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "monster", "monster-type").MonsterType
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 20
        return "PlayerDummyController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 26
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 30
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "PlayerDummyController"
end

function self.KnitStart(p2) -- line: 34
    -- upvalues: WatchCollectionTag (copy), KnitClient2 (copy), KnitController (copy), MonsterType (copy)
    KnitController.KnitStart(p2)
    WatchCollectionTag("Monster", function(p3) -- line: 36
        -- upvalues: p2 (copy), KnitClient2 (copy), MonsterType (copy)
        if p3:GetAttribute("MonsterType") ~= MonsterType.PLAYER_DUMMY then
            return nil
        end

        task.spawn(function() -- line: 40
            -- upvalues: p3 (copy), KnitClient2 (copy)
            KnitClient2.Controllers.FootstepsController:hookCharacter(nil, p3)
        end)
        p2:setupEquips(p3)
        p2:setupAnimations(p3)
    end)
end

function self.setupEquips(_, p5) -- line: 47
    -- upvalues: default (copy), ReplicatedStorage (copy), InventoryEntity (copy), EntityUtil (copy), BedWarsArmor (copy), ItemUtil (copy), WeldUtil (copy)
    local v3 = EntityUtil:getEntity(p5)
    local v4 = InventoryEntity.new(p5)

    if not p5:WaitForChild("Humanoid", 5) then
        default.Warn("PlayerDummyController: \"Humanoid\" did not appear under " .. p5:GetFullName())

        return nil
    end

    if not v3 or not v4 then
        return nil
    end

    local ArmorType = p5:GetAttribute("ArmorType")
    local WeaponType = p5:GetAttribute("WeaponType")
    local v5

    for v6, v7 in BedWarsArmor do
        local _ = v6 - 1

        if table.find(v7, ArmorType) ~= nil == true then
            v5 = v7
            break
        end

        v5 = nil
    end

    if v5 ~= nil then
        for v8, v9 in v5 do
            local _ = v8 - 1

            task.spawn(function() -- line: 75
                -- upvalues: p5 (copy), v9 (copy), default (copy), ReplicatedStorage (copy)
                local v10 = ReplicatedStorage:WaitForChild("Assets", 10)

                if not v10 then
                    default.Warn("PlayerDummyController: \"Assets\" did not appear under " .. ReplicatedStorage:GetFullName())

                    return nil
                end

                local v11 = v10:WaitForChild("Armor", 10)

                if not v11 then
                    default.Warn("PlayerDummyController: \"Armor\" did not appear under " .. v10:GetFullName())

                    return nil
                end

                local v12 = v11:WaitForChild(v9, 10)

                if v12 then
                    for v13, child in (v12:GetChildren()) do
                        local _ = v13 - 1

                        if child:IsA("Accessory") then
                            child:Clone().Parent = p5
                        end
                    end

                    return
                end

                default.Warn("PlayerDummyController: \"" .. v9 .. "\" did not appear under " .. v11:GetFullName())

                return nil
            end)
        end
    end

    WeldUtil:weldCharacterAccessories(p5)
    task.delay(2, function() -- line: 108
        -- upvalues: p5 (copy), WeaponType (copy), ItemUtil (copy), WeldUtil (copy)
        local v14 = ItemUtil.createItemInstance(WeaponType)

        v14.Parent = p5

        local Descendants = v14:GetDescendants()

        local function v15(p6) -- line: 112
            if p6:IsA("Attachment") and p6.Name ~= "RightGripAttachment" then
                p6:Destroy()
            end
        end

        for v16, v17 in Descendants do
            local _ = v16 - 1

            if v17:IsA("Attachment") and v17.Name ~= "RightGripAttachment" then
                v17:Destroy()
            end
        end

        WeldUtil:weldAccessory(p5, v14)
    end)
end

function self.setupAnimations(_, _) -- line: 123
end

KnitClient.CreateController(self.new())

return nil
