-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 15
        return "ClanShopController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 21
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 25
    -- upvalues: KnitController (copy), default (copy)
    KnitController.constructor(p1)
    p1.Name = "ClanShopController"
    p1.clansRemotes = default.Client:GetNamespace("Clans")
end

function self.KnitStart(p2) -- line: 30
    -- upvalues: KnitController (copy), ClientStore (copy)
    KnitController.KnitStart(p2)
    p2.clansRemotes:Get("ShopDataUpdate"):Connect(function(p3) -- line: 32
        -- upvalues: ClientStore (copy)
        ClientStore:dispatch({
            type = "ClanSetShopData",
            clanContributionCoins = p3.clanContributionCoins,
            weekPurchaseHistory = p3.weekPurchaseHistory
        })
    end)
end

function self.purchaseItem(p4, p5) -- line: 40
    -- upvalues: AudioCategory (copy), AudioManager (copy), ClientStore (copy), GameSound (copy)
    local v3 = p4.clansRemotes:Get("ShopPurchase"):CallServerAsync(p5):andThen(function(p6) -- line: 42
        return p6 or {
            success = false
        }
    end)

    v3:andThen(function(p7) -- line: 48
        -- upvalues: p5 (copy), AudioCategory (copy), AudioManager (copy), ClientStore (copy), GameSound (copy)
        if p7.success then
            AudioManager:playAudio(GameSound.BEDWARS_UPGRADE_SUCCESS, {
                category = AudioCategory.UI
            })

            local t4 = {}
            local clanContributionShop = ClientStore:getState().Clans.clanContributionShop

            if if clanContributionShop == nil then clanContributionShop else clanContributionShop.weekPurchaseHistory then
                t4 = {}

                local v4 = #t4
                local weekPurchaseHistory = clanContributionShop.weekPurchaseHistory

                table.move(weekPurchaseHistory, 1, #weekPurchaseHistory, v4 + 1, t4)
            end

            table.insert(t4, {
                itemType = p5
            })
            ClientStore:dispatch({
                type = "ClanSetShopData",
                clanContributionCoins = p7.newBalance,
                weekPurchaseHistory = t4
            })
        end
    end)

    return v3
end

function self.requestClanShopData(p8) -- line: 83
    -- upvalues: ClientStore (copy)
    local v5 = p8.clansRemotes:WaitFor("RequestShopData"):andThen(function(p9) -- line: 85
        return p9:CallServerAsync()
    end)

    v5:andThen(function(p10) -- line: 89
        -- upvalues: ClientStore (copy)
        if not p10 then
            return nil
        end

        ClientStore:dispatch({
            type = "ClanSetShopData",
            clanContributionCoins = p10.clanContributionCoins,
            weekPurchaseHistory = p10.weekPurchaseHistory
        })
    end)

    return v5
end

KnitClient.CreateController(self.new())

return nil
