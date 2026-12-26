-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Button, ButtonComponent, ColorUtil, DeviceUtil = out.Button, out.ButtonComponent, out.ColorUtil, out.DeviceUtil
local Empty, AudioManager = out.Empty, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local PlayerLevelUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player-level", "player-level-util").PlayerLevelUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local RewardUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward", "reward-utils").RewardUtils
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local RewardShowcase = RuntimeLib.import(script, script.Parent.Parent.Parent, "reward", "ui", "reward-showcase").RewardShowcase
local milestonesLayout = RuntimeLib.import(script, script.Parent, "milestones-config").milestonesLayout

local function v1(p1, p2) -- line: 20
    -- upvalues: Button (copy), ButtonComponent (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), AudioManager (copy), src (copy), BedwarsImageId (copy), PlayerLevelUtil (copy), default (copy), RewardUtils (copy), GameSound (copy), Theme (copy), RewardShowcase (copy), milestonesLayout (copy)
    local useEffect = p2.useEffect
    local v2 = p1.store.Bedwars.playerLevel >= p1.MilestoneRewardData.levelRequirement
    local v3

    for v4, v5 in p1.store.Bedwars.milestoneRewardsClaimed do
        local _ = v4 - 1

        if v5 == p1.MilestoneRewardData.id == true then
            v3 = v5
            break
        end

        v3 = nil
    end

    local v6 = not v3
    local displayTitle = p1.MilestoneRewardData.reward.displayTitle

    if displayTitle == nil then
        displayTitle = RewardUtils.getRewardType(p1.MilestoneRewardData.reward)
    end

    useEffect(function() -- line: 43
        -- upvalues: p1 (copy), v6 (copy), DeviceUtil (copy), default (copy)
        if v6 and p1.MilestoneRewardData.instantClaim and not DeviceUtil.isHoarceKat() then
            default.Client:Get("ClaimMilestoneReward"):CallServer(p1.MilestoneRewardData.id)
        end
    end, {})

    local t1 = {
        BorderSizePixel = 0,
        LayoutOrder = -1,
        BackgroundTransparency = 1,
        Size = UDim2.new(0, milestonesLayout.distanceX, 1, 0)
    }
    local t2 = {
        src.createElement("UIListLayout", {
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            FillDirection = Enum.FillDirection.Vertical,
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    local v7 = #t2
    local t3 = {
        BorderSizePixel = 0,
        LayoutOrder = 1,
        Size = UDim2.fromScale(0.9, 0.9),
        BackgroundTransparency = v2 and 0 or 0.5,
        BackgroundColor3 = Theme.backgroundPrimary
    }
    local t6 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        }),
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 10)
        }),
        src.createElement("Frame", {
            BorderSizePixel = 0,
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0.2),
            BackgroundTransparency = v2 and 0.55 or 0.75,
            BackgroundColor3 = ColorUtil.BLACK
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 6)
            }),
            src.createElement("TextLabel", {
                TextSize = 25,
                BackgroundTransparency = 1,
                LayoutOrder = 0,
                Size = UDim2.fromScale(1, 1),
                Text = "Lv. " .. tostring(p1.MilestoneRewardData.levelRequirement),
                TextColor3 = PlayerLevelUtil.getLevelColor(p1.MilestoneRewardData.levelRequirement),
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                TextTransparency = v2 and 0 or 0.5,
                TextXAlignment = Enum.TextXAlignment.Center
            })
        })
    }
    local v11 = #t6
    local image = p1.MilestoneRewardData.reward.image
    local t7, image2, v12

    if image == "" then
        v12 = true
    elseif image then
        t7 = {
            Position = UDim2.fromOffset(0, 0),
            Size = UDim2.fromScale(1, 1)
        }
        image2 = p1.MilestoneRewardData.reward.image

        if image2 == nil then
            image2 = BedwarsImageId.FREE_KIT_SLOT
        end

        v12 = false
    else
        v12 = true
    end

    local v13

    if v12 then
        v13 = src.createElement(RewardShowcase, {
            ZIndex = 10,
            Reward = p1.MilestoneRewardData.reward,
            Position = UDim2.fromOffset(0, 0),
            Size = UDim2.fromScale(1, 1)
        })
    else
        t7.Image = image2
        t7.ScaleType = Enum.ScaleType.Fit
        t7.BorderSizePixel = 0
        t7.BackgroundTransparency = 1
        t7.LayoutOrder = 2
        t7.ZIndex = 10
        v13 = src.createElement("ImageLabel", t7)
    end

    local t8 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 0.5)
    }
    local t10 = {
        src.createElement("Frame", {
            BorderSizePixel = 0,
            ZIndex = 100,
            Position = UDim2.fromOffset(0, 0),
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = Theme.backgroundPrimary,
            Transparency = (not v2 or v6) and 0.5 or 1
        })
    }

    t10[#t10 + 1] = v13
    t6[v11 + 1] = src.createElement(Empty, t8, t10)

    local v14 = not p1.MilestoneRewardData.instantClaim and v6 and v2 and src.createElement(ButtonComponent, {
        LayoutOrder = 3,
        Text = "CLAIM",
        TextSize = 20,
        Size = UDim2.fromScale(0.9, 0.2),
        BackgroundColor3 = Theme.backgroundSuccess,
        OnClick = function() -- OnClick | line: 151
            -- upvalues: p1 (copy), DeviceUtil (copy), AudioManager (copy), default (copy), GameSound (copy)
            if not DeviceUtil.isHoarceKat() and default.Client:Get("ClaimMilestoneReward"):CallServer(p1.MilestoneRewardData.id) then
                AudioManager:playAudio(GameSound.UI_REWARD)
            end
        end,
        TextColor3 = ColorUtil.WHITE
    })

    if v14 then
        t6[v11 + 2] = v14
    end

    local v15 = #t6
    local v16 = not (v6 and v2)

    v16 = v16 and src.createElement(Button, {
        BorderSizePixel = 0,
        LayoutOrder = 3,
        Selectable = true,
        Size = UDim2.fromScale(0.9, 0.2),
        BackgroundTransparency = v2 and 0.55 or 0.75,
        BackgroundColor3 = ColorUtil.BLACK,
        OnClick = function() -- OnClick | line: 175
        end
    }, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        }),
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder
        }),
        src.createElement("TextLabel", {
            TextSize = 15,
            BackgroundTransparency = 1,
            LayoutOrder = 0,
            Size = UDim2.fromScale(1, 0.4),
            Text = displayTitle,
            TextColor3 = Theme.textPrimary,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextTransparency = v2 and 0 or 0.5,
            TextXAlignment = Enum.TextXAlignment.Center,
            TextYAlignment = Enum.TextYAlignment.Center
        }),
        src.createElement("TextLabel", {
            TextSize = 20,
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0.4),
            Text = p1.MilestoneRewardData.description,
            TextColor3 = ColorUtil.WHITE,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextTransparency = v2 and 0 or 0.5,
            TextXAlignment = Enum.TextXAlignment.Center,
            TextYAlignment = Enum.TextYAlignment.Center
        })
    })

    if v16 then
        t6[v15 + 1] = v16
    end

    t2[v7 + 1] = src.createElement("Frame", t3, t6)
    t2[v7 + 2] = src.createElement("ImageLabel", {
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        LayoutOrder = 2,
        Size = UDim2.fromScale(0.15, 0.075),
        AutomaticSize = Enum.AutomaticSize.Y,
        Image = BedwarsImageId.TRIANGLE_DOWN,
        ImageColor3 = Theme.backgroundPrimary,
        ImageTransparency = v2 and 0 or 0.5,
        ScaleType = Enum.ScaleType.Stretch
    })

    return src.createFragment({
        MilestonesReward = src.createElement("Frame", t1, t2)
    })
end

return {
    MilestonesReward = src2.new(src)(v1)
}
