-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local HttpService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").HttpService
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local t1 = {
    ItemType.IRON,
    ItemType.DIAMOND,
    ItemType.EMERALD
}

return {
    GARGOYLE_INVENTORY_ATTRIBUTE = "GargoyleInventory",
    readInventory = function(p1) -- readInventory | line: 9
        -- upvalues: HttpService (copy)
        local GargoyleInventory = p1:GetAttribute("GargoyleInventory")
        local t2 = {}

        if type(GargoyleInventory) == "string" then
            local function v1() -- line: 15
                -- upvalues: GargoyleInventory (copy), HttpService (copy)
                return HttpService:JSONDecode(GargoyleInventory)
            end

            local ok, result = pcall(v1)

            if ok and type(result) == "table" then
                for v2, v3 in pairs(result) do
                    t2[v2] = v3
                end
            end
        end

        return t2
    end,
    DISPLAYED_ITEM_TYPES = t1
}
