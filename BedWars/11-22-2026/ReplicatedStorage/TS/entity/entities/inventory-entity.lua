-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitServer = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitServer
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, HttpService, Players, ReplicatedStorage = services.CollectionService, services.HttpService, services.Players, services.ReplicatedStorage
local RunService = services.RunService
local ArmorTrimUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-util").ArmorTrimUtil
local ArmorItemSkinUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "item-skin", "armor-item-skin-util").ArmorItemSkinUtil
local AccessoriesCovered = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "armor-slot").AccessoriesCovered
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-util").ItemUtil
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local SharedSyncEvents = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-sync-events").SharedSyncEvents
local AccessoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "accessory-util").AccessoryUtil
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local Entity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity").Entity
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 28
        return "InventoryEntity"
    end,
    __index = Entity
})

self.__index = self

function self.new(...) -- line: 34
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 38
    -- upvalues: Entity (copy)
    Entity.constructor(p1, p2)
end

function self.onServerSetup(p3) -- line: 41
    -- upvalues: KnitServer (copy), default (copy), make (copy), CollectionService (copy), HttpService (copy), Players (copy), ReplicatedStorage (copy), Entity (copy), self (copy)
    Entity.onServerSetup(p3)

    local v3 = HttpService:GenerateGUID(false)
    local PlayerFromCharacter = Players:GetPlayerFromCharacter(p3.instance)
    local v4

    if PlayerFromCharacter then
        v3 = self:getInventoryFolderName(PlayerFromCharacter)
        v4 = KnitServer.Services.InventoryService:getOrCreatePrivateInventory(PlayerFromCharacter)
    else
        v4 = ReplicatedStorage:WaitForChild("Inventories", 10)
    end

    if not v4 then
        default.Warn("[InventoryEntity] Timed out waiting for ReplicatedStorage.Inventories")

        return nil
    end

    p3.inventoryFolder = v4:FindFirstChild(v3) or make("Folder", {
        Name = v3,
        Parent = v4
    })
    p3.inventoryFolderLink = make("ObjectValue", {
        Name = "InventoryFolder",
        Value = p3.inventoryFolder,
        Parent = p3.instance
    })
    p3.handItemLink = make("ObjectValue", {
        Name = "HandInvItem",
        Value = nil,
        Parent = p3.instance
    })
    p3.armorItemsLink = {}

    local v5 = false
    local n1 = 0

    while true do
        if v5 then
            n1 += 1
        else
            v5 = true
        end

        if n1 < 3 then
            table.insert(p3.armorItemsLink, (make("ObjectValue", {
                Value = nil,
                Name = "ArmorInvItem_" .. tostring(n1),
                Parent = p3.instance
            })))
            continue
        end

        break
    end

    p3.backbackLink = make("ObjectValue", {
        Name = "BedWarsBackpackSlot",
        Value = nil,
        Parent = p3.instance
    })
    make("ObjectValue", {
        Name = "ObservedChestFolder",
        Value = nil,
        Parent = p3.instance
    })

    if PlayerFromCharacter then
        local InventoryService = KnitServer.Services.InventoryService
        local instance = p3.instance
        local t4 = {
            p3.handItemLink
        }
        local v7 = #t4
        local armorItemsLink = p3.armorItemsLink
        local v8 = #armorItemsLink

        table.move(armorItemsLink, 1, v8, v7 + 1, t4)
        t4[v7 + v8 + 1] = p3.backbackLink
        InventoryService:mirrorEquippedItems(instance, t4)
    end

    CollectionService:AddTag(p3.instance, "inventory-entity")
    task.spawn(function() -- line: 113
        -- upvalues: p3 (copy), default (copy)
        local v9 = p3.instance:WaitForChild("InventoryFolder", 10)

        if not v9 then
            default.Warn("[InventoryEntity] Timed out waiting for " .. p3.instance.Name .. ".InventoryFolder")

            return nil
        end

        p3.inventoryFolder = v9.Value
    end)
    p3.newInvFolderConn = p3.instance.ChildAdded:Connect(function(p4) -- line: 122
        -- upvalues: p3 (copy)
        local v10 = p4.Name == "InventoryFolder" and p4:IsA("ObjectValue")

        if v10 then
            local Value = p4.Value

            if Value ~= nil then
                Value = Value:IsA("Folder")
            end

            v10 = Value
        end

        if v10 then
            p3.inventoryFolder = p4.Value
        end
    end)
    p3.removedInvFolderConn = p3.instance.ChildRemoved:Connect(function(p5) -- line: 136
        -- upvalues: p3 (copy)
        if p5.Name == "InventoryFolder" and p5:IsA("ObjectValue") then
            p3.inventoryFolder = nil
        end
    end)
end

function self.getInventoryFolderName(_, p7) -- line: 142
    return p7.Name
end

function self.getEquippedValue(p8, p9) -- line: 145
    -- upvalues: self (copy)
    return self:findEquippedValue(p8.instance, p9)
end

function self.waitForEquippedValue(p10, p11, p12) -- line: 148
    -- upvalues: self (copy)
    local v11 = if p12 == nil then 5 else p12

    return p10.instance:WaitForChild(self:getEquippedValueName(p10.instance, p11), v11)
end

function self.findEquippedValue(_, p14, p15) -- line: 154
    -- upvalues: self (copy)
    return p14:FindFirstChild(self:getEquippedValueName(p14, p15))
end

function self.getEquippedValueName(_, p17, p18) -- line: 157
    -- upvalues: Players (copy), RunService (copy)
    local v12 = RunService:IsClient() and p17.Name ~= Players.LocalPlayer.Name

    if v12 then
        local v13 = Players:FindFirstChild(p17.Name)

        if v13 ~= nil then
            v13 = v13:IsA("Player")
        end

        v12 = v13 == true
    end

    if v12 then
        return "Public" .. p18
    end

    return p18
end

function self.findPrivateInventory(_, p20) -- line: 170
    -- upvalues: self (copy)
    local PlayerGui = p20:FindFirstChildOfClass("PlayerGui")

    if PlayerGui ~= nil then
        PlayerGui = PlayerGui:FindFirstChild(self.PRIVATE_INVENTORY_NAME)
    end

    return PlayerGui
end

function self.waitForLocalPrivateInventory(_, p22) -- line: 178
    -- upvalues: Players (copy), self (copy)
    local v14 = if p22 == nil then 10 else p22
    local v15 = Players.LocalPlayer:WaitForChild("PlayerGui", v14)

    if v15 ~= nil then
        v15 = v15:WaitForChild(self.PRIVATE_INVENTORY_NAME, v14)
    end

    return v15
end

function self.kill(p23) -- line: 189
    -- upvalues: Entity (copy)
    Entity.kill(p23)
    p23:cleanup()
end

function self.cleanup(p24) -- line: 193
    if p24.inventoryFolderLink then
        p24.inventoryFolderLink.Value = nil
    end

    if p24.handItemLink then
        p24.handItemLink.Value = nil
    end

    if p24.backbackLink then
        p24.backbackLink.Value = nil
    end

    local armorItemsLink = p24.armorItemsLink

    if armorItemsLink ~= nil then
        table.clear(armorItemsLink)
    end

    p24.inventoryFolder = nil

    local newInvFolderConn = p24.newInvFolderConn

    if newInvFolderConn ~= nil then
        newInvFolderConn:Disconnect()
    end

    local removedInvFolderConn = p24.removedInvFolderConn

    if removedInvFolderConn ~= nil then
        removedInvFolderConn:Disconnect()
    end
end

function self.waitForInventoryFolder(p25, p26) -- line: 219
    -- upvalues: default (copy)
    if p25.inventoryFolder then
        return p25.inventoryFolder
    end

    local v16 = p25.instance:WaitForChild("InventoryFolder", if p26 == nil then 5 else p26)

    if not v16 then
        default.Warn("[InventoryEntity] Timed out waiting for " .. p25.instance.Name .. ".InventoryFolder")

        return nil
    end

    local Value = v16.Value

    if not (if Value == nil then Value else Value:IsA("Folder")) then
        default.Warn("[InventoryEntity] " .. p25.instance.Name .. ".InventoryFolder does not reference a Folder")

        return nil
    end

    p25.inventoryFolder = Value

    return p25.inventoryFolder
end

function self.getInventoryFolder(p27) -- line: 244
    if p27.inventoryFolder then
        return p27.inventoryFolder
    end

    local InventoryFolder = p27.instance:FindFirstChild("InventoryFolder")

    p27.inventoryFolder = if InventoryFolder ~= nil then InventoryFolder.Value else InventoryFolder

    return p27.inventoryFolder
end

function self.inventoryFolderAddedEvent(p28, p29) -- line: 255
    -- upvalues: Maid (copy)
    local v17 = Maid.new()
    local t5 = {}

    local function v18(p30, p31) -- line: 258
        -- upvalues: p29 (copy), v17 (copy), t5 (copy)
        if p30.Name ~= "InventoryFolder" or not p30:IsA("ObjectValue") or t5[p30] ~= nil then
            return nil
        end

        t5[p30] = true

        local v19 = p30.Value

        v17:GiveTask(p30.Changed:Connect(function(p32) -- line: 270
            -- upvalues: v19 (ref), p29 (copy)
            if p32 == v19 then
                return nil
            end

            v19 = p32

            if if p32 == nil then p32 else p32:IsA("Folder") then
                p29(p32)
            end
        end))

        local v20

        if p31 then
            local v21 = v19

            if v21 ~= nil then
                v21 = v21:IsA("Folder")
            end

            v20 = v21
        else
            v20 = p31
        end

        if v20 then
            p29(v19)
        end
    end

    v17:GiveTask(p28.instance.ChildAdded:Connect(function(p33) -- line: 295
        -- upvalues: v18 (copy)
        return v18(p33, true)
    end))

    local InventoryFolder = p28.instance:FindFirstChild("InventoryFolder")

    if InventoryFolder then
        v18(InventoryFolder, false)
    end

    return v17
end

function self.getItemInHandClient(p34) -- line: 304
    local Children = p34.instance:GetChildren()

    local function v22(p35) -- line: 306
        if p35:GetAttribute("InvItem") == true and p35:GetAttribute("ArmorSlot") == nil then
            return p35:GetAttribute("IsBackpack") == nil
        end

        return false
    end

    for v23, v24 in Children do
        local _ = v23 - 1

        if (v24:GetAttribute("InvItem") == true and v24:GetAttribute("ArmorSlot") == nil and v24:GetAttribute("IsBackpack") == nil) == true then
            return v24
        end
    end

    return nil
end

function self.getItemInHand(p36) -- line: 320
    local HandInvItem = p36:getEquippedValue("HandInvItem")

    if HandInvItem ~= nil then
        HandInvItem = HandInvItem.Value
    end

    return HandInvItem
end

function self.getItemTypeInHand(p37) -- line: 327
    local HandInvItem = p37:getEquippedValue("HandInvItem")

    if HandInvItem ~= nil then
        HandInvItem = HandInvItem.Value

        if HandInvItem ~= nil then
            HandInvItem = HandInvItem.Name
        end
    end

    return HandInvItem
end

function self.getItemsFromArmorSlot(p38, p39) -- line: 337
    local Children = p38.instance:GetChildren()
    local t6 = {}
    local n2 = 0

    for v25, v26 in Children do
        local _ = v25 - 1

        if v26:GetAttribute("ArmorSlot") == p39 == true then
            n2 += 1
            t6[n2] = v26
        end
    end

    return t6
end

function self.getBackpack(p40) -- line: 354
    local Children = p40.instance:GetChildren()

    local function v27(p41) -- line: 356
        return p41:GetAttribute("IsBackpack") == true
    end

    local t7 = {}
    local n3 = 0

    for v28, v29 in Children do
        local _ = v28 - 1

        if v29:GetAttribute("IsBackpack") == true == true then
            n3 += 1
            t7[n3] = v29
        end
    end

    return t7
end

function self.getHandItemInstanceFromCharacter(p42) -- line: 371
    local v30 = p42:getItemInHand()

    if not v30 then
        return nil
    end

    local v31 = p42.instance:FindFirstChild(v30.Name)

    return if v31 and v31:IsA("Accessory") then v31 else nil
end

function self.getItemInstanceFromCharacter(p43, p44) -- line: 382
    local v32 = p43.instance:FindFirstChild(p44)

    return if v32 and v32:IsA("Accessory") then v32 else nil
end

function self.getItemInstanceFromArmorSlot(p45, p46) -- line: 389
    -- upvalues: default (copy)
    local v33 = p45:waitForEquippedValue("ArmorInvItem_" .. tostring(p46))

    if v33 then
        return v33.Value
    end

    default.Warn("[InventoryEntity] Timed out waiting for ArmorInvItem_" .. tostring(p46))

    return nil
end

function self.getAllDisplayedInventoryItems(p47) -- line: 397
    local Children = p47.instance:GetChildren()

    local function v34(p48) -- line: 399
        local v35 = p48:GetAttribute("InvItem") == true

        if not v35 then
            return v35
        end

        local IsBackpack = p48:GetAttribute("IsBackpack")

        if IsBackpack == 0 then
            IsBackpack = false
        elseif IsBackpack ~= IsBackpack or IsBackpack == "" then
            IsBackpack = false
        end

        return not IsBackpack
    end

    local t8 = {}
    local n4 = 0

    for v36, v37 in Children do
        local _ = v36 - 1
        local v38 = v37:GetAttribute("InvItem") == true

        if v38 then
            local IsBackpack = v37:GetAttribute("IsBackpack")

            if IsBackpack == 0 then
                IsBackpack = false
            elseif IsBackpack ~= IsBackpack or IsBackpack == "" then
                IsBackpack = false
            end

            v38 = not IsBackpack
        end

        if v38 == true then
            n4 += 1
            t8[n4] = v37
        end
    end

    return t8
end

function self.setAccessoryVisibility(p49, p50, p51) -- line: 419
    -- upvalues: ReplicatedStorage (copy), AccessoriesCovered (copy)
    local v39 = p49:getHumanoid()

    if v39 ~= nil then
        v39 = v39:GetAccessories()
    end

    if v39 == nil then
        v39 = {}
    end

    for _, v40 in v39 do
        local Handle = v40:FindFirstChild("Handle")
        local v41 = if Handle == nil then Handle else Handle:FindFirstChildOfClass("Attachment")

        if Handle and v41 and not ReplicatedStorage.Assets.Armor:FindFirstChild(v40.Name, true) and not ReplicatedStorage.Assets.ArmorTrims:FindFirstChild(v40.Name, true) and v40:GetAttribute("NoArmorHide") ~= true then
            local v42 = false

            for _, v43 in AccessoriesCovered[p50] do
                local v44 = string.lower(v41.Name)
                local v45 = string.lower(v43)

                v42 = string.match(v44, v45) ~= nil

                if v42 then
                    break
                end
            end

            if v42 then
                Handle.Transparency = p51 and 0 or 1
            end
        end
    end
end

function self.equipArmorTrim(p52, p53, p54, p55) -- line: 468
    -- upvalues: ReplicatedStorage (copy), ArmorTrimUtil (copy), AccessoryUtil (copy), WeldUtil (copy)
    local v46 = ReplicatedStorage:WaitForChild("Assets", 5)

    if v46 ~= nil then
        v46 = v46:WaitForChild("ArmorTrims", 5)

        if v46 ~= nil then
            v46 = v46:WaitForChild(p55.type, 5)
        end
    end

    if not v46 then
        return nil
    end

    local v47 = ArmorTrimUtil.createArmorTrims(p55.type, p55.color, p55.effectRank)
    local t9 = {}

    for _, v48 in v47 do
        for _, v49 in { "helmet", "chestplate", "boots" } do
            if table.find(string.split(p53.Name, "_"), v49) ~= nil and table.find(string.split(v48.Name, "_"), v49) ~= nil then
                v48:SetAttribute("ArmorSlot", p54)
                AccessoryUtil:addAccessory(p52.instance, v48)
                table.insert(t9, v48)
            end
        end
    end

    WeldUtil:weldCharacterAccessories(p52.instance)

    local t10 = {}
    local n5 = 0

    for v50, v51 in v47 do
        local _ = v50 - 1

        if table.find(t9, v51) == nil == true then
            n5 += 1
            t10[n5] = v51
        end
    end

    local function v52(p56) -- line: 508
        return p56:Destroy()
    end

    for v53, v54 in t10 do
        local _ = v53 - 1

        v54:Destroy()
    end
end

function self.equipArmorItem(p57, p58, p59, p60) -- line: 515
    -- upvalues: default (copy), Players (copy), ReplicatedStorage (copy), ArmorItemSkinUtil (copy), default2 (copy), SharedSyncEvents (copy), AccessoryUtil (copy), WeldUtil (copy)
    local v55 = SharedSyncEvents.EntityEquipArmorVisuals:fire(p57, p58, p59)
    local v56 = p57:getItemsFromArmorSlot(p59)

    local function v57(p61) -- line: 518
        return p61:Destroy()
    end

    for v58, v59 in v56 do
        local _ = v58 - 1

        v59:Destroy()
    end

    p57:setAccessoryVisibility(p59, false)

    if p60 then
        p57:equipArmorTrim(p58, p59, p60)
    end

    local PlayerFromCharacter = Players:GetPlayerFromCharacter(p57.instance)

    if PlayerFromCharacter ~= nil then
        PlayerFromCharacter = PlayerFromCharacter:GetAttribute("HasArmorEnchant")
    end

    local v60 = ArmorItemSkinUtil.getArmorFolderName(p58.Name, p58:GetAttribute("ItemSkin"), p59, PlayerFromCharacter == true)

    if not v55.hideArmor then
        local v61 = ReplicatedStorage:WaitForChild("Assets", 10)

        if v61 ~= nil then
            v61 = v61:WaitForChild("Armor", 10)
        end

        if v61 ~= nil then
            v61 = v61:WaitForChild(v60, 5)
        end

        if not v61 then
            default.Warn("[InventoryEntity] Timed out waiting for armor folder \"" .. v60 .. "\"")

            return nil
        end

        for _, child in v61:GetChildren() do
            local clone = child:Clone()

            clone:SetAttribute("ArmorSlot", p59)
            AccessoryUtil:addAccessory(p57.instance, clone)
            clone:AddTag("armor")
        end

        WeldUtil:weldCharacterAccessories(p57.instance)
    end

    if p57:isAlive() and Players.LocalPlayer.Character == p57.instance then
        local v62 = p57.instance:FindFirstChild("ArmorInvItem_" .. tostring(p59))

        if v62 then
            v62.Value = p58
            default2.Client:Get("SetArmorInvItem"):CallServerAsync({
                item = p58,
                armorSlot = p59
            }):andThen(function() -- line: 569
            end)
        end
    end
end

function self.unequipArmorSlot(p62, p63) -- line: 575
    -- upvalues: Players (copy), default2 (copy)
    local v63 = p62:getItemsFromArmorSlot(p63)

    local function v64(p64) -- line: 577
        return p64:Destroy()
    end

    for v65, v66 in v63 do
        local _ = v65 - 1

        v66:Destroy()
    end

    p62:setAccessoryVisibility(p63, true)

    if p62:isAlive() and Players.LocalPlayer.Character == p62.instance then
        local v67 = p62.instance:FindFirstChild("ArmorInvItem_" .. tostring(p63))

        if v67 then
            v67.Value = nil
            default2.Client:Get("SetArmorInvItem"):CallServerAsync({
                item = false,
                armorSlot = p63
            }):andThen(function() -- line: 594
            end)
        end
    end
end

function self.equipBackpack(p65, p66) -- line: 600
    -- upvalues: default (copy), Players (copy), ReplicatedStorage (copy), default2 (copy), AccessoryUtil (copy), WeldUtil (copy)
    local v68 = p65:getBackpack()

    local function v69(p67) -- line: 602
        return p67:Destroy()
    end

    for v70, v71 in v68 do
        local _ = v70 - 1

        v71:Destroy()
    end

    local v72 = ReplicatedStorage:WaitForChild("Items", 10)

    if v72 ~= nil then
        v72 = v72:WaitForChild(p66.Name, 5)
    end

    if not v72 then
        default.Warn("[InventoryEntity] Timed out waiting for backpack \"" .. p66.Name .. "\"")

        return nil
    end

    local clone = v72:Clone()

    clone:SetAttribute("IsBackpack", true)
    AccessoryUtil:addAccessory(p65.instance, clone)
    WeldUtil:weldCharacterAccessories(p65.instance)

    if p65:isAlive() and Players.LocalPlayer.Character == p65.instance then
        local BedWarsBackpackSlot = p65.instance:FindFirstChild("BedWarsBackpackSlot")

        if BedWarsBackpackSlot then
            BedWarsBackpackSlot.Value = p66
            default2.Client:Get("SetBackpackInvItem"):CallServerAsync({
                item = p66
            }):andThen(function() -- line: 630
            end)
        end
    end
end

function self.unequipBackpackSlot(p68) -- line: 636
    -- upvalues: Players (copy), default2 (copy)
    local v73 = p68:getBackpack()

    local function v74(p69) -- line: 638
        return p69:Destroy()
    end

    for v75, v76 in v73 do
        local _ = v75 - 1

        v76:Destroy()
    end

    if p68:isAlive() and Players.LocalPlayer.Character == p68.instance then
        local BedWarsBackpackSlot = p68.instance:FindFirstChild("BedWarsBackpackSlot")

        if BedWarsBackpackSlot then
            BedWarsBackpackSlot.Value = nil
            default2.Client:Get("SetBackpackInvItem"):CallServerAsync({
                item = false
            }):andThen(function() -- line: 652
            end)
        end
    end
end

function self.equipItem(p70, p71) -- line: 658
    -- upvalues: make (copy), Players (copy), ReplicatedStorage (copy), getItemMeta (copy), ItemUtil (copy), default2 (copy), SharedSyncEvents (copy), WeldUtil (copy)
    local v77 = p70:getAllDisplayedInventoryItems()

    local function v78(p72) -- line: 660
        p72:Destroy()
    end

    for v79, v80 in v77 do
        local _ = v79 - 1

        v80:Destroy()
    end

    local v81 = getItemMeta(p71.Name)
    local v82 = ItemUtil.getItemInstance(p71.Name, p71:GetAttribute("ItemSkin"))
    local v83 = if v82 then v82:Clone() else make("Accessory", {})

    v83.Name = p71.Name

    for v84, v85 in p71:GetAttributes() do
        v83:SetAttribute(v84, v85)
    end

    p71.AttributeChanged:Connect(function(p73) -- line: 674
        -- upvalues: p71 (copy), v83 (copy)
        v83:SetAttribute(p73, p71:GetAttribute(p73))
    end)

    if v81.armor then
        local Descendants = v83:GetDescendants()

        local function v86(p74) -- line: 679
            if p74:IsA("Attachment") then
                p74.Name = "RightGripAttachment"
            end
        end

        for v87, v88 in Descendants do
            local _ = v87 - 1

            if v88:IsA("Attachment") then
                v88.Name = "RightGripAttachment"
            end
        end
    end

    WeldUtil:weldAccessory(p70.instance, v83)

    if v81.additionalAccessories then
        for _, v89 in v81.additionalAccessories do
            local Items = ReplicatedStorage:FindFirstChild("Items")

            if Items ~= nil then
                Items = Items:FindFirstChild(v89)

                if Items ~= nil then
                    Items = Items:Clone()
                end
            end

            if Items then
                WeldUtil:weldAccessory(p70.instance, v83)
            end
        end
    end

    SharedSyncEvents.HandItemRendered:fire(v83, p71.Name, p70.instance)

    if p70:isAlive() and Players.LocalPlayer.Character == p70.instance and p70.instance:FindFirstChild("HandInvItem") then
        p70.instance.HandInvItem.Value = p71
        task.spawn(function() -- line: 713
            -- upvalues: p71 (copy), default2 (copy)
            default2.Client:Get("SetInvItem"):CallServerAsync({
                hand = p71
            }):andThen(function() -- line: 717
            end)
        end)
    end
end

function self.unequipItemInHand(p75) -- line: 724
    -- upvalues: Players (copy), default2 (copy)
    local v90 = p75:getItemInHandClient()

    if v90 ~= nil then
        v90:Destroy()
    end

    if p75:isAlive() and Players.LocalPlayer.Character == p75.instance and p75.instance:FindFirstChild("HandInvItem") then
        p75.instance.HandInvItem.Value = nil
        task.spawn(function() -- line: 734
            -- upvalues: default2 (copy)
            default2.Client:Get("SetInvItem"):CallServerAsync({
                hand = false
            }):andThen(function() -- line: 738
            end)
        end)
    end
end

function self.hideHandItem(p76) -- line: 745
    -- upvalues: Maid (copy)
    local v91 = Maid.new()
    local v92 = p76:getHandItemInstanceFromCharacter()

    if v92 then
        local t11 = {}
        local t12 = {}
        local Descendants = v92:GetDescendants()

        local function v93(p77) -- line: 754
            -- upvalues: t11 (copy), t12 (copy)
            if not (p77:IsA("Part") or p77:IsA("MeshPart")) then
                if p77:IsA("ParticleEmitter")
                    or p77:IsA("Smoke")
                    or p77:IsA("Fire")
                    or p77:IsA("Sparkles")
                    or p77:IsA("Trail")
                    or p77:IsA("Beam") then
                    t12[p77] = p77.Enabled
                    p77.Enabled = false
                end
            else
                t11[p77] = p77.Transparency
                p77.Transparency = 1
            end
        end

        for v94, v95 in Descendants do
            v93(v95, v94 - 1, Descendants)
        end

        v91:GiveTask(function() -- line: 770
            -- upvalues: t11 (copy), t12 (copy)
            local function v96(p78, p79) -- line: 771
                if (p79:IsA("Part") or p79:IsA("MeshPart")) and p79 and p79.Parent ~= nil then
                    p79.Transparency = p78
                end
            end

            for v97, v98 in t11 do
                if (v97:IsA("Part") or v97:IsA("MeshPart")) and v97 and v97.Parent ~= nil then
                    v97.Transparency = v98
                end
            end

            table.clear(t11)

            local function v99(p80, p81) -- line: 782
                if (p81:IsA("ParticleEmitter")
                    or p81:IsA("Smoke")
                    or p81:IsA("Fire")
                    or p81:IsA("Sparkles")
                    or p81:IsA("Trail")
                    or p81:IsA("Beam")) and p81 and p81.Parent ~= nil then
                    p81.Enabled = p80
                end
            end

            for v100, v101 in t12 do
                v99(v101, v100, t12)
            end

            table.clear(t12)
        end)
    end

    return v91
end

self.PRIVATE_INVENTORY_NAME = "PrivateInventory"

return {
    InventoryEntity = self
}
