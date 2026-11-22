-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, Empty, ScaleComponent, SlideIn = out.DeviceUtil, out.Empty, out.ScaleComponent, out.SlideIn
local WidgetComponent = out.WidgetComponent
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BattlePassRewards = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-rewards").BattlePassRewards
local BattlePassRewardShowcaseContainer = RuntimeLib.import(script, script.Parent, "RewardShowcase", "battle-pass-reward-showcase-container").BattlePassRewardShowcaseContainer
local BattlePassRewardsList = RuntimeLib.import(script, script.Parent, "RewardsList", "battle-pass-rewards-list").BattlePassRewardsList
local BattlePassPurchaseButtons = RuntimeLib.import(script, script.Parent, "SeasonInfo", "battle-pass-purchase-buttons").BattlePassPurchaseButtons
local BattlePassInfoCard = RuntimeLib.import(script, script.Parent, "SeasonInfo", "Card", "battle-pass-season-info-card").BattlePassInfoCard

local function v1(p1, p2) -- line: 17
    -- upvalues: Flamework (copy), DeviceUtil (copy), Empty (copy), ScaleComponent (copy), SlideIn (copy), WidgetComponent (copy), src (copy), BattlePassRewards (copy), BattlePassRewardShowcaseContainer (copy), BattlePassRewardsList (copy), BattlePassPurchaseButtons (copy), BattlePassInfoCard (copy)
    local useState, useMemo, useEffect = p2.useState, p2.useMemo, p2.useEffect
    local v2, v3 = useState(nil)

    useEffect(function() -- line: 22
        -- upvalues: p1 (copy), v3 (copy), BattlePassRewards (copy)
        local v4 = BattlePassRewards[p1.battlepass]

        local function v5(p3) -- line: 24
            return p3.level == 1
        end

        local v6

        for v7, v8 in v4 do
            local _ = v7 - 1

            if v8.level == 1 == true then
                v6 = v8
                break
            end

            v6 = nil
        end

        v3(v6)
    end, { p1.battlepass })

    local function v9() -- line: 38
        -- upvalues: p1 (copy), Flamework (copy)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(p1.AppId)
    end

    useMemo(function() -- line: 41
        -- upvalues: p1 (copy), v3 (copy), src (copy), BattlePassRewardsList (copy)
        return src.createElement(BattlePassRewardsList, {
            LayoutOrder = 2,
            store = p1.store,
            battlepass = p1.battlepass,
            Size = UDim2.new(1, 0, 0.5, -10),
            SetReward = v3
        })
    end, { p1.store.BattlePass })

    local t1 = {}
    local _ = #t1
    local t2 = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(1200, 545)
    }
    local t4 = {
        src.createElement(ScaleComponent, {
            MaximumSize = Vector2.new(1500, 720),
            ScreenPadding = if DeviceUtil.isSmallScreen() then Vector2.new(48, 48) else Vector2.new(24, 24)
        })
    }
    local v10 = #t4
    local t5 = {
        Title = "Battle Pass",
        AppId = p1.AppId,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        OnClose = v9
    }
    local t9 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 20)
        }),
        src.createElement(Empty, {
            Size = UDim2.new(0.73, -10, 1, 0)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 10)
            }),
            TopFrameRow = src.createElement("Frame", {
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.new(1, 0, 0.3, -5)
            }, {
                src.createElement("UIPadding", {
                    PaddingLeft = UDim.new(0, 24)
                }),
                src.createElement("UIListLayout", {
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    VerticalAlignment = Enum.VerticalAlignment.Top,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, 8)
                }),
                src.createElement(BattlePassInfoCard, {
                    store = p1.store,
                    battlepass = p1.battlepass,
                    Size = UDim2.new(0.4, -4, 1, 0)
                }),
                src.createElement(BattlePassPurchaseButtons, {
                    LayoutOrder = 2,
                    store = p1.store,
                    battlepass = p1.battlepass,
                    Size = UDim2.new(0.4, -4, 1, 0)
                })
            }),
            src.createElement(BattlePassRewardsList, {
                LayoutOrder = 2,
                store = p1.store,
                battlepass = p1.battlepass,
                Size = UDim2.new(1, 0, 0.7, -5),
                SetReward = v3
            })
        })
    }
    local v13 = #t9
    local v14 = v2 and src.createElement(BattlePassRewardShowcaseContainer, {
        BattlePass = p1.store.BattlePass,
        Reward = v2,
        Size = UDim2.new(0.27, -10, 1, 0)
    })

    if v14 then
        t9[v13 + 1] = v14
    end

    t4[v10 + 1] = src.createElement(WidgetComponent, t5, t9)
    t1.BattlePassApp = src.createElement("Frame", t2, t4)

    return src.createElement(SlideIn, {}, t1)
end

return {
    BattlePassCore = src2.new(src)(v1)
}
