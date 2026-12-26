-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local WatchCollectionTag = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local InventoryEntity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entities", "inventory-entity").InventoryEntity
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-util").ItemUtil
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 19
        return "CustomEntityController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 25
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 29
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "CustomEntityController"
end

function self.KnitStart(p2) -- line: 33
    -- upvalues: default (copy), WatchCollectionTag (copy), Maid (copy), ReplicatedStorage (copy), Workspace (copy), KnitController (copy), InventoryEntity (copy), getItemMeta (copy), ItemUtil (copy), WeldUtil (copy)
    KnitController.KnitStart(p2)
    WatchCollectionTag("entity", function(p3) -- line: 35
        -- upvalues: default (copy), Maid (copy), ReplicatedStorage (copy), Workspace (copy), InventoryEntity (copy), getItemMeta (copy), ItemUtil (copy), WeldUtil (copy)
        if p3:GetAttribute("KitEntityType") == nil then
            return
        end

        local v3 = Maid.new()
        local v4 = Maid.new()

        task.spawn(function() -- line: 39
            -- upvalues: p3 (copy), v3 (copy), v4 (copy), default (copy), ReplicatedStorage (copy), Workspace (copy), InventoryEntity (copy), getItemMeta (copy), ItemUtil (copy), WeldUtil (copy)
            if not InventoryEntity.new(p3) then
                return nil
            end

            if p3:WaitForChild("Humanoid", 5) then
                local function v5(p4) -- line: 52
                    -- upvalues: p3 (copy), v3 (copy), default (copy), ReplicatedStorage (copy), getItemMeta (copy), ItemUtil (copy), WeldUtil (copy)
                    v3:DoCleaning()

                    if not (p4 and getItemMeta(p4)) then
                        return nil
                    end

                    ItemUtil.createItemInstance(p4).Parent = p3

                    local v6 = ReplicatedStorage:WaitForChild("Assets", 10)

                    if v6 ~= nil then
                        v6 = v6:WaitForChild("Armor", 3)

                        if v6 ~= nil then
                            v6 = v6:WaitForChild(p4, 3)

                            if v6 ~= nil then
                                v6 = v6:WaitForChild(p4, 3)
                            end
                        end
                    end

                    if not v6 then
                        default.Warn("[CustomEntityController] Armor template " .. p4 .. " was not available.")

                        return nil
                    end

                    local clone = v6:Clone()

                    clone.Parent = p3
                    v3:GiveTask(clone)
                    WeldUtil:weldCharacterAccessories(p3)
                end

                local function v7(p5) -- line: 79
                    -- upvalues: p3 (copy), v4 (copy), getItemMeta (copy), ItemUtil (copy), WeldUtil (copy)
                    v4:DoCleaning()

                    if not (p5 and getItemMeta(p5)) then
                        return nil
                    end

                    local v8 = ItemUtil.createItemInstance(p5)

                    v8.Parent = p3
                    v4:GiveTask(v8)
                    WeldUtil:weldCharacterAccessories(p3)
                end

                v5((p3:GetAttribute("ArmorType")))
                v7((p3:GetAttribute("HandItemType")))
                p3:GetAttributeChangedSignal("ArmorType"):Connect(function() -- line: 95
                    -- upvalues: v5 (copy), p3 (copy)
                    v5((p3:GetAttribute("ArmorType")))
                end)
                p3:GetAttributeChangedSignal("HandItemType"):Connect(function() -- line: 99
                    -- upvalues: v7 (copy), p3 (copy)
                    v7((p3:GetAttribute("HandItemType")))
                end)

                return
            end

            if p3:IsDescendantOf(Workspace) then
                default.Warn("[CustomEntityController] Humanoid was not available for " .. p3.Name .. ".")
            end

            return nil
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
