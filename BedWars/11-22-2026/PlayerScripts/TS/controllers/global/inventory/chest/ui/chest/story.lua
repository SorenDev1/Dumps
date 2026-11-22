-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local HotbarApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "hotbar", "ui", "hotbar-app").HotbarApp
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local ChestInventoryApp = RuntimeLib.import(script, script.Parent, "chest-inventory-app").ChestInventoryApp

local function createItem(p1, p2) -- line: 11
    -- upvalues: make (copy), Workspace (copy)
    local v1 = if p2 == nil then 1 else p2
    local v2 = make("Accessory", {
        Name = p1,
        Children = {
            make("Part", {
                Name = "Handle",
                Size = Vector3.new(0.8, 0.8, 0.8),
                Material = Enum.Material.SmoothPlastic,
                CFrame = CFrame.new(),
                Children = {
                    make("Attachment", {
                        Name = "RightGripAttachment",
                        CFrame = CFrame.new()
                    })
                }
            })
        }
    })

    v2:SetAttribute("InvItem", true)
    v2:SetAttribute("Amount", v1)
    v2:SetAttribute("AddedToBackpackTime", Workspace:GetServerTimeNow())

    return v2
end

return function(p3) -- line: 33
    -- upvalues: src (copy), HotbarApp (copy), CreateRoduxApp (copy), ClientStore (copy), ItemType (copy), ChestInventoryApp (copy), createItem (copy)
    local v3 = CreateRoduxApp("ChestInventory", ChestInventoryApp, {}, {}, {
        Parent = p3
    })
    local v4 = CreateRoduxApp("Hotbar", HotbarApp, {}, {}, {
        Parent = p3
    })

    ClientStore:dispatch({
        type = "InventoryAddItem",
        tool = createItem(ItemType.STONE)
    })
    ClientStore:dispatch({
        type = "InventoryAddItem",
        tool = createItem(ItemType.STONE_BRICK, 5)
    })
    ClientStore:dispatch({
        type = "InventoryAddItem",
        tool = createItem(ItemType.WOOL_RED, 4)
    })
    ClientStore:dispatch({
        type = "InventoryAddItem",
        tool = createItem(ItemType.WOOL_WHITE, 20)
    })
    ClientStore:dispatch({
        type = "InventoryAddItem",
        tool = createItem(ItemType.WOOL_BLUE, 45)
    })

    return function() -- line: 72
        -- upvalues: v3 (copy), v4 (copy), src (copy)
        src.unmount(v3)
        src.unmount(v4)
    end
end
