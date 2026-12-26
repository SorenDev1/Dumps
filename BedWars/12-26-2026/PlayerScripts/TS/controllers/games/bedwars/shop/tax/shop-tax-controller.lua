-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "ShopTaxController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 18
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 22
    -- upvalues: KnitController (copy), default (copy)
    KnitController.constructor(p1)
    p1.Name = "ShopTaxController"
    p1.taxStateUpdateEvent = default.Client:Get("UpdateShopTaxState")
    p1.hasTax = false
    p1.taxedItems = {}
    p1.addedTaxMap = {}
end

function self.KnitStart(p2) -- line: 30
    -- upvalues: v1 (copy), KnitController (copy), ClientStore (copy)
    KnitController.KnitStart(p2)
    p2.taxStateUpdateEvent:Connect(function(p3) -- line: 32
        -- upvalues: p2 (copy), v1 (copy), ClientStore (copy)
        p2.hasTax = p3.taxState
        p2.addedTaxMap = p3.addedTax
        p2.taxedItems = v1.keys(p3.addedTax)
        ClientStore:dispatch({
            type = "IncrementTaxState"
        })
    end)
end

function self.getAddedTax(p4, p5) -- line: 41
    local v4 = p4.addedTaxMap[p5]

    if v4 == nil then
        v4 = 0
    end

    return v4
end

function self.getTaxedItems(p6) -- line: 50
    return p6.taxedItems
end

function self.isTaxed(p7) -- line: 53
    return p7.hasTax
end

KnitClient.CreateController(self.new())

return nil
