-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local WatchCollectionTag = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local InventoryEntity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entities", "inventory-entity").InventoryEntity
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.NONE = "None"
t1.None = "NONE"
self.SMALL = "Small"
t1.Small = "SMALL"
self.MEDIUM = "Medium"
t1.Medium = "MEDIUM"
self.LARGE = "Large"
t1.Large = "LARGE"

local self2 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 29
        return "ChestItemDisplayController"
    end,
    __index = KnitController
})

self2.__index = self2

function self2.new(...) -- line: 35
    -- upvalues: self2 (copy)
    local self = setmetatable({}, self2)

    return self:constructor(...) or self
end

function self2.constructor(p1) -- line: 39
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "ChestItemDisplayController"
    p1.gameChestMap = {}
end

function self2.KnitStart(p2) -- line: 44
    -- upvalues: WatchCollectionTag (copy), Players (copy), KnitController (copy), InventoryEntity (copy), ItemType (copy)
    KnitController.KnitStart(p2)
    WatchCollectionTag("team-crate", function(p3) -- line: 46
        -- upvalues: p2 (copy), ItemType (copy)
        if p3.Name ~= ItemType.TEAM_CRATE then
            return nil
        end

        local v5 = p3:WaitForChild("ChestFolderValue", 1)

        if not v5 then
            return nil
        end

        local Value = v5.Value

        if not Value then
            return nil
        end

        p2:initChest(p3, Value)
    end)
    WatchCollectionTag("chest", function(p4) -- line: 60
        -- upvalues: p2 (copy), Players (copy), InventoryEntity (copy), ItemType (copy)
        if p4.Name ~= ItemType.PERSONAL_CHEST and p4.Name ~= ItemType.OG_PERSONAL_CHEST then
            return nil
        end

        local v6 = InventoryEntity:waitForLocalPrivateInventory(1)

        if v6 ~= nil then
            v6 = v6:WaitForChild(Players.LocalPlayer.Name .. "_personal", 1)
        end

        if not v6 then
            return nil
        end

        p2:initChest(p4, v6)
    end)
end

function self2.initChest(p5, p6, p7) -- line: 75
    p5.gameChestMap[p6] = {}
    p5:updateChestDisplay(p6)

    for v7, child in (p7:GetChildren()) do
        local _ = v7 - 1

        p5:watchChestDisplayItem(p6, child)
    end

    p7.ChildAdded:Connect(function(p8) -- line: 87
        -- upvalues: p5 (copy), p6 (copy)
        p5:watchChestDisplayItem(p6, p8)
    end)
    p7.ChildRemoved:Connect(function(p9) -- line: 90
        -- upvalues: p5 (copy), p6 (copy)
        if p9:IsA("Accessory") then
            local Name = p9.Name

            if p5:isDisplayItem(Name) then
                local v8 = p5.gameChestMap[p6]

                if not v8 then
                    return nil
                end

                v8[Name] = 0
                p5:updateChestDisplay(p6)
            end
        end
    end)
end

function self2.watchChestDisplayItem(p10, p11, p12) -- line: 106
    p10:syncChestDisplayItem(p11, p12)

    if p12:IsA("Accessory") and p10:isDisplayItem(p12.Name) then
        p12:GetAttributeChangedSignal("Amount"):Connect(function() -- line: 109
            -- upvalues: p10 (copy), p11 (copy), p12 (copy)
            p10:syncChestDisplayItem(p11, p12)
        end)
    end
end

function self2.syncChestDisplayItem(p13, p14, p15) -- line: 114
    if not p15:IsA("Accessory") or not p13:isDisplayItem(p15.Name) then
        return nil
    end

    local Amount = p15:GetAttribute("Amount")
    local Name = p15.Name
    local _math = math

    if Amount == nil then
        Amount = 0
    end

    p13:setChestItems(p14, Name, (_math.max(0, Amount)))
end

function self2.isDisplayItem(_, p17) -- line: 132
    -- upvalues: ItemType (copy)
    if p17 == ItemType.IRON or p17 == ItemType.DIAMOND then
        return true
    end

    return p17 == ItemType.EMERALD
end

function self2.setChestItems(p18, p19, p20, p21) -- line: 135
    local v9 = p18.gameChestMap[p19]

    if not v9 then
        return nil
    end

    v9[p20] = p21
    p18.gameChestMap[p19] = v9
    p18:updateChestDisplay(p19)
end

function self2.getChestItems(p22, p23) -- line: 152
    return p22.gameChestMap[p23]
end

function self2.updateChestDisplay(p24, p25) -- line: 157
    -- upvalues: ItemType (copy), self (copy)
    local v10 = p24:getChestItems(p25)

    if not v10 then
        return nil
    end

    local v11 = v10[ItemType.IRON]

    if v11 == nil then
        v11 = 0
    end

    local v12 = v10[ItemType.DIAMOND]

    if v12 == nil then
        v12 = 0
    end

    local v13 = v10[ItemType.EMERALD]

    if v13 == nil then
        v13 = 0
    end

    local v14 = p24:getIronGroup(v11)
    local v15 = p24:getDiamondGroup(v12)
    local v16 = p24:getEmeraldGroup(v13)
    local v17 = p25:WaitForChild("CrateDisplays", 1)

    if not v17 then
        return nil
    end

    local v18 = if v14 == self.NONE then nil else v17:FindFirstChild("Iron" .. v14)
    local v19 = if v15 == self.NONE then nil else v17:FindFirstChild("Diamond" .. v15)
    local v20 = if v16 == self.NONE then nil else v17:FindFirstChild("Emerald" .. v16)
    local Descendants = v17:GetDescendants()

    local function v21(p26) -- line: 191
        if p26:IsA("BasePart") or p26:IsA("MeshPart") then
            p26.Transparency = 1
        elseif p26:IsA("ParticleEmitter") then
            p26.Enabled = false
        end
    end

    for v22, v23 in Descendants do
        local _ = v22 - 1

        if v23:IsA("BasePart") or v23:IsA("MeshPart") then
            v23.Transparency = 1
        elseif v23:IsA("ParticleEmitter") then
            v23.Enabled = false
        end
    end

    if v18 then
        local Descendants = v18:GetDescendants()

        local function v24(p27) -- line: 203
            if p27:IsA("BasePart") or p27:IsA("MeshPart") then
                p27.Transparency = 0
            elseif p27:IsA("ParticleEmitter") then
                p27.Enabled = true
            end
        end

        for v25, v26 in Descendants do
            local _ = v25 - 1

            if v26:IsA("BasePart") or v26:IsA("MeshPart") then
                v26.Transparency = 0
            elseif v26:IsA("ParticleEmitter") then
                v26.Enabled = true
            end
        end
    end

    if v19 then
        local Descendants = v19:GetDescendants()

        local function v27(p28) -- line: 216
            if p28:IsA("BasePart") or p28:IsA("MeshPart") then
                p28.Transparency = 0
            elseif p28:IsA("ParticleEmitter") then
                p28.Enabled = true
            end
        end

        for v28, v29 in Descendants do
            local _ = v28 - 1

            if v29:IsA("BasePart") or v29:IsA("MeshPart") then
                v29.Transparency = 0
            elseif v29:IsA("ParticleEmitter") then
                v29.Enabled = true
            end
        end
    end

    if not v20 then
        return
    end

    local Descendants2 = v20:GetDescendants()

    local function v30(p29) -- line: 229
        if p29:IsA("BasePart") or p29:IsA("MeshPart") then
            p29.Transparency = 0
        elseif p29:IsA("ParticleEmitter") then
            p29.Enabled = true
        end
    end

    for v31, v32 in Descendants2 do
        local _ = v31 - 1

        if v32:IsA("BasePart") or v32:IsA("MeshPart") then
            v32.Transparency = 0
        elseif v32:IsA("ParticleEmitter") then
            v32.Enabled = true
        end
    end
end

function self2.getEmeraldGroup(_, p31) -- line: 241
    -- upvalues: self (copy)
    if p31 >= 20 then
        return self.LARGE
    end

    if p31 >= 5 then
        return self.MEDIUM
    end

    if p31 >= 1 then
        return self.SMALL
    end

    return self.NONE
end

function self2.getDiamondGroup(_, p33) -- line: 252
    -- upvalues: self (copy)
    if p33 >= 20 then
        return self.LARGE
    end

    if p33 >= 5 then
        return self.MEDIUM
    end

    if p33 >= 1 then
        return self.SMALL
    end

    return self.NONE
end

function self2.getIronGroup(_, p35) -- line: 263
    -- upvalues: self (copy)
    if p35 >= 200 then
        return self.LARGE
    end

    if p35 >= 30 then
        return self.MEDIUM
    end

    if p35 >= 1 then
        return self.SMALL
    end

    return self.NONE
end

function self2.getTeamCrate(p36) -- line: 274
    -- upvalues: v1 (copy), Players (copy)
    local Team = Players.LocalPlayer:GetAttribute("Team")

    if Team == 0 or Team ~= Team or not Team then
        return nil
    end

    for v33, v34 in (v1.keys(p36.gameChestMap)) do
        local _ = v33 - 1

        if v34:GetAttribute("Team") == Team == true then
            return v34
        end
    end

    return nil
end

KnitClient.CreateController(self2.new())

return nil
