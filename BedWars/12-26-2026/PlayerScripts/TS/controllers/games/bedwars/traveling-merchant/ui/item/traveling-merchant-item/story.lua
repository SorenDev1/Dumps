-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local TravelingMerchantUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "traveling-merchant", "traveling-merchant-util").TravelingMerchantUtil
local TravelingMerchantItemPopup = RuntimeLib.import(script, script.Parent, "traveling-merchant-item").TravelingMerchantItemPopup

return function(p1) -- line: 9
    -- upvalues: make (copy), src (copy), Workspace (copy), ItemType (copy), TravelingMerchantUtil (copy), TravelingMerchantItemPopup (copy)
    local v1 = make("MeshPart", {
        Position = Vector3.new(0, 0, 0),
        Size = Vector3.new(1, 1, 1),
        Anchored = true,
        CanCollide = false,
        CanTouch = false,
        Parent = Workspace
    })
    local v2 = TravelingMerchantUtil:getShopItemByItemType(ItemType.APPLE)
    local v3 = src.mount(src.createElement(TravelingMerchantItemPopup, {
        merchantItemInstance = v1,
        merchantItem = v2
    }), p1)

    return function() -- line: 27
        -- upvalues: v1 (copy), v3 (copy), src (copy)
        src.unmount(v3)
        v1:Destroy()
    end
end
