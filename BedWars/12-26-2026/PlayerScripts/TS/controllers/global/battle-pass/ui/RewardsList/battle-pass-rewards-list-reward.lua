-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, EmptyButton, UIUtil = out.ColorUtil, out.EmptyButton, out.UIUtil
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local TweenService, UserInputService = services.TweenService, services.UserInputService
local RewardTile = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "reward-tile").RewardTile
local BPRewardDisplayMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-reward", "battle-pass-reward-display-meta").BPRewardDisplayMeta
local EmoteMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-meta").EmoteMeta
local LobbyTitleDefaults = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "title", "title-meta").LobbyTitleDefaults
local RewardDisplayType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward", "reward-display-type").RewardDisplayType
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v2(p1, p2) -- line: 19
    -- upvalues: ColorUtil (copy), EmptyButton (copy), UIUtil (copy), v1 (copy), src (copy), TweenService (copy), UserInputService (copy), RewardTile (copy), BPRewardDisplayMeta (copy), EmoteMeta (copy), LobbyTitleDefaults (copy), RewardDisplayType (copy), Theme (copy)
    local useEffect = p2.useEffect
    local t1 = {
        name = "",
        borderColor = ColorUtil.darken(Color3.fromRGB(78, 80, 130), 0.8),
        backgroundColor = Color3.fromRGB(92, 94, 153),
        frameSize = UDim2.new(0, 75, 0, 75)
    }
    local v3 = t1
    local comingSoon = p1.Reward.comingSoon
    local v4 = src.createRef()
    local v5 = src.createRef()

    if p1.RewardDisplayType then
        v3 = BPRewardDisplayMeta[p1.RewardDisplayType]

        if p1.Reward.emote and not EmoteMeta[p1.Reward.emote].animation then
            v3 = t1
        end
    elseif comingSoon then
        local v7

        for v8, v9 in (v1.values(RewardDisplayType)) do
            local _ = v8 - 1

            if comingSoon.rewardDisplayType == v9 == true then
                v7 = v9
                break
            end

            v7 = nil
        end

        if v7 then
            v3 = BPRewardDisplayMeta[v7]
        end
    end

    useEffect(function() -- line: 59
        -- upvalues: v3 (ref), v5 (copy), TweenService (copy)
        local v11 = v5:getValue()

        if v11 and v3.frameShine then
            TweenService:Create(v11, TweenInfo.new(2.5, Enum.EasingStyle.Exponential, Enum.EasingDirection.InOut, -1, true), {
                Offset = Vector2.new(1, 0)
            }):Play()
        end
    end, {})
    useEffect(function() -- line: 68
        -- upvalues: p1 (copy), v4 (copy), UIUtil (copy), UserInputService (copy)
        if p1.GamepadShouldAutoSelect and UserInputService.GamepadEnabled then
            UIUtil:selectGui(v4:getValue())
        end
    end, {})

    return src.createFragment({
        LevelRewardFrame = src.createElement(EmptyButton, {
            Size = v3.frameSize or t1.frameSize,
            BackgroundTransparency = 0,
            BackgroundColor3 = Theme.backgroundSecondary,
            LayoutOrder = p1.LayoutOrder,
            [src.Event.MouseEnter] = function() -- line: 79
                -- upvalues: p1 (copy)
                p1.SetReward(p1.Reward)
                p1.SetActive(p1.Reward)
            end,
            Selectable = true,
            [src.Ref] = v4
        }, {
            if comingSoon or p1.Reward.comingSoonReward then src.createElement("TextLabel", {
                Text = "Coming Soon",
                TextScaled = true,
                BorderSizePixel = 0,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.new(1, 0, 0, 40),
                TextColor3 = LobbyTitleDefaults.color,
                TextTransparency = p1.Locked and 0.6 or 0,
                Font = LobbyTitleDefaults.font,
                BackgroundColor3 = LobbyTitleDefaults.backgroundColor,
                BackgroundTransparency = LobbyTitleDefaults.backgroundTransparency
            }, {
                src.createElement("UIPadding", {
                    PaddingTop = UDim.new(0, 4),
                    PaddingBottom = UDim.new(0, 4),
                    PaddingRight = UDim.new(0, 6),
                    PaddingLeft = UDim.new(0, 6)
                })
            }) else src.createElement(RewardTile, {
                Reward = p1.Reward
            })
        })
    })
end

return {
    BattlePassRewardsListReward = src2.new(src)(v2)
}
