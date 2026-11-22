-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local RandomUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").RandomUtil
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out")
local default, Logger = out.default, out.Logger
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local ReplicatedStorage = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").ReplicatedStorage
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local waitForItemsSetupAsync, getItemInstance
local t1 = {}

function t1.createItemInstance(p1, p2, p3) -- line: 15
    -- upvalues: Logger (copy), make (copy), waitForItemsSetupAsync (ref), getItemInstance (ref)
    local v1 = p3
    local v2 = if p2 == nil then 1 else p2

    if p3 == nil then
        v1 = ""
    end

    waitForItemsSetupAsync():timeout(5):catch(function(p4) -- line: 22
        -- upvalues: v1 (ref), p1 (copy), Logger (copy)
        Logger:default():Warn("CreateItemInstance failed to create for " .. p1 .. " " .. v1 .. ". " .. tostring(p4))
    end):expect()

    local v3 = getItemInstance(p1, v1)
    local v4 = if v3 then v3:Clone() else make("Accessory", {})

    v4.Name = p1
    v4:SetAttribute("Amount", v2)

    if v1 ~= "" and v1 ~= nil then
        v4:SetAttribute("ItemSkin", v1)
    end

    return v4
end

function t1.createInventoryItem(p5, p6, p7) -- line: 40
    -- upvalues: Logger (copy), make (copy), ReplicatedStorage (copy), waitForItemsSetupAsync (ref), getItemInstance (ref)
    local v6 = p7
    local v7 = if p6 == nil then 1 else p6

    if p7 == nil then
        v6 = ""
    end

    local ItemsReady = ReplicatedStorage:FindFirstChild("ItemsReady")

    if ItemsReady ~= nil then
        ItemsReady = ItemsReady.Value
    end

    if not ItemsReady then
        waitForItemsSetupAsync():timeout(5):catch(function(p8) -- line: 54
            -- upvalues: v6 (ref), p5 (copy), Logger (copy)
            Logger:default():Warn("CreateInventoryItem failed to create for " .. p5 .. " " .. v6 .. ". " .. tostring(p8))
        end):expect()
    end

    local v8 = getItemInstance(p5, v6)
    local v9 = make("Accessory", {
        Name = p5
    })

    if v8 then
        for v10, v11 in v8:GetAttributes() do
            v9:SetAttribute(v10, v11)
        end

        for _, v12 in v8:GetTags() do
            v9:AddTag(v12)
        end
    end

    v9:SetAttribute("Amount", v7)

    if v6 ~= "" then
        v9:SetAttribute("ItemSkin", v6)
    end

    return v9
end

function t1.isItemsSetupReady() -- line: 78
    -- upvalues: ReplicatedStorage (copy)
    return ReplicatedStorage:FindFirstChild("ItemsReady").Value
end

function waitForItemsSetupAsync() -- line: 83
    -- upvalues: RuntimeLib (copy), default (copy), ReplicatedStorage (copy)
    return RuntimeLib.Promise.new(function(p9) -- line: 84
        -- upvalues: default (copy), ReplicatedStorage (copy)
        local v14 = ReplicatedStorage:WaitForChild("ItemsReady", 10)

        if not v14 then
            default.Warn("[ItemUtil] Timed out waiting for ReplicatedStorage.ItemsReady")
            p9(false)

            return nil
        end

        if v14.Value then
            p9(v14.Value)
        else
            p9((v14.Changed:Wait()))
        end
    end)
end

t1.waitForItemsSetupAsync = waitForItemsSetupAsync

function getItemInstance(p10, p11) -- line: 100
    -- upvalues: ReplicatedStorage (copy)
    local Items = ReplicatedStorage:FindFirstChild("Items")

    if p11 ~= "" and p11 ~= nil then
        local v15 = if Items == nil then Items else Items:FindFirstChild(p11)

        if v15 then
            return v15
        end
    end

    if Items ~= nil then
        Items = Items:FindFirstChild(p10)
    end

    return Items
end

t1.getItemInstance = getItemInstance

function t1.waitForItemInstance(p12, p13) -- line: 119
    -- upvalues: ReplicatedStorage (copy)
    local v16 = ReplicatedStorage:WaitForChild("Items", 3)

    if v16 == nil then
        return v16
    end

    return (v16:WaitForChild(if p13 == nil then p12 else p13, 3))
end

function t1.getDisplayName(p14) -- line: 131
    -- upvalues: getItemMeta (copy)
    local displayName = getItemMeta(p14).displayName

    if displayName == nil then
        displayName = tostring(p14)
    end

    return displayName
end

local t2 = {
    ItemType.WOOL_BLUE,
    ItemType.WOOL_CYAN,
    ItemType.WOOL_GREEN,
    ItemType.WOOL_ORANGE,
    ItemType.WOOL_PINK,
    ItemType.WOOL_PURPLE,
    ItemType.WOOL_RED,
    ItemType.WOOL_WHITE,
    ItemType.WOOL_YELLOW
}

function t1.getRandomWoolColor() -- line: 146
    -- upvalues: RandomUtil (copy), t2 (copy)
    return RandomUtil.fromList(unpack(t2))
end

function t1.cloneItemIntoModel(p15) -- line: 151
    -- upvalues: make (copy)
    local v17 = make("Model", {
        Name = p15.Name
    })

    for v18, child in (p15:GetChildren()) do
        local _ = v18 - 1

        child:Clone().Parent = v17
    end

    local Descendants = v17:GetDescendants()

    local function v19(p16) -- line: 164
        if p16:IsA("Trail") then
            p16.Enabled = true
        end

        if p16:IsA("BasePart") then
            p16.Anchored = false
            p16.CanCollide = false
        end
    end

    for v20, v21 in Descendants do
        local _ = v20 - 1

        if v21:IsA("Trail") then
            v21.Enabled = true
        end

        if v21:IsA("BasePart") then
            v21.Anchored = false
            v21.CanCollide = false
        end
    end

    v17.PrimaryPart = v17:FindFirstChildWhichIsA("BasePart")

    return v17
end

return {
    ItemUtil = t1
}
