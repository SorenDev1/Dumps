-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Empty = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Empty
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local TournamentAppRewardTier = RuntimeLib.import(script, script.Parent, "tournament-app-reward-tier").TournamentAppRewardTier

local function v1(_, p2) -- line: 9
    -- upvalues: RuntimeLib (copy), Empty (copy), KnitClient (copy), src (copy), ClientStore (copy), TournamentAppRewardTier (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(0)
    local v4, v5 = useState(0)

    useEffect(function() -- line: 14
        -- upvalues: v3 (copy), v5 (copy), RuntimeLib (copy), KnitClient (copy), ClientStore (copy)
        RuntimeLib.async(function() -- line: 15
            -- upvalues: v3 (copy), v5 (copy), KnitClient (copy), ClientStore (copy)
            local myTeamId = ClientStore:getState().Tournament.myTeamId

            if myTeamId == "" or not myTeamId then
                return nil
            end

            local t1 = { KnitClient.Controllers.TournamentTeamController:requestTournamentTeamData(myTeamId):await() }

            if not (t1[1] and t1[2]) then
                return
            end

            local matches = t1[2].matches

            local function v6(p3) -- line: 23
                -- upvalues: v3 (copy), v5 (copy)
                if p3.won then
                    v5(function(p4) -- line: 25
                        return p4 + 1
                    end)
                else
                    v3(function(p5) -- line: 29
                        return p5 + 1
                    end)
                end
            end

            for v7, v8 in matches do
                v6(v8, v7 - 1, matches)
            end
        end)()
    end, {})
    useEffect(function() -- line: 41
    end, { v2, v4 })

    return src.createFragment({
        ["Right Side - Rewards"] = src.createElement(Empty, {
            LayoutOrder = 2,
            Size = UDim2.fromScale(0.4, 1)
        }, {
            TournamentRewards = src.createElement("Frame", {
                LayoutOrder = 2,
                BorderSizePixel = 0,
                Size = UDim2.fromScale(1, 1),
                BackgroundColor3 = Color3.fromHex("6467A7")
            }, {
                RewardTitle = src.createElement("TextLabel", {
                    RichText = true,
                    TextScaled = true,
                    Text = "<b>Rewards</b>",
                    Font = "Roboto",
                    TextYAlignment = "Center",
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    Size = UDim2.fromScale(1, 0.09),
                    TextColor3 = Color3.fromRGB(255, 255, 255),
                    TextXAlignment = Enum.TextXAlignment.Center
                }),
                RewardInfo = src.createElement("TextLabel", {
                    RichText = true,
                    TextScaled = true,
                    Text = "<b>Scaled By Division</b>",
                    Font = "Roboto",
                    TextYAlignment = "Center",
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    TextTransparency = 0.7,
                    Size = UDim2.fromScale(1, 0.03),
                    Position = UDim2.fromScale(0, 0.09),
                    TextColor3 = Color3.fromRGB(255, 255, 255),
                    TextXAlignment = Enum.TextXAlignment.Center
                }),
                RewardTiers = src.createElement("Frame", {
                    LayoutOrder = 2,
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    AnchorPoint = Vector2.new(0.5, 0),
                    Position = UDim2.fromScale(0.5, 0.1),
                    Size = UDim2.fromScale(0.65, 0.85)
                }, {
                    src.createElement("UIListLayout", {
                        FillDirection = Enum.FillDirection.Vertical,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        Padding = UDim.new(-0.145, 0)
                    }),
                    src.createElement(TournamentAppRewardTier, {
                        rewardTier = 3,
                        currentWins = v4,
                        currentLosses = v2
                    }),
                    src.createElement(TournamentAppRewardTier, {
                        rewardTier = 2,
                        currentWins = v4,
                        currentLosses = v2
                    }),
                    src.createElement(TournamentAppRewardTier, {
                        rewardTier = 1,
                        currentWins = v4,
                        currentLosses = v2
                    })
                })
            })
        })
    })
end

return {
    TournamentAppRewardTracker = src2.new(src)(v1)
}
