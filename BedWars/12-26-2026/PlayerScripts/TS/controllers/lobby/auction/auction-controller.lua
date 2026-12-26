-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local getAuctionBidCurrencyMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "auction", "auction-bid-currencies").getAuctionBidCurrencyMeta
local AuctionBidUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "auction", "auction-bid-utils").AuctionBidUtils
local BidErrorKind = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "auction", "auction-types").BidErrorKind
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local RewardUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward", "reward-utils").RewardUtils
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "AuctionController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 24
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 28
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "AuctionController"
    p1.cooldown = {}
end

function self.KnitStart(p2) -- line: 33
    -- upvalues: KnitController (copy)
    KnitController.KnitStart(p2)
end

function self.validateClanAuctionBid(p3, p4, p5, p6) -- line: 36
    -- upvalues: Workspace (copy), ClientStore (copy), getAuctionBidCurrencyMeta (copy), AuctionBidUtils (copy)
    local v3 = p3:getBidderIdKey(p6)

    if p3.cooldown[v3] == nil then
        local v4 = ClientStore:getState().Clans.auctionItems[p4]

        if not v4 then
            return {
                success = false,
                message = "Auction item not found."
            }
        end

        if not AuctionBidUtils.isValidAmount(p5) then
            return {
                success = false,
                message = "Enter a positive whole-number bid."
            }
        end

        if p5 < v4.currentBid then
            return {
                success = false,
                message = "Bid must be greater or equal to the current bid (" .. AuctionBidUtils.formatAmount(v4.currentBid) .. ")."
            }
        end

        local name = getAuctionBidCurrencyMeta(v4.definition.bidCurrency).name
        local v5 = ClientStore:getState()
        local bidCurrency = v4.definition.bidCurrency
        local n1 = 0

        if bidCurrency == "ClanContributionCoin" then
            local clanContributionShop = v5.Clans.clanContributionShop

            if clanContributionShop ~= nil then
                clanContributionShop = clanContributionShop.clanContributionCoins
            end

            n1 = if clanContributionShop ~= nil then clanContributionShop else 0
        elseif bidCurrency == "ClanWarCrystal" then
            local myClan = v5.Clans.myClan

            if myClan ~= nil then
                myClan = myClan.clanWarCoins
            end

            n1 = if myClan ~= nil then myClan else 0
        elseif bidCurrency == "BedCoins" then
            local bedCoins = v5.Bedwars.bedCoins

            if bedCoins == nil then
                bedCoins = 0
            end

            n1 = bedCoins
        end

        local v6 = math.floor(n1)

        if v6 < p5 then
            return {
                success = false,
                message = "Not enough " .. name .. ". You have " .. AuctionBidUtils.formatAmount(v6) .. "."
            }
        end

        return {
            success = true
        }
    end

    local v7 = p3.cooldown[v3]

    if v7 == nil then
        v7 = 0
    end

    return {
        success = false,
        message = "You must wait " .. tostring((math.max(0, (math.round(v7 - Workspace:GetServerTimeNow()))))) .. " seconds before placing another bid."
    }
end

function self.openBidModal(p7, p8, p9, p10) -- line: 125
    -- upvalues: Flamework (copy), ClientStore (copy), BedwarsAppIds (copy), getAuctionBidCurrencyMeta (copy), AuctionBidUtils (copy), BidErrorKind (copy), RewardUtils (copy)
    local v11 = p7:validateClanAuctionBid(p8, p9, p10)
    local v12 = p7:getBidderIdKey(p10)

    if not v11.success then
        p7:handleBidResult(v11, v12)

        return nil
    end

    local v13 = ClientStore:getState().Clans.auctionItems[p8]

    if v13 then
        local v14 = if v13 == nil then v13 else v13.definition.reward
        local v15 = RewardUtils.getRewardName(v14)
        local name = getAuctionBidCurrencyMeta(v13.definition.bidCurrency).name

        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.CONFIRMATION_MODAL, {
            Title = "Place Bid",
            Body = "Are you sure you want to place a bid for <font color=\"" .. "#55FFFF" .. "\">" .. AuctionBidUtils.formatAmount(p9) .. " " .. name .. "</font> for <font color=\"" .. "#55FFFF" .. "\">" .. v15 .. "</font>\n<font color=\"#AAAAAA\">[Warning] Placing this bid will deduct your bid currency immediately. You'll be refunded if you lose, or refunded the difference if your max bid exceeds the winning bid amount.</font>",
            TextBodyProps = {
                RichText = true,
                TextWrapped = true,
                TextScaled = false,
                TextSize = 18
            },
            SecondaryBtnProps = {
                Text = "CANCEL"
            },
            PrimaryBtnProps = {
                Text = "PLACE BID"
            },
            OnPrimaryBtnClick = function(p11) -- OnPrimaryBtnClick | line: 166
                -- upvalues: p7 (copy), p8 (copy), p9 (copy), p10 (copy), v12 (copy), Flamework (copy), BedwarsAppIds (copy), BidErrorKind (copy)
                p11(true)
                p7:requestPlaceBid(p8, p9, p10):andThen(function(p12) -- line: 169
                    -- upvalues: p7 (copy), v12 (copy), BidErrorKind (copy)
                    p12 = p12 or {
                        success = false,
                        timeout = 0
                    }

                    local success, timeout, errorKind = p12.success, p12.timeout, p12.errorKind
                    local t5

                    if success then
                        t5 = {
                            success = true,
                            message = "Bid Placed"
                        }
                    else
                        local v18 = "Failed to place bid. Please try again."

                        if errorKind == BidErrorKind.InvalidBidAmount then
                            v18 = "Enter a positive whole-number bid."
                        elseif errorKind == BidErrorKind.BidTooLow then
                            v18 = "Bid is under the minimum bid."
                        elseif errorKind == BidErrorKind.InsufficientFunds then
                            v18 = "Not enough currency to place bid."
                        elseif errorKind == BidErrorKind.PlayerSpamming then
                            v18 = "You must wait before placing another bid."
                        elseif errorKind == BidErrorKind.AlreadyOwnsItem then
                            v18 = "You already own this item."
                        elseif errorKind == BidErrorKind.ClanMemberUnauthorized then
                            v18 = "You are not authorized to bid on this item. Must be Clan Admin."
                        elseif errorKind == BidErrorKind.DataStoreError then
                        end

                        t5 = {
                            success = false,
                            message = v18,
                            timeout = timeout
                        }
                    end

                    p7:handleBidResult(t5, v12)
                end):catch(function() -- line: 224
                    -- upvalues: p7 (copy), v12 (copy)
                    p7:handleBidResult({
                        success = false,
                        message = "Failed to place bid. Please try again.",
                        timeout = 5
                    }, v12)
                end):finally(function() -- line: 230
                    -- upvalues: p11 (copy), Flamework (copy), BedwarsAppIds (copy)
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.CONFIRMATION_MODAL)
                    p11(false)
                end)
            end,
            OnSecondaryBtnClick = function() -- OnSecondaryBtnClick | line: 235
                -- upvalues: Flamework (copy), BedwarsAppIds (copy)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.CONFIRMATION_MODAL)
            end
        })

        return
    end

    p7:handleBidResult({
        success = false,
        message = "Auction item not found."
    }, v12)

    return nil
end

function self.requestPlaceBid(_, p14, p15, p16) -- line: 240
    -- upvalues: default (copy)
    return default.Client:Get("PlaceAuctionBid"):CallServerAsync(p14, p15, p16)
end

function self.getBidderIdKey(_, p18) -- line: 243
    return p18.kind .. "-" .. tostring(p18.id)
end

function self.handleBidResult(p19, p20, p21) -- line: 246
    -- upvalues: Flamework (copy), Workspace (copy)
    local v19 = p20.success and p20.message

    if v19 == "" or not v19 then
        local message = p20.message

        if message ~= "" and message then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                message = p20.message
            })
        end
    else
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendInfoNotification({
            message = p20.message
        })
    end

    local timeout = p20.timeout

    if timeout ~= 0 and timeout == timeout and timeout then
        p19.cooldown[p21] = Workspace:GetServerTimeNow() + p20.timeout
        task.delay(p20.timeout, function() -- line: 266
            -- upvalues: p19 (copy), p21 (copy)
            p19.cooldown[p21] = nil
        end)
    end
end

KnitClient.CreateController(self.new())

return nil
