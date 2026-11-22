-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ResetTime = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ResetTime
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "mockdatastoreservice", "out")
local HttpService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").HttpService
local LoggerProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "log", "logger-provider").LoggerProvider
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 21
        return "AuctionsDao"
    end
})

self.__index = self

function self.new(...) -- line: 26
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 30
    -- upvalues: out (copy), LoggerProvider (copy)
    p1.auctionsDataStore = out:GetDataStore("Auctions")
    p1.logger = LoggerProvider.getLogger("AuctionsDao")
end

function self.getAllLiveAuctions(p2) -- line: 34
    -- upvalues: RuntimeLib (copy)
    return RuntimeLib.Promise.new(function(p3) -- line: 35
        -- upvalues: p2 (copy)
        local ActiveAuctions = p2.auctionsDataStore:GetAsync("ActiveAuctions")

        if ActiveAuctions ~= nil then
            local auctions = ActiveAuctions.auctions

            local function v3(p4) -- line: 40
                return p4.endEpochTime > os.time()
            end

            ActiveAuctions = {}

            local n1 = 0

            for v4, v5 in auctions do
                local _ = v4 - 1

                if v3(v5) == true then
                    n1 += 1
                    ActiveAuctions[n1] = v5
                end
            end
        end

        if ActiveAuctions == nil then
            ActiveAuctions = {}
        end

        return p3(ActiveAuctions)
    end)
end

function self.createAuction(p5, p6, p7, p8) -- line: 62
    -- upvalues: RuntimeLib (copy), ResetTime (copy), HttpService (copy)
    if #p6 == 0 then
        return RuntimeLib.Promise.resolve(nil)
    end

    local v6 = ResetTime.new(p8.startEpochTime):getCurrentStartTime(p8.resetInterval)
    local t4 = {
        id = HttpService:GenerateGUID(false),
        startEpochTime = v6,
        activeItemsIds = p6,
        auctionType = p7,
        endEpochTime = v6 + p8.resetInterval
    }

    return RuntimeLib.Promise.new(function(p9) -- line: 74
        -- upvalues: p5 (copy), t4 (copy)
        p5.auctionsDataStore:UpdateAsync("ActiveAuctions", function(p10) -- line: 75
            -- upvalues: t4 (copy)
            if p10 == nil then
                return {
                    auctions = { t4 }
                }, nil, nil
            end

            table.insert(p10.auctions, t4)

            return p10, nil, nil
        end)

        return p9(t4)
    end)
end

function self.updateActiveAuctions(p11, p12) -- line: 88
    -- upvalues: RuntimeLib (copy)
    return RuntimeLib.Promise.new(function(p13) -- line: 89
        -- upvalues: p11 (copy), p12 (copy)
        return p13((p11.auctionsDataStore:UpdateAsync("ActiveAuctions", function(p14) -- line: 90
            -- upvalues: p12 (copy)
            return p12(p14 or {
                auctions = {}
            }), nil, nil
        end)))
    end)
end

function self.createExpiredAuction(p15, p16) -- line: 101
    -- upvalues: RuntimeLib (copy)
    return RuntimeLib.Promise.new(function(p17) -- line: 102
        -- upvalues: p15 (copy), p16 (copy)
        p15.auctionsDataStore:UpdateAsync("ExpiredAuctions", function(p18) -- line: 103
            -- upvalues: p16 (copy)
            p18 = p18 or {
                auctions = {}
            }
            table.insert(p18.auctions, p16)

            return p18, nil, nil
        end)

        return p17()
    end)
end

function self.createAuctionItem(p19, p20, p21) -- line: 117
    -- upvalues: RuntimeLib (copy), HttpService (copy)
    local v9 = HttpService:GenerateGUID(false)
    local v10 = "auction-item-" .. v9
    local t5 = {
        currentBid = p21.startingBid,
        definition = p21,
        auctionType = p20,
        id = v9,
        winningBids = {},
        maxWinningBids = p21.maxWinningBids
    }

    return RuntimeLib.Promise.new(function(p22) -- line: 128
        -- upvalues: p19 (copy), v9 (copy), v10 (copy), t5 (copy)
        p19.auctionsDataStore:SetAsync(v10, t5)

        return p22(v9)
    end)
end

function self.getAuctionItems(p23, p24, p25) -- line: 133
    local v11 = p25

    if p25 == nil then
        v11 = 5
    end

    local t6 = {}
    local activeItemsIds = p24.activeItemsIds

    local function v12(p26) -- line: 139
        -- upvalues: v11 (ref), p23 (copy), t6 (copy)
        local elapsed = os.clock()
        local v13, v14 = p23:getAuctionItem(p26):await()

        if v13 and v14 then
            table.insert(t6, v14)
        end

        local v15 = os.clock() - elapsed

        if v15 < v11 then
            task.wait(v11 - v15)
        end
    end

    for v16, v17 in activeItemsIds do
        v12(v17, v16 - 1, activeItemsIds)
    end

    return t6
end

function self.getAuctionItem(p27, p28) -- line: 155
    -- upvalues: RuntimeLib (copy)
    local v18 = "auction-item-" .. p28

    return RuntimeLib.Promise.new(function(p29) -- line: 157
        -- upvalues: p27 (copy), v18 (copy)
        return p29((p27.auctionsDataStore:GetAsync(v18)))
    end)
end

function self.updateAuctionItem(p30, p31, p32) -- line: 161
    -- upvalues: RuntimeLib (copy)
    local v19 = "auction-item-" .. p31

    return RuntimeLib.Promise.new(function(p33) -- line: 163
        -- upvalues: p30 (copy), p32 (copy), v19 (copy)
        return p33((p30.auctionsDataStore:UpdateAsync(v19, function(p34) -- line: 164
            -- upvalues: p32 (copy)
            return p32(p34), nil, nil
        end)))
    end)
end

return {
    AuctionsDao = self
}
