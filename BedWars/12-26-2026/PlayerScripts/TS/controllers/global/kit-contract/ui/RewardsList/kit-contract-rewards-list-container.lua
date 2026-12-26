-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Button, Empty, AudioManager = out.Button, out.Empty, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local KitContractRewards = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "kit-contract", "kit-contract-rewards").KitContractRewards
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local KitContractRewardsListCard = RuntimeLib.import(script, script.Parent, "kit-contract-rewards-list-card").KitContractRewardsListCard

local function v1(p1, p2) -- line: 13
    -- upvalues: Button (copy), Empty (copy), AudioManager (copy), src (copy), BedwarsImageId (copy), KitContractRewards (copy), GameSound (copy), KitContractRewardsListCard (copy)
    local useState, useEffect, useValue = p2.useState, p2.useEffect, p2.useValue
    local HighestUnlockedTier = p1.HighestUnlockedTier

    if HighestUnlockedTier == nil then
        HighestUnlockedTier = 1
    end

    local function v2(p3) -- line: 23
        -- upvalues: p1 (copy), KitContractRewards (copy)
        local v3 = KitContractRewards[p1.SelectedKit]

        if not v3 then
            return Vector2.new(0, 0)
        end

        local n1 = -1

        for v4, v5 in v3.rewards do
            local _ = v4 - 1

            if v5.tier == p3 == true then
                n1 = v4 - 1
                break
            end
        end

        if n1 == -1 then
            return Vector2.new(0, 0)
        end

        local v6 = n1 * 201.5 - 427.8125 + 100

        return Vector2.new(v6, 0)
    end

    local v7 = useValue(src.createRef())
    local v8, v9 = useState(HighestUnlockedTier)

    useEffect(function() -- line: 57
        -- upvalues: v2 (copy), v7 (copy), v8 (copy)
        local v10 = v7.value:getValue()

        if not v10 then
            return nil
        end

        task.defer(function() -- line: 62
            -- upvalues: v10 (copy), v2 (copy), v8 (copy)
            v10.CanvasPosition = v2(v8)
        end)
    end, { v8 })
    useEffect(function() -- line: 66
        -- upvalues: p1 (copy), v8 (copy), KitContractRewards (copy)
        local v11 = KitContractRewards[p1.SelectedKit]

        if v11 ~= nil then
            local v12

            for v13, v14 in v11.rewards do
                local _ = v13 - 1

                if v14.tier == v8 == true then
                    v12 = v14
                    break
                end

                v12 = nil
            end

            v11 = v12
        end

        p1.SetReward(v11)
    end, { v8 })

    local t1 = {}

    for v15, v16 in p1 do
        t1[v15] = v16
    end

    t1.store = nil
    t1.SelectedKit = nil
    t1.SetReward = nil
    t1.UserKitStatProfile = nil
    t1.KitContractProfile = nil
    t1.HighestUnlockedTier = nil
    t1.Reward = nil

    local t2 = {}

    for v17, v18 in t1 do
        t2[v17] = v18
    end

    local t3 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            VerticalAlignment = Enum.VerticalAlignment.Center
        })
    }
    local v19 = #t3
    local v20 = KitContractRewards[p1.SelectedKit]

    if v20 ~= nil then
        local rewards = v20.rewards

        local function v21(p4, p5) -- line: 116
            -- upvalues: p1 (copy), v9 (copy), AudioManager (copy), src (copy), GameSound (copy), KitContractRewardsListCard (copy)
            return src.createFragment({
                ["KitContractRewardsListCard" .. tostring(p5)] = src.createElement(KitContractRewardsListCard, {
                    store = p1.store,
                    LayoutOrder = p5,
                    Reward = p4,
                    SelectedKit = p1.SelectedKit,
                    KitStats = p1.UserKitStatProfile,
                    KitContractProfile = p1.KitContractProfile,
                    ActiveCard = p1.Reward,
                    OnSelectCard = function(p6) -- OnSelectCard | line: 126
                        -- upvalues: v9 (copy), AudioManager (copy), GameSound (copy)
                        v9(p6)
                        AudioManager:playAudio(GameSound.UI_CLICK)
                    end
                })
            })
        end

        v20 = table.create(#rewards)

        for v23, v24 in rewards do
            v20[v23] = v21(v24, v23 - 1, rewards)
        end
    end

    local t4 = {
        Size = UDim2.new(0.925, 0, 1, 0),
        CanvasSize = UDim2.new(1.85, 0, 1, -10),
        BackgroundTransparency = 1,
        ScrollBarThickness = 4,
        ScrollBarImageTransparency = 0.3,
        LayoutOrder = 1,
        [src.Ref] = v7.value
    }
    local t5 = {
        src.createElement("UIGridLayout", {
            FillDirectionMaxCells = 10,
            CellPadding = UDim2.new(0.0075, 0, 0, 0),
            CellSize = UDim2.new(0.092, 0, 1, -10),
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    local v25 = #t5

    if v20 then
        for v26, v27 in v20 do
            t5[v25 + v26] = v27
        end
    end

    t3[v19 + 1] = src.createElement("ScrollingFrame", t4, t5)
    t3.PreviousButton = src.createElement(Button, {
        LayoutOrder = 0,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.05, 1),
        OnClick = function() -- OnClick | line: 172
            -- upvalues: p1 (copy), v8 (copy), v9 (copy), AudioManager (copy), KitContractRewards (copy), GameSound (copy)
            if not KitContractRewards[p1.SelectedKit] then
                return nil
            end

            local v28 = v8 - 1

            if v28 < 1 then
                v28 = 1
            end

            v9(v28)
            AudioManager:playAudio(GameSound.UI_CLICK)
        end
    }, {
        src.createElement("ImageLabel", {
            Rotation = -90,
            ImageTransparency = 0.3,
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(1, 0.125),
            Image = BedwarsImageId.ROUNDED_TRIANGLE_UP,
            ScaleType = Enum.ScaleType.Fit
        })
    })
    t3.NextButton = src.createElement(Button, {
        LayoutOrder = 2,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.05, 1),
        OnClick = function() -- OnClick | line: 199
            -- upvalues: p1 (copy), v8 (copy), v9 (copy), AudioManager (copy), KitContractRewards (copy), GameSound (copy)
            local v29 = KitContractRewards[p1.SelectedKit]

            if not v29 then
                return nil
            end

            local v30 = #v29.rewards
            local v31 = v8 + 1

            if not (v30 < v31) then
                v30 = v31
            end

            v9(v30)
            AudioManager:playAudio(GameSound.UI_CLICK)
        end
    }, {
        src.createElement("ImageLabel", {
            Rotation = 90,
            ImageTransparency = 0.3,
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(1, 0.125),
            Image = BedwarsImageId.ROUNDED_TRIANGLE_UP,
            ScaleType = Enum.ScaleType.Fit
        })
    })

    return src.createElement(Empty, t2, t3)
end

return {
    KitContractRewardsListContainer = src2.new(src)(v1)
}
