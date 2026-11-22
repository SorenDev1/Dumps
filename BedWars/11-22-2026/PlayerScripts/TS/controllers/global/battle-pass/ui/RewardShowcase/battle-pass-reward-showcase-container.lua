-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local BattlePassUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-utils").BattlePassUtils
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local BattlePassRewardInfoCard = RuntimeLib.import(script, script.Parent, "battle-pass-reward-info-card").BattlePassRewardInfoCard
local BattlePassRewardShowcase = RuntimeLib.import(script, script.Parent, "battle-pass-reward-showcase").BattlePassRewardShowcase

local function v1(p1, p2) -- line: 12
    -- upvalues: ColorUtil (copy), Maid (copy), src (copy), RunService (copy), BattlePassUtils (copy), Theme (copy), BattlePassRewardInfoCard (copy), BattlePassRewardShowcase (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v2 = src.createRef()

    useEffect(function() -- line: 16
        -- upvalues: v2 (copy), Maid (copy), RunService (copy)
        local v3 = Maid.new()
        local v4 = v2:getValue()

        if v4 then
            v3:GiveTask(RunService.Heartbeat:Connect(function(p3) -- line: 21
                -- upvalues: v4 (copy)
                v4.Rotation = (v4.Rotation + 45 * p3) % 360
            end))
        end

        return function() -- line: 26
            -- upvalues: v3 (copy)
            v3:DoCleaning()
        end
    end, {})

    local v5 = BattlePassUtils.getRewardThemeColor(p1.Reward) or Theme.backgroundPrimary
    local v6 = if v5 == Theme.backgroundPrimary or v5 == Theme.backgroundTertiary then ColorSequence.new({
        ColorSequenceKeypoint.new(0, v5),
        ColorSequenceKeypoint.new(1, ColorUtil.brighten(v5, 0.2))
    }) else ColorSequence.new({
        ColorSequenceKeypoint.new(0, ColorUtil.darken(v5, 0.6)),
        ColorSequenceKeypoint.new(1, ColorUtil.brighten(v5, 0.1))
    })

    return src.createElement("Frame", {
        BorderSizePixel = 0,
        Size = p1.Size or UDim2.new(0.32, -10, 1, 0),
        BackgroundColor3 = ColorUtil.WHITE
    }, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 10)
        }),
        src.createElement("UIStroke", {
            Thickness = 2,
            Color = ColorUtil.brighten(v5, 0.25)
        }, {
            src.createElement("UIGradient", {
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0),
                    NumberSequenceKeypoint.new(0.7, 0),
                    NumberSequenceKeypoint.new(1, 1)
                }),
                [src.Ref] = v2
            })
        }),
        src.createElement("UIGradient", {
            Rotation = 45,
            Color = v6
        }),
        src.createElement(BattlePassRewardShowcase, {
            LayoutOrder = 2,
            Reward = p1.Reward,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.4),
            Size = UDim2.new(0.8, 0, 0.8, 0)
        }),
        src.createElement(BattlePassRewardInfoCard, {
            LayoutOrder = 3,
            Reward = p1.Reward,
            BattlePass = p1.BattlePass,
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.fromScale(0, 1),
            Size = UDim2.new(1, 0, 0.3, 0)
        })
    })
end

return {
    BattlePassRewardShowcaseContainer = src2.new(src)(v1)
}
