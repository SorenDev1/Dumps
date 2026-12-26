-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local DeviceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").DeviceUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitServer = src.KnitClient, src.KnitServer
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local StudioQueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "_config", "studio-config-override").StudioQueueType
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local BEGINNER_TUTORIAL_SHOP_ITEMS = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "tutorial", "beginner-tutorial-shop").BEGINNER_TUTORIAL_SHOP_ITEMS
local BedwarsShopFilter = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "bedwars-shop-types").BedwarsShopFilter
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "BeginnerTutorialShopFilter"
    end,
    __index = BedwarsShopFilter
})

self.__index = self

function self.new(...) -- line: 22
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 26
    -- upvalues: BedwarsShopFilter (copy)
    BedwarsShopFilter.constructor(p1, ...)
end

function self.apply(_, _, p4) -- line: 29
    -- upvalues: DeviceUtil (copy), KnitClient (copy), KnitServer (copy), RunService (copy), StudioQueueType (copy), QueueType (copy), BEGINNER_TUTORIAL_SHOP_ITEMS (copy)
    local v3

    if DeviceUtil.isHoarceKat() then
        v3 = StudioQueueType
    elseif RunService:IsServer() then
        v3 = KnitServer.Services.MatchService:getMatchConfig()

        if v3 ~= nil then
            v3 = v3.queueType
        end
    elseif RunService:IsClient() then
        v3 = KnitClient.Controllers.MatchController:getQueueType()
    end

    if not v3 or v3 ~= QueueType.BEGINNER_TUTORIAL then
        return p4
    end

    local function v4(p5) -- line: 48
        -- upvalues: BEGINNER_TUTORIAL_SHOP_ITEMS (copy)
        local itemType = p5.itemType

        return table.find(BEGINNER_TUTORIAL_SHOP_ITEMS, itemType) ~= nil
    end

    local t4 = {}
    local n1 = 0

    for v5, v6 in p4 do
        local _ = v5 - 1
        local itemType = v6.itemType

        if table.find(BEGINNER_TUTORIAL_SHOP_ITEMS, itemType) ~= nil == true then
            n1 += 1
            t4[n1] = v6
        end
    end

    return t4
end

return {
    BeginnerTutorialShopFilter = self,
    default = self.new()
}
