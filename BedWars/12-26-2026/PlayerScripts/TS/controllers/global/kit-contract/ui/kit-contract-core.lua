-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty = out.ColorUtil, out.Empty
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").BedwarsKitMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local KitContractRewards = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "kit-contract", "kit-contract-rewards").KitContractRewards
local KitContractUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "kit-contract", "kit-contract-utils").KitContractUtils
local KitContractRewardInfoCard = RuntimeLib.import(script, script.Parent, "RewardInfo", "kit-contract-reward-info-card").KitContractRewardInfoCard
local KitContractRewardShowcase = RuntimeLib.import(script, script.Parent, "RewardShowcase", "kit-contract-reward-showcase").KitContractRewardShowcase
local KitContractRewardsListContainer = RuntimeLib.import(script, script.Parent, "RewardsList", "kit-contract-rewards-list-container").KitContractRewardsListContainer
local KitContractStatPanel = RuntimeLib.import(script, script.Parent, "StatPanel", "kit-contract-stat-panel").KitContractStatPanel

local function v1(p1, p2) -- line: 17
    -- upvalues: ColorUtil (copy), Empty (copy), KnitClient (copy), src (copy), BedwarsKitMeta (copy), BedwarsImageId (copy), KitContractRewards (copy), KitContractUtils (copy), KitContractRewardInfoCard (copy), KitContractRewardShowcase (copy), KitContractRewardsListContainer (copy), KitContractStatPanel (copy)
    local useState, useEffect, useMemo = p2.useState, p2.useEffect, p2.useMemo
    local v2 = KitContractRewards[p1.SelectedKit]

    if v2 ~= nil then
        v2 = v2.rewards
    end

    if not v2 then
        return src.createFragment()
    end

    local v3, v4 = useState(v2[1])
    local v5 = p1.store.Lobby.kitStatsProfiles[p1.SelectedKit]

    if v5 == nil then
        v5 = {
            wins = 0,
            kills = 0
        }
    end

    local v6, v7 = useState(v5)
    local v8 = p1.store.Lobby.kitContractProfiles[p1.SelectedKit]

    if v8 == nil then
        v8 = {
            purchasedUnlock = false,
            claimedRewards = {}
        }
    end

    local v9, v10 = useState(v8)
    local v11 = useMemo(function() -- line: 50
        -- upvalues: p1 (copy), v2 (ref), v6 (copy), KitContractUtils (copy)
        local tier = 1
        local n1 = 0
        local v12 = false

        while true do
            if v12 then
                n1 += 1
            else
                v12 = true
            end

            if n1 < #v2 then
                local v13 = KitContractUtils.getProgressBarPercentage(v2[n1 + 1].tier, p1.SelectedKit, v6)

                tier = v2[n1 + 1].tier

                if v13 < 1 then
                    break
                end

                continue
            end

            break
        end

        return tier
    end, {})

    useEffect(function() -- line: 73
        -- upvalues: p1 (copy), v7 (copy), v10 (copy), KnitClient (copy)
        local v14 = p1.store.Lobby.kitStatsProfiles[p1.SelectedKit]

        v7(if v14 == nil then KnitClient.Controllers.KitContractController:getKitStats(p1.SelectedKit):expect() or {
            wins = 0,
            kills = 0
        } else v14)

        local v16 = p1.store.Lobby.kitContractProfiles[p1.SelectedKit]

        v10(if v16 == nil then KnitClient.Controllers.KitContractController:getKitContractProfile(p1.SelectedKit):expect() or {
            purchasedUnlock = false,
            claimedRewards = {}
        } else v16)
    end, {})

    local function v18() -- line: 95
        -- upvalues: p1 (copy), v10 (copy)
        local v19 = p1.store.Lobby.kitContractProfiles[p1.SelectedKit]

        if v19 == nil then
            v19 = {
                purchasedUnlock = false,
                claimedRewards = {}
            }
        end

        v10(v19)
    end

    local SelectedKit = p1.SelectedKit
    local v20 = p1.store.Lobby.kitContractProfiles[p1.SelectedKit]

    if v20 ~= nil then
        v20 = v20.purchasedUnlock
    end

    useEffect(v18, { SelectedKit, v20 })

    if not v3 then
        return src.createFragment()
    end

    local t1 = {}

    for v21, v22 in p1 do
        t1[v21] = v22
    end

    t1.SelectedKit = nil
    t1.store = nil

    local t2 = {}

    for v23, v24 in t1 do
        t2[v23] = v24
    end

    return src.createElement(Empty, t2, {
        Header = src.createElement(Empty, {
            Size = UDim2.fromScale(1, 0.1),
            AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.fromScale(0.5, 0)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                SortOrder = Enum.SortOrder.LayoutOrder,
                VerticalAlignment = Enum.VerticalAlignment.Center
            }),
            src.createElement(Empty, {
                Size = UDim2.fromScale(0.2, 1)
            }, {
                src.createElement("UIListLayout", {
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    VerticalAlignment = Enum.VerticalAlignment.Center
                }),
                src.createElement("TextLabel", {
                    LayoutOrder = 1,
                    BackgroundTransparency = 1,
                    TextSize = 26,
                    TextWrapped = false,
                    TextTransparency = 0.5,
                    AutomaticSize = Enum.AutomaticSize.XY,
                    Text = BedwarsKitMeta[p1.SelectedKit].name .. " Kit → ",
                    TextColor3 = ColorUtil.WHITE,
                    FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Center
                }),
                src.createElement("ImageLabel", {
                    LayoutOrder = 2,
                    BackgroundTransparency = 1,
                    Image = BedwarsImageId.SCROLL_SOLID,
                    Size = UDim2.fromScale(0.1, 1)
                }, {
                    src.createElement("UIAspectRatioConstraint", {
                        AspectRatio = 1
                    })
                }),
                src.createElement("TextLabel", {
                    LayoutOrder = 3,
                    BackgroundTransparency = 1,
                    TextSize = 26,
                    TextWrapped = false,
                    AutomaticSize = Enum.AutomaticSize.XY,
                    Text = " " .. BedwarsKitMeta[p1.SelectedKit].name .. " Contract",
                    TextColor3 = ColorUtil.WHITE,
                    FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Center
                })
            })
        }),
        KitContractBody = src.createElement(Empty, {
            Size = UDim2.fromScale(1, 0.75)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder
            }),
            KitContractBodyLeft = src.createElement(Empty, {
                LayoutOrder = 0,
                Size = UDim2.fromScale(0.3, 1)
            }, {
                src.createElement(KitContractRewardInfoCard, {
                    Reward = v3,
                    SelectedKit = p1.SelectedKit,
                    KitContractProfile = v9,
                    KitStats = v6,
                    Size = UDim2.fromScale(1, 1)
                })
            }),
            KitContractBodyCenter = src.createElement(Empty, {
                LayoutOrder = 1,
                Size = UDim2.fromScale(0.4, 1)
            }, {
                src.createElement(KitContractRewardShowcase, {
                    Reward = v3,
                    Size = UDim2.fromScale(1, 1)
                })
            }),
            KitContractBodyRight = src.createElement(Empty, {
                LayoutOrder = 2,
                Size = UDim2.fromScale(0.3, 1)
            }, {
                src.createElement(KitContractStatPanel, {
                    SelectedKit = p1.SelectedKit,
                    UserKitStatProfile = v6,
                    Size = UDim2.fromScale(1, 0.9),
                    Position = UDim2.fromScale(0, 0.1),
                    HighestUnlockedTier = v11
                })
            })
        }),
        KitContractFooter = src.createElement(Empty, {
            Size = UDim2.fromScale(1, 0.27),
            Position = UDim2.fromScale(0.5, 0.74),
            AnchorPoint = Vector2.new(0.5, 0)
        }, {
            KitContractRewardsListContainer = src.createElement(KitContractRewardsListContainer, {
                store = p1.store,
                SelectedKit = p1.SelectedKit,
                Size = UDim2.fromScale(0.8, 1),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Reward = v3,
                SetReward = v4,
                KitContractProfile = v9,
                UserKitStatProfile = v6,
                HighestUnlockedTier = v11
            })
        })
    })
end

return {
    KitContractCore = src2.new(src)(v1)
}
