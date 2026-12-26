-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitServer = src.KnitClient, src.KnitServer
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local RunService, Workspace = services.RunService, services.Workspace
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local BedwarsShopFilter = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "bedwars-shop-types").BedwarsShopFilter
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 15
        return "PvPArenaShopFilter"
    end,
    __index = BedwarsShopFilter
})

self.__index = self

function self.new(...) -- line: 21
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 25
    -- upvalues: BedwarsShopFilter (copy)
    BedwarsShopFilter.constructor(p1, ...)
end

function self.apply(p2, p3, p4) -- line: 28
    -- upvalues: Workspace (copy), GameType (copy)
    local GameType2 = Workspace:GetAttribute("GameType")

    if not GameType2 or GameType2 ~= GameType.PVP_ARENA then
        return p4
    end

    local v3 = p2:getInvalidItems(p4, p3)
    local t4 = {}
    local n1 = 0

    for v4, v5 in p4 do
        local _ = v4 - 1
        local itemType = v5.itemType

        if table.find(v3, itemType) == nil == true then
            n1 += 1
            t4[n1] = v5
        end
    end

    return t4
end

function self.getInvalidItems(_, p6, p7) -- line: 51
    -- upvalues: KnitClient (copy), KnitServer (copy), RunService (copy)
    local t5 = {}
    local v6, v7

    if RunService:IsServer() then
        v7 = {}

        local v8 = KnitServer.Services.PvpArenaAugmentSelectionService:getPlayerAugmentSelectionMap()[p7]

        if v8 == nil then
            v8 = {}
        end

        for _, v9 in v8 do
            v7[v9] = true
        end

        v6 = v7
    end

    if RunService:IsClient() then
        v7 = KnitClient.Controllers.PvpArenaAugmentSelectionController:getLocalPlayerAugmentSelections()
        v6 = v7
    end

    if v7 then
        t5 = {}

        local v10 = #t5

        local function v11(p8) -- line: 74
            -- upvalues: v6 (ref)
            local v12 = false
            local v13 = v6

            for v14 in v13 do
                local ignoreByPlayerAugment = p8.ignoreByPlayerAugment

                if ignoreByPlayerAugment ~= nil then
                    ignoreByPlayerAugment = table.find(ignoreByPlayerAugment, v14) ~= nil
                end

                if ignoreByPlayerAugment then
                    v12 = true
                end
            end

            return v12
        end

        local t7 = {}
        local n2 = 0

        for v15, v16 in p6 do
            if v11(v16, v15 - 1, p6) == true then
                n2 += 1
                t7[n2] = v16
            end
        end

        local function v17(p9) -- line: 103
            return p9.itemType
        end

        local v19 = table.create(#t7)

        for v20, v21 in t7 do
            local _ = v20 - 1

            v19[v20] = v21.itemType
        end

        table.move(v19, 1, #v19, v10 + 1, t5)
    end

    return t5
end

return {
    PvPArenaShopFilter = self,
    default = self.new()
}
