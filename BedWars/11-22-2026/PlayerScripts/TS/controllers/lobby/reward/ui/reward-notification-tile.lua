-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, Button, DeviceUtil, Empty = out.AudioCategory, out.Button, out.DeviceUtil, out.Empty
local RandomUtil, AudioManager, UIUtil = out.RandomUtil, out.AudioManager, out.UIUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local RewardTile = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "components", "reward-tile").RewardTile
local Ripple = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "components", "ripple").Ripple
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local RewardConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward", "reward-constants").RewardConstants
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local t1 = {
    GameSound.BUBBLE_POP1,
    GameSound.BUBBLE_POP2,
    GameSound.BUBBLE_POP3,
    GameSound.BUBBLE_POP4,
    GameSound.BUBBLE_POP5,
    GameSound.BUBBLE_POP6
}

local function v1(p1, p2) -- line: 21
    -- upvalues: AudioCategory (copy), Button (copy), DeviceUtil (copy), Empty (copy), RandomUtil (copy), AudioManager (copy), UIUtil (copy), KnitClient (copy), src (copy), TweenService (copy), RewardTile (copy), Ripple (copy), ClientStore (copy), RewardConstants (copy), t1 (copy)
    local useEffect = p2.useEffect
    local v2 = src.createRef()
    local v3 = src.createRef()

    useEffect(function() -- line: 27
        -- upvalues: p1 (copy), v2 (copy), v3 (copy), AudioCategory (copy), DeviceUtil (copy), RandomUtil (copy), AudioManager (copy), UIUtil (copy), KnitClient (copy), TweenService (copy), ClientStore (copy), RewardConstants (copy), t1 (copy)
        local v4 = v2:getValue()
        local v5 = v3:getValue()
        local v6 = 0.15 * p1.Index

        if v5 then
            local v7, v8

            if DeviceUtil.isHoarceKat() then
                v8 = true
            else
                local v9 = KnitClient.Controllers.RewardNotificationController:getRewardsDisplayed()
                local Reward = p1.Reward

                v7 = table.find(v9, Reward) ~= nil
                v8 = false
            end

            if v8 or not v7 then
                local v10 = UIUtil:setContainerTransparency(v5, 1, {
                    onCleanUpTweenInfo = TweenInfo.new(0.35),
                    durationTillCleanUp = v6
                })

                task.delay(v6, function() -- line: 52
                    -- upvalues: v4 (copy), v5 (copy), v10 (copy), p1 (copy), AudioCategory (copy), DeviceUtil (copy), RandomUtil (copy), AudioManager (copy), UIUtil (copy), KnitClient (copy), TweenService (copy), ClientStore (copy), RewardConstants (copy), t1 (copy)
                    task.spawn(function() -- line: 53
                        -- upvalues: v4 (copy), v5 (copy), v10 (copy), p1 (copy), AudioCategory (copy), DeviceUtil (copy), RandomUtil (copy), AudioManager (copy), UIUtil (copy), KnitClient (copy), TweenService (copy), ClientStore (copy), RewardConstants (copy), t1 (copy)
                        if not DeviceUtil.isHoarceKat() then
                            KnitClient.Controllers.RewardNotificationController:addRewardDisplayed(p1.Reward)
                        end

                        AudioManager:playAudio(RandomUtil.fromList(unpack(t1)), {
                            looped = false,
                            category = AudioCategory.COSMETICS
                        })
                        v10:DoCleaning()
                        TweenService:Create(v5, TweenInfo.new(0.35, Enum.EasingStyle.Cubic), {
                            Size = UDim2.fromScale(1, 1)
                        }):Play()
                        TweenService:Create(v5, TweenInfo.new(0.35, Enum.EasingStyle.Cubic), {
                            Position = UDim2.fromScale(0.5, 0.5)
                        }):Play()

                        if v4 then
                            task.delay(RewardConstants.REWARD_NOTIFICATION_LIFETIME - 0.3, function() -- line: 73
                                -- upvalues: v4 (copy), UIUtil (copy)
                                UIUtil:setContainerTransparency(v4, 1, {
                                    onSetTweenInfo = TweenInfo.new(0.3, Enum.EasingStyle.Cubic)
                                })
                            end)
                            task.delay(RewardConstants.REWARD_NOTIFICATION_LIFETIME, function() -- line: 78
                                -- upvalues: v4 (copy), p1 (copy), ClientStore (copy)
                                ClientStore:dispatch({
                                    type = "LobbyRemoveRewardToDisplay",
                                    rerender = true,
                                    reward = p1.Reward
                                })
                                v4:Destroy()
                            end)
                        end
                    end)
                end)

                return
            end

            v5.Size = UDim2.fromScale(1, 1)
            v5.Position = UDim2.fromScale(0.5, 0.5)
        end

        return nil
    end, { p1.Reward })

    return src.createElement(Button, {
        [src.Ref] = v2,
        OnClick = function() -- OnClick | line: 92
            -- upvalues: p1 (copy), ClientStore (copy)
            ClientStore:dispatch({
                type = "LobbyRemoveRewardToDisplay",
                rerender = true,
                reward = p1.Reward
            })
        end,
        BackgroundTransparency = 1,
        DisableDefaultSound = true,
        LayoutOrder = p1.Index,
        ZIndex = 2
    }, {
        src.createElement(Empty, {
            [src.Ref] = v3,
            Size = UDim2.fromScale(0, 0),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.2)
        }, {
            src.createElement(RewardTile, {
                Simple = true,
                DisablePreview = true,
                Reward = p1.Reward
            }),
            src.createElement(Ripple)
        })
    })
end

return {
    RewardNotificationTile = src2.new(src)(v1)
}
