-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ResetTime, ShuffledSublistGenerator = out.ResetTime, out.ShuffledSublistGenerator
local ClanChatTagColorOptions = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-chat-tag-color").ClanChatTagColorOptions
local ClanPodiumBannerType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "lobby", "clan-podium-banner-types").ClanPodiumBannerType
local AuctionType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "auction", "auction-types").AuctionType

return {
    isDefinitionValid = function(p1, p2) -- isDefinitionValid | line: 9
        -- upvalues: AuctionType (copy)
        local v1 = if p1 == AuctionType.Clan then "ClanWarCrystal" else "ClanContributionCoin"
        local v2 = true

        for v3, v4 in p2.auctionItems do
            local _ = v3 - 1

            if v4.bidCurrency ~= v1 then
                v2 = false
                break
            end
        end

        if v2 then
            local auctionItems = p2.auctionItems

            local function v5(p3) -- line: 35
                if p3.startingBid >= 0 then
                    return p3.maxWinningBids > 0
                end

                return false
            end

            v2 = true

            for v6, v7 in auctionItems do
                local _ = v6 - 1

                if not (v7.startingBid >= 0 and v7.maxWinningBids > 0) then
                    v2 = false
                    break
                end

                v2 = true
            end
        end

        return v2
    end,
    getRandomizedAuctionDefinition = function(p4) -- getRandomizedAuctionDefinition | line: 52
        -- upvalues: ResetTime (copy), ShuffledSublistGenerator (copy), ClanChatTagColorOptions (copy), ClanPodiumBannerType (copy), AuctionType (copy)
        local v8 = {}
        local v9 = {}
        local v10

        if p4 == AuctionType.Clan then
            local v11 = ResetTime.new(1775253600):getNumResets(604800)
            local t1 = {
                ClanChatTagColorOptions.SolidBlue,
                ClanChatTagColorOptions.SolidOrange,
                ClanChatTagColorOptions.SolidScarlet,
                ClanChatTagColorOptions.SolidForest,
                ClanChatTagColorOptions.SolidGold,
                ClanChatTagColorOptions.SolidVoid,
                ClanChatTagColorOptions.SolidBubblegum,
                ClanChatTagColorOptions.SolidAzure,
                ClanChatTagColorOptions.SolidMalachite,
                ClanChatTagColorOptions.SolidCoral,
                ClanChatTagColorOptions.SolidLemonLime
            }
            local t2 = {
                ClanChatTagColorOptions.RedBlack,
                ClanChatTagColorOptions.Rainbow,
                ClanChatTagColorOptions.Void,
                ClanChatTagColorOptions.RoseGold,
                ClanChatTagColorOptions.FireIce,
                ClanChatTagColorOptions.BlackPink,
                ClanChatTagColorOptions.Aquamarine,
                ClanChatTagColorOptions.Tropical,
                ClanChatTagColorOptions.Flame,
                ClanChatTagColorOptions.Electric,
                ClanChatTagColorOptions.Popsicle,
                ClanChatTagColorOptions.PurpleBlueGreenNeon,
                ClanChatTagColorOptions.Pale,
                ClanChatTagColorOptions.SummerRush,
                ClanChatTagColorOptions.SmokyRedYellow
            }
            local t3 = {
                ClanPodiumBannerType.ARCANE,
                ClanPodiumBannerType.BLOODFANG,
                ClanPodiumBannerType.ROYALCROWN,
                ClanPodiumBannerType.VERDANTGUARD
            }

            local function v12(p5) -- line: 62
                -- upvalues: v11 (copy), ShuffledSublistGenerator (copy)
                local v14 = math.floor(2 * v11 / #p5)
                local v15 = 2 * v11 % #p5
                local v16 = ShuffledSublistGenerator.generateSublist(p5, #p5, { v14, #p5 })
                local v18 = math.clamp(v15, 0, #p5 - 1)

                return {
                    v16[v18 + 1],
                    v16[(v18 + 1) % #v16 + 1]
                }
            end

            v8 = v12(t1)
            v9 = v12(t2)

            local v20 = math.floor(v11 / #t3)
            local v21 = v11 % #t3

            v10 = ShuffledSublistGenerator.generateSublist(t3, 1, { v20, #t3 })[v21 + 1]
        end

        local t4 = {
            startEpochTime = 1775253600,
            resetInterval = 604800,
            auctionItems = {}
        }

        local function v22(p6) -- line: 85
            -- upvalues: t4 (copy)
            table.insert(t4.auctionItems, {
                bidCurrency = "ClanWarCrystal",
                maxWinningBids = 3,
                startingBid = 2000,
                reward = {
                    duration = 1209600,
                    clanTagChatColor = p6
                }
            })
        end

        for v23, v24 in v8 do
            v22(v24, v23 - 1, v8)
        end

        local function v25(p7) -- line: 102
            -- upvalues: t4 (copy)
            table.insert(t4.auctionItems, {
                bidCurrency = "ClanWarCrystal",
                maxWinningBids = 1,
                startingBid = 5000,
                reward = {
                    duration = 1209600,
                    clanTagChatColor = p7
                }
            })
        end

        for v26, v27 in v9 do
            v25(v27, v26 - 1, v9)
        end

        if v10 ~= 0 and v10 == v10 and v10 then
            table.insert(t4.auctionItems, {
                bidCurrency = "ClanWarCrystal",
                maxWinningBids = 2,
                startingBid = 5000,
                reward = {
                    clanPodiumBanner = v10
                }
            })
        end

        return t4
    end
}
