-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Reflect = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Reflect
local t = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "t", "lib", "ts").t
local GameComponent = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").GameComponent
local Component = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "components", "out").Component
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.ITEM_SHOP = "item_shop"
t1.item_shop = "ITEM_SHOP"

local self2 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 23
        return "ShopComponent"
    end,
    __index = GameComponent
})

self2.__index = self2

function self2.new(...) -- line: 29
    -- upvalues: self2 (copy)
    local self = setmetatable({}, self2)

    return self:constructor(...) or self
end

function self2.constructor(p1, ...) -- line: 33
    -- upvalues: GameComponent (copy)
    GameComponent.constructor(p1, ...)
    p1.shopItems = nil
end

function self2.onStart(_) -- line: 37
end

function self2.getTag(_) -- line: 39
    return "ShopComponent"
end

function self2.setShopItems(p4, p5) -- line: 42
    p4.shopItems = p5
    p4:sendShopItemsUpdate()
end

function self2.getShopItems(p6) -- line: 46
    return p6.shopItems
end

function self2.getShopItem(p7, p8) -- line: 49
    local shopItems = p7.shopItems

    if shopItems ~= nil then
        local v4

        for v5, v6 in shopItems do
            local _ = v5 - 1

            if v6.itemType == p8 == true then
                v4 = v6
                break
            end

            v4 = nil
        end

        shopItems = v4
    end

    return shopItems
end

function self2.waitForShopModel(p9) -- line: 68
    local Model = p9.instance:FindFirstChildWhichIsA("Model")

    while not Model do
        p9.instance.DescendantAdded:Wait()
        Model = p9.instance:FindFirstChildWhichIsA("Model")
    end

    return Model
end

function self2.sendShopItemsUpdate(p10) -- line: 76
    -- upvalues: RunService (copy), default (copy)
    if not RunService:IsServer() then
        return
    end

    default.Server:Get("BedwarsShopItemsUpdate"):SendToAllPlayers({
        shopId = p10.attributes.Id,
        shopItems = p10.shopItems or {}
    })
end

Reflect.defineMetadata(self2, "identifier", "shared/components/shop-component@ShopComponent")
Reflect.defineMetadata(self2, "flamework:implements", { "$:flamework@OnStart" })

local t8 = {
    tag = "ShopComponent"
}

t8.defaults = {
    Id = "",
    TeamId = "global",
    DisableShopOverrides = false,
    BlockPosition = Vector3.new()
}
t8.attributes = {
    Id = t.string,
    BlockPosition = t.Vector3,
    TeamId = t.string,
    ShopType = t.optional(t.string),
    DisableShopOverrides = t.optional(t.boolean),
    ShopOwner = t.optional(t.number)
}
t8.instanceGuard = t.instanceIsA("Part")
Reflect.decorate(self2, "$c:init@Component", Component, { t8 })

return {
    BedwarsShopType = self,
    default = self2
}
