-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, Empty = out.AutoCanvasScrollingFrame, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local getBattlePassMetadata = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-meta").getBattlePassMetadata
local BattlePassRewards = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-rewards").BattlePassRewards
local BattlePassLevelRewardsListLevelCard = RuntimeLib.import(script, script.Parent, "battle-pass-level-rewards-list-level-card").BattlePassLevelRewardsListLevelCard
local BattlePassRewardsListPassTitles = RuntimeLib.import(script, script.Parent, "battle-pass-rewards-list-pass-titles").BattlePassRewardsListPassTitles

local function v1(p1, p2) -- line: 12
    -- upvalues: AutoCanvasScrollingFrame (copy), Empty (copy), src (copy), getBattlePassMetadata (copy), BattlePassRewards (copy), BattlePassLevelRewardsListLevelCard (copy), BattlePassRewardsListPassTitles (copy)
    local useState, useEffect, useMemo = p2.useState, p2.useEffect, p2.useMemo
    local v2 = BattlePassRewards[p1.battlepass]

    local function v3(p3) -- line: 17
        return p3.level == 1
    end

    local v4

    for v5, v6 in v2 do
        local _ = v5 - 1

        if v6.level == 1 == true then
            v4 = v6
            break
        end

        v4 = nil
    end

    local v7, v8 = useState(v4)
    local v9, v10 = useState(nil)
    local v11 = BattlePassRewards[p1.battlepass]

    local function v12(p4) -- line: 32
        return p4.paid == true
    end

    local v13 = false

    for v14, v15 in v11 do
        local _ = v14 - 1

        if v15.paid == true then
            v13 = true
            break
        end

        v13 = false
    end

    useEffect(function() -- line: 45
        -- upvalues: p1 (copy), v10 (copy), getBattlePassMetadata (copy)
        v10(getBattlePassMetadata(p1.battlepass))
    end, { p1.battlepass })

    local v16 = useMemo(function() -- line: 48
        -- upvalues: p1 (copy), v9 (copy), BattlePassRewards (copy)
        if not v9 then
            return {}
        end

        local t1 = {}
        local n1 = 1
        local v17 = false

        while true do
            if v17 then
                n1 += 1
            else
                v17 = true
            end

            local v18 = v9

            if v9 ~= nil then
                v18 = v9.maxLevel
            end

            if n1 <= v18 then
                t1[n1] = {}
                continue
            end

            break
        end

        local n2 = 1
        local v19 = false

        while true do
            if v19 then
                n2 += 1
            else
                v19 = true
            end

            local v20 = v9

            if v9 ~= nil then
                v20 = v9.epilogueLevels
            end

            if v20 == nil then
                v20 = 0
            end

            if not (n2 <= v20) then
                break
            end

            local v21 = v9

            if v9 ~= nil then
                v21 = v9.maxLevel
            end

            t1[v21 + n2] = {}
        end

        local v22 = BattlePassRewards[p1.battlepass]

        local function v23(p5) -- line: 106
            -- upvalues: t1 (copy)
            if t1[p5.level] == nil then
                t1[p5.level] = { p5 }

                return
            end

            local level = p5.level
            local t2 = {}
            local v24 = #t2
            local v25 = t1[p5.level]
            local v26 = #v25

            table.move(v25, 1, v26, v24 + 1, t2)
            t2[v24 + v26 + 1] = p5
            t1[level] = t2
        end

        for v27, v28 in v22 do
            v23(v28, v27 - 1, v22)
        end

        return t1
    end, { v9 })
    local v29 = useMemo(function() -- line: 135
        -- upvalues: v13 (ref), src (copy), BattlePassRewardsListPassTitles (copy)
        return src.createElement(BattlePassRewardsListPassTitles, {
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 1),
            ShowPaidTrack = v13
        })
    end, { v13 })
    local t3 = {
        BackgroundTransparency = 1,
        Size = p1.Size,
        LayoutOrder = p1.LayoutOrder
    }
    local t4 = {
        src.createElement(Empty, {
            Size = UDim2.new(1, 0, 0.95, 0)
        }, { v29 })
    }
    local _ = #t4
    local t5 = {}
    local v30 = #t5

    for v31, v32 in v16 do
        v30 += 1
        t5[v30] = { v31, v32 }
    end

    local function v33(p6) -- line: 161
        -- upvalues: p1 (copy), v7 (copy), v8 (copy), v13 (ref), src (copy), BattlePassLevelRewardsListLevelCard (copy)
        local v34 = p6[1]
        local v35 = p6[2]

        return src.createElement(BattlePassLevelRewardsListLevelCard, {
            Level = v34,
            BattlePass = p1.store.BattlePass,
            ShowPaidTrack = v13,
            Size = UDim2.new(0, 90, 0.95, 0),
            SetReward = p1.SetReward,
            LevelRewards = v35,
            LayoutOrder = v34,
            SetActive = v8,
            Active = v7
        })
    end

    local v36 = table.create(#t5)

    for v37, v38 in t5 do
        v36[v37] = v33(v38, v37 - 1, t5)
    end

    local t6 = {
        AdditionalSpace = 50,
        ScrollingFrameProps = {
            ScrollBarThickness = 8,
            BorderSizePixel = 0,
            LayoutOrder = 1,
            Position = UDim2.new(0, 24, 0, 0),
            Size = UDim2.new(1, -24, 1, 0),
            ScrollingDirection = Enum.ScrollingDirection.X
        }
    }
    local t7 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 4)
        }),
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 2),
            PaddingBottom = UDim.new(0, 2),
            PaddingLeft = UDim.new(0, 2),
            PaddingRight = UDim.new(0, 2)
        })
    }
    local v39 = #t7

    for v40, v41 in v36 do
        t7[v39 + v40] = v41
    end

    t4.BattlePassRewardsList = src.createElement(AutoCanvasScrollingFrame, t6, t7)

    return src.createFragment({
        BattlePassRewardsListContainer = src.createElement("Frame", t3, t4)
    })
end

return {
    BattlePassRewardsList = src2.new(src)(v1)
}
