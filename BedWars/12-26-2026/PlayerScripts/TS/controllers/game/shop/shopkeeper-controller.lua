-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local CollectionService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").CollectionService
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 10
        return "ShopkeeperController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 16
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 20
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "ShopkeeperController"
end

function self.KnitStart(p2) -- line: 24
    -- upvalues: KnitController (copy)
    KnitController.KnitStart(p2)
end

function self.getShopkeeperModel(_, p4, p5) -- line: 27
    -- upvalues: CollectionService (copy)
    if p4 == "item_shop" then
        local v3

        for v4, v5 in (CollectionService:GetTagged("BedwarsItemShop")) do
            local _ = v4 - 1

            if v5:GetAttribute("TeamId") == p5 == true then
                v3 = v5
                break
            end

            v3 = nil
        end

        if v3 ~= nil then
            v3 = v3:FindFirstChildWhichIsA("Model")
        end

        return v3
    end

    if p4 ~= "upgrade_shop" then
        return
    end

    local v6

    for v7, v8 in (CollectionService:GetTagged("TeamUpgradeShopkeeper")) do
        local _ = v7 - 1

        if v8:GetAttribute("GeneratorTeam") == p5 == true then
            v6 = v8
            break
        end

        v6 = nil
    end

    if v6 ~= nil then
        v6 = v6:FindFirstChildWhichIsA("Model")
    end

    return v6
end

KnitClient.CreateController(self.new())

return nil
