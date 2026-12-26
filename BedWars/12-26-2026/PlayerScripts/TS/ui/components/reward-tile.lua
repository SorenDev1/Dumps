-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local RewardShowcase = RuntimeLib.import(script, script.Parent.Parent.Parent, "controllers", "global", "reward", "ui", "reward-showcase").RewardShowcase
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local LockerPreviewUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "locker-preview-util").LockerPreviewUtil
local RewardUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward", "reward-utils").RewardUtils
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent, "types", "app-config").BedwarsAppIds

local function v1(p1, p2) -- line: 15
    -- upvalues: Flamework (copy), ColorUtil (copy), KnitClient (copy), Maid (copy), src (copy), RunService (copy), RewardShowcase (copy), BedwarsImageId (copy), LockerPreviewUtil (copy), RewardUtils (copy), BedwarsAppIds (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v2 = RewardUtils.getRewardColors(p1.Reward)
    local consumable = p1.Reward.consumable
    local crate, v3

    if consumable then
        crate = consumable
        v3 = true
    else
        local bedCoins = p1.Reward.bedCoins

        if bedCoins == 0 then
            v3 = false
        elseif bedCoins == bedCoins and bedCoins then
            crate = bedCoins
            v3 = true
        else
            v3 = false
        end
    end

    if not v3 then
        crate = p1.Reward.crate or p1.Reward.eventCurrency or p1.Reward.clanShopContribution
    end

    local v4 = src.createRef()
    local v5 = not p1.DisablePreview and LockerPreviewUtil.canPreview(p1.Reward)

    useEffect(function() -- line: 29
        -- upvalues: v4 (copy), Maid (copy), RunService (copy)
        local v6 = Maid.new()
        local v7 = v4:getValue()

        if v7 then
            v6:GiveTask(RunService.Heartbeat:Connect(function(p3) -- line: 34
                -- upvalues: v7 (copy)
                v7.Rotation = (v7.Rotation + 45 * p3) % 360
            end))
        end

        return function() -- line: 39
            -- upvalues: v6 (copy)
            v6:DoCleaning()
        end
    end, {})

    local t1 = {
        Size = UDim2.fromScale(1, 1),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        BackgroundTransparency = 1,
        SizeConstraint = Enum.SizeConstraint.RelativeXX,
        [src.Event.Activated] = function() -- line: 49
            -- upvalues: p1 (copy), v5 (copy), Flamework (copy), KnitClient (copy), LockerPreviewUtil (copy), BedwarsAppIds (copy)
            local v8 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):isAppOpen(BedwarsAppIds.STORE_MENU_APP)

            if v8 and p1.Reward.kit ~= nil and not p1.DisablePreview then
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.KIT_DETAILS_APP, {
                    SelectedKit = p1.Reward.kit
                })

                return nil
            end

            if not v5 then
                return nil
            end

            local v9 = LockerPreviewUtil.rewardToPreviewItem(p1.Reward)
            local v10 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):isAppOpen(BedwarsAppIds.BATTLEPASS)

            KnitClient.Controllers.LockerPreviewController:openFullscreenPreview(v9, {
                onOpen = function() -- onOpen | line: 63
                    -- upvalues: KnitClient (copy)
                    KnitClient.Controllers.LobbyHudController:unmountLobbyHud()
                    KnitClient.Controllers.HotbarController:unmountHotbar()
                end,
                onClose = function() -- onClose | line: 67
                    -- upvalues: v8 (copy), v10 (copy), Flamework (copy), KnitClient (copy), BedwarsAppIds (copy)
                    if v8 then
                        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.STORE_MENU_APP, {
                            AppId = BedwarsAppIds.STORE_MENU_APP
                        })
                        KnitClient.Controllers.LobbyHudController:unmountLobbyHud()
                        KnitClient.Controllers.HotbarController:unmountHotbar()
                    elseif v10 then
                        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.BATTLEPASS, {})
                    end

                    KnitClient.Controllers.LockerPreviewController:closePreview()
                end
            })
        end,
        ZIndex = p1.ZIndex
    }
    local ImageButtonProps = p1.ImageButtonProps

    if ImageButtonProps then
        for v11, v12 in ImageButtonProps do
            t1[v11] = v12
        end
    end

    local t3 = {}
    local v13 = #t3
    local v14 = not p1.IgnoreAspectRatio and src.createElement("UIAspectRatioConstraint", {
        AspectRatio = 1
    })

    if v14 then
        t3[v13 + 1] = v14
    end

    local _ = #t3
    local t4 = {
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        Transparency = p1.Transparency
    }
    local t5 = {}
    local v15 = #t5
    local t6 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.2, 0.2),
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.fromScale(0.97, 0.01),
        ScaleType = Enum.ScaleType.Fit,
        Image = BedwarsImageId.EYE_SOLID,
        Visible = v5
    }
    local ZIndex = p1.ZIndex

    if ZIndex == nil then
        ZIndex = 1
    end

    t6.ZIndex = ZIndex + 1
    t5.PreviewIcon = src.createElement("ImageLabel", t6)

    local v16 = not p1.IgnoreAspectRatio and src.createElement("UIAspectRatioConstraint", {
        AspectRatio = 1
    })

    if v16 then
        t5[v15 + 1] = v16
    end

    local v17 = #t5

    t5[v17 + 1] = src.createElement("UICorner", {
        CornerRadius = UDim.new(0, 5)
    })
    t5[v17 + 2] = src.createElement("UIGradient", {
        Rotation = 90,
        Color = if v2 then ColorSequence.new({
            ColorSequenceKeypoint.new(0, ColorUtil.darken(v2.backgroundColor, 0.6)),
            ColorSequenceKeypoint.new(1, ColorUtil.brighten(v2.backgroundColor, 0.1))
        }) else ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(33, 33, 33)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(41, 44, 59))
        })
    })
    t5[v17 + 3] = src.createElement("UIStroke", {
        Thickness = 2,
        Color = ColorUtil.brighten(v2.backgroundColor, 0.25),
        Transparency = p1.Transparency
    }, {
        src.createElement("UIGradient", {
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(0.7, 0),
                NumberSequenceKeypoint.new(1, 1)
            }),
            [src.Ref] = v4
        })
    })

    local t8 = {
        Reward = p1.Reward
    }
    local v19, v20

    if crate == 0 then
        v20 = false
    elseif crate == crate and crate then
        v19 = crate
        v20 = true
    else
        v20 = false
    end

    if not v20 then
        v19 = p1.Simple
    end

    t8.Size = if v19 ~= 0 and v19 == v19 and v19 then UDim2.fromScale(0.8, 0.8) else UDim2.fromScale(0.8, 0.775)

    local _UDim2 = UDim2
    local v21, v22

    if crate == 0 then
        v22 = false
    elseif crate == crate and crate then
        v21 = crate
        v22 = true
    else
        v22 = false
    end

    if not v22 then
        v21 = p1.Simple
    end

    t8.Position = _UDim2.fromScale(0.5, v21 ~= 0 and v21 == v21 and not not v21 and 0.5 or 0.4)
    t8.AnchorPoint = Vector2.new(0.5, 0.5)
    t8.GroupTransparency = p1.Transparency

    local ZIndex2 = p1.ZIndex

    if ZIndex2 == nil then
        ZIndex2 = 1
    end

    t8.ZIndex = ZIndex2 + 1
    t5[v17 + 4] = src.createElement(RewardShowcase, t8)

    if crate == 0 or crate ~= crate then
        crate = false
    end

    local v23 = not crate

    if v23 then
        local t9 = {
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 0.225),
            Position = UDim2.fromScale(0.5, 1),
            AnchorPoint = Vector2.new(0.5, 1),
            BackgroundColor3 = ColorUtil.WHITE
        }
        local ZIndex = p1.ZIndex

        if ZIndex == nil then
            ZIndex = 11
        end

        t9.ZIndex = ZIndex + 1
        t9.Transparency = p1.Transparency
        t9.Visible = not p1.Simple

        local t10 = {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 4)
            })
        }
        local v24 = #t10
        local t11 = {
            TextScaled = true,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.85, 0.9),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Text = RewardUtils.getRewardName(p1.Reward),
            TextColor3 = Color3.fromRGB(39, 39, 39),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextTransparency = p1.Transparency
        }
        local ZIndex2 = p1.ZIndex

        if ZIndex2 == nil then
            ZIndex2 = 11
        end

        t11.ZIndex = ZIndex2 + 1
        t10[v24 + 1] = src.createElement("TextLabel", t11)
        v23 = src.createFragment({
            RewardNameContainer = src.createElement("Frame", t9, t10)
        })
    end

    if v23 then
        t5[v17 + 5] = v23
    end

    t3.RewardTile = src.createElement("Frame", t4, t5)

    return src.createFragment({
        RewardTilePreviewButton = src.createElement("ImageButton", t1, t3)
    })
end

return {
    RewardTile = src2.new(src)(v1)
}
