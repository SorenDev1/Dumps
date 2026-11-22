-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, StringUtil = out.ColorUtil, out.StringUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local RunService, TweenService = services.RunService, services.TweenService
local EventCurrencyMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-currency", "event-currency-metadata").EventCurrencyMeta
local Thanksgiving2026Constants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "events", "thanksgiving-2026", "thanksgiving-2026-constants").Thanksgiving2026Constants
local RewardUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward", "reward-utils").RewardUtils
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local v1 = Color3.fromRGB(245, 166, 35)
local v2 = Color3.fromRGB(56, 38, 24)
local v3 = Font.fromName("Roboto", Enum.FontWeight.Bold)

local function v4(p1, p2) -- line: 27
    -- upvalues: ColorUtil (copy), StringUtil (copy), src (copy), RunService (copy), TweenService (copy), EventCurrencyMeta (copy), Thanksgiving2026Constants (copy), RewardUtils (copy), Theme (copy), v1 (copy), v2 (copy), v3 (copy)
    local useBinding, useEffect, useValue = p2.useBinding, p2.useEffect, p2.useValue
    local v5 = Thanksgiving2026Constants.getMilestoneProgress(p1.TotalDonated)
    local v6 = if p1.EventEnded then 1 else v5.percent
    local v7, v8 = useBinding(v6)
    local v9 = useValue(v6)
    local v10 = useValue(v5.reachedCount)

    useEffect(function() -- line: 39
        -- upvalues: p1 (copy), v5 (copy), v6 (copy), v8 (copy), v9 (copy), v10 (copy), RunService (copy), TweenService (copy), Thanksgiving2026Constants (copy)
        local value = v9.value
        local v11 = not p1.EventEnded and v5.reachedCount > v10.value and v5.nextMilestone ~= nil

        v10.value = v5.reachedCount

        local v12 = if v11 then 1 - value + v6 else v6 - value

        if v12 == 0 then
            return nil
        end

        local elapsed = os.clock()
        local connection

        connection = RunService.RenderStepped:Connect(function() -- line: 52
            -- upvalues: value (copy), v12 (copy), elapsed (copy), connection (ref), v6 (copy), v8 (copy), v9 (copy), TweenService (copy), Thanksgiving2026Constants (copy)
            local v14 = math.min((os.clock() - elapsed) / Thanksgiving2026Constants.DONATE_INTERVAL, 1)
            local Value = TweenService:GetValue(v14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
            local v15 = if v14 >= 1 then v6 else value + v12 * Value

            if v15 > 1 then
                v15 -= 1
            end

            v9.value = v15
            v8(v15)

            if v14 >= 1 then
                connection:Disconnect()
            end
        end)

        return function() -- line: 65
            -- upvalues: connection (ref)
            return connection:Disconnect()
        end
    end, {
        v6,
        v5.reachedCount
    })

    local nextMilestone = v5.nextMilestone
    local name = EventCurrencyMeta[Thanksgiving2026Constants.CURRENCY].name
    local v16, v17

    if p1.EventEnded then
        v16 = StringUtil.formatNumberWithCommas(p1.CommunityTotal) .. " " .. name .. " donated globally"
        v17 = "You donated " .. StringUtil.formatNumberWithCommas(p1.TotalDonated) .. " " .. name
    else
        v16 = if nextMilestone then StringUtil.formatNumberWithCommas(p1.TotalDonated) .. " / " .. StringUtil.formatNumberWithCommas(nextMilestone.foodRequired) else "All milestones complete!"
        v17 = "You have " .. StringUtil.formatNumberWithCommas(p1.FoodOnHand) .. " " .. name
    end

    local v18 = if p1.EventEnded then nil elseif nextMilestone == nil then nextMilestone else nextMilestone.reward
    local v19 = if v18 then RewardUtils.getRewardImageId(v18) else nil
    local v20 = if v18 == nil then v18 else v18.bedCoins
    local v21

    if v18 ~= nil then
        local t1 = {
            BackgroundTransparency = 0.15,
            BorderSizePixel = 0,
            Size = UDim2.fromOffset(44, 44),
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.fromOffset(336, 43),
            BackgroundColor3 = v2
        }
        local t2 = {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 8)
            }),
            src.createElement("UIStroke", {
                Thickness = 2,
                Transparency = 0.1,
                Color = v1
            }),
            if v19 == nil then src.createFragment({
                Name = src.createElement("TextLabel", {
                    BackgroundTransparency = 1,
                    TextScaled = true,
                    Size = UDim2.fromScale(0.9, 0.9),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    Text = RewardUtils.getRewardName(v18),
                    TextColor3 = ColorUtil.WHITE,
                    FontFace = v3
                })
            }) else src.createFragment({
                Icon = src.createElement("ImageLabel", {
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(0.8, 0.8),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    Image = v19,
                    ScaleType = Enum.ScaleType.Fit
                })
            })
        }
        local v25 = #t2
        local v26 = if v20 == nil then nil else src.createFragment({
            Amount = src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                TextSize = 13,
                TextStrokeTransparency = 0.2,
                ZIndex = 2,
                Size = UDim2.new(1, 0, 0, 14),
                AnchorPoint = Vector2.new(0.5, 1),
                Position = UDim2.new(0.5, 0, 1, -1),
                Text = StringUtil.formatNumberWithCommas(v20),
                TextColor3 = ColorUtil.WHITE,
                FontFace = v3
            })
        })

        if v26 then
            t2[v25 + 1] = v26
        end

        v21 = src.createFragment({
            NextReward = src.createElement("Frame", t1, t2)
        })
    end

    local t3 = {
        AlwaysOnTop = false,
        LightInfluence = 0,
        MaxDistance = 90,
        ResetOnSpawn = false,
        Adornee = p1.Adornee,
        Size = UDim2.fromOffset(380, 80),
        SizeOffset = Vector2.new(0, 0.5),
        StudsOffsetWorldSpace = p1.StudsOffsetWorldSpace
    }
    local t4 = {
        Title = src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            Text = "Cornucopia",
            TextSize = 24,
            TextStrokeTransparency = 0.4,
            Size = UDim2.fromOffset(280, 26),
            Position = UDim2.fromOffset(50, 0),
            TextColor3 = Theme.textPrimary,
            FontFace = v3,
            TextXAlignment = Enum.TextXAlignment.Center,
            TextYAlignment = Enum.TextYAlignment.Center
        }),
        if p1.EventEnded then src.createFragment({
            GlobalTotal = src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                TextSize = 22,
                TextStrokeTransparency = 0.3,
                Size = UDim2.fromOffset(380, 26),
                Position = UDim2.fromOffset(0, 30),
                Text = v16,
                TextColor3 = v1,
                FontFace = v3,
                TextXAlignment = Enum.TextXAlignment.Center,
                TextYAlignment = Enum.TextYAlignment.Center
            })
        }) else src.createFragment({
            ProgressBar = src.createElement("Frame", {
                BackgroundTransparency = 0.15,
                BorderSizePixel = 0,
                Size = UDim2.fromOffset(280, 26),
                Position = UDim2.fromOffset(50, 30),
                BackgroundColor3 = v2
            }, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0, 8)
                }),
                src.createElement("UIStroke", {
                    Thickness = 2,
                    Transparency = 0.3,
                    Color = ColorUtil.BLACK
                }),
                Fill = src.createElement("Frame", {
                    BorderSizePixel = 0,
                    Size = v7:map(function(p3) -- line: 217
                        return UDim2.fromScale(p3, 1)
                    end),
                    BackgroundColor3 = v1,
                    Visible = v7:map(function(p4) -- line: 222
                        return p4 > 0
                    end)
                }, {
                    src.createElement("UICorner", {
                        CornerRadius = UDim.new(0, 8)
                    })
                }),
                ProgressText = src.createElement("TextLabel", {
                    BackgroundTransparency = 1,
                    TextSize = 18,
                    TextStrokeTransparency = 0.3,
                    ZIndex = 2,
                    Size = UDim2.fromScale(1, 1),
                    Text = v16,
                    TextColor3 = ColorUtil.WHITE,
                    FontFace = v3,
                    TextXAlignment = Enum.TextXAlignment.Center,
                    TextYAlignment = Enum.TextYAlignment.Center
                })
            })
        })
    }
    local v27 = #t4

    if v21 then
        t4[v27 + 1] = v21
    end

    local _ = #t4

    t4.Footer = src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        TextSize = 14,
        TextStrokeTransparency = 0.4,
        Size = UDim2.fromOffset(280, 18),
        Position = UDim2.fromOffset(50, 60),
        Text = v17,
        TextColor3 = Theme.textSecondary,
        FontFace = v3,
        TextXAlignment = Enum.TextXAlignment.Center,
        TextYAlignment = Enum.TextYAlignment.Center
    })

    return src.createFragment({
        CornucopiaProgressBillboard = src.createElement("BillboardGui", t3, t4)
    })
end

return {
    CornucopiaProgressBillboard = src2.new(src)(v4)
}
