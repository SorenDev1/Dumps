-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, Empty = out.ColorUtil, out.DeviceUtil, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local EnchantTableUIUtil = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "enchant-table", "ui", "enchant-table-ui-util").EnchantTableUIUtil
local KillFeedCardEntity = RuntimeLib.import(script, script.Parent, "kill-feed-card-entity").KillFeedCardEntity
local KillFeedPayout = RuntimeLib.import(script, script.Parent, "kill-feed-payout").KillFeedPayout
local v1 = if DeviceUtil.isSmallScreen() then 12 else 30
local v2 = if DeviceUtil.isSmallScreen() then 7 else 16

local function v3(p1, p2) -- line: 15
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), Empty (copy), src (copy), TweenService (copy), EnchantTableUIUtil (copy), KillFeedCardEntity (copy), KillFeedPayout (copy), v2 (copy), v1 (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v4 = src.createRef()
    local v5 = src.createRef()
    local v7 = v1 + (if not p1.KillFeedData.killPayout or next(p1.KillFeedData.killPayout) == nil then 0 else v2)

    useEffect(function() -- line: 21
        -- upvalues: p1 (copy), v4 (copy), v5 (copy), TweenService (copy)
        local v8 = v4:getValue()
        local v9 = v5:getValue()

        local function v10() -- line: 24
            -- upvalues: v9 (copy), p1 (copy), TweenService (copy)
            local uiConfig = p1.uiConfig

            if uiConfig ~= nil then
                uiConfig = uiConfig.onEnterTween
            end

            if not v9 then
                return
            end

            local v11 = if uiConfig == nil then uiConfig else uiConfig.tweenInfo

            if v11 == nil then
                v11 = TweenInfo.new(0.3, Enum.EasingStyle.Exponential)
            end

            local v12 = if uiConfig == nil then uiConfig else uiConfig.position

            if v12 == nil then
                v12 = UDim2.fromScale(0, 0)
            end

            if uiConfig ~= nil then
                uiConfig = uiConfig.transparency
            end

            if uiConfig == nil then
                uiConfig = 0
            end

            local v13 = TweenService:Create(v9, v11, {
                Position = v12
            })
            local Descendants = v9:GetDescendants()

            local function v14(p3) -- line: 62
                -- upvalues: uiConfig (ref), v11 (ref), TweenService (copy)
                if p3:IsA("TextLabel") then
                    TweenService:Create(p3, v11, {
                        TextTransparency = uiConfig
                    }):Play()
                elseif p3:IsA("ImageLabel") then
                    TweenService:Create(p3, v11, {
                        ImageTransparency = uiConfig
                    }):Play()
                elseif p3:IsA("UIStroke") then
                    TweenService:Create(p3, v11, {
                        Transparency = uiConfig
                    }):Play()
                end
            end

            for v15, v16 in Descendants do
                v14(v16, v15 - 1, Descendants)
            end

            return v13
        end

        local function v17() -- line: 83
            -- upvalues: v9 (copy), p1 (copy), TweenService (copy)
            local uiConfig = p1.uiConfig

            if uiConfig ~= nil then
                uiConfig = uiConfig.onExitTween
            end

            if not v9 then
                return
            end

            local v18 = if uiConfig == nil then uiConfig else uiConfig.tweenInfo

            if v18 == nil then
                v18 = TweenInfo.new(0.3, Enum.EasingStyle.Exponential)
            end

            local v19 = if uiConfig == nil then uiConfig else uiConfig.position

            if v19 == nil then
                v19 = UDim2.fromScale(0, -0.25)
            end

            if uiConfig ~= nil then
                uiConfig = uiConfig.transparency
            end

            if uiConfig == nil then
                uiConfig = 1
            end

            local v20 = TweenService:Create(v9, v18, {
                Position = v19,
                BackgroundTransparency = uiConfig
            })
            local Descendants = v9:GetDescendants()

            local function v21(p4) -- line: 122
                -- upvalues: uiConfig (ref), v18 (ref), TweenService (copy)
                if p4:IsA("TextLabel") then
                    TweenService:Create(p4, v18, {
                        TextTransparency = uiConfig
                    }):Play()
                elseif p4:IsA("ImageLabel") then
                    TweenService:Create(p4, v18, {
                        ImageTransparency = uiConfig
                    }):Play()
                elseif p4:IsA("UIStroke") or p4:IsA("Frame") then
                    TweenService:Create(p4, v18, {
                        Transparency = uiConfig
                    }):Play()
                end
            end

            for v22, v23 in Descendants do
                v21(v23, v22 - 1, Descendants)
            end

            return v20
        end

        if v9 then
            local v24 = v10()

            if v24 ~= nil then
                v24:Play()
            end
        end

        task.spawn(function() -- line: 149
            -- upvalues: v8 (copy), v17 (copy)
            task.delay(5, function() -- line: 150
                -- upvalues: v8 (copy), v17 (copy)
                local v25 = v17()

                if v25 ~= nil then
                    v25:Play()
                end

                if v25 ~= nil then
                    v25.Completed:Wait()
                end

                if v8 ~= nil then
                    v8:Destroy()
                end
            end)
        end)

        return function() -- line: 166
        end
    end, {})

    local t1 = {
        Size = UDim2.new(0, 0, 0, v7),
        AutomaticSize = "X",
        BorderSizePixel = 0,
        [src.Ref] = v4
    }
    local t2 = {}
    local _ = #t2
    local t3 = {
        Size = UDim2.new(1, 0, 1, 0),
        AutomaticSize = "X",
        Position = UDim2.fromScale(-1, 0),
        BorderSizePixel = 0,
        LayoutOrder = 2,
        [src.Ref] = v5
    }
    local t4 = {}
    local v26 = #t4
    local t5 = {
        AutomaticSize = "X",
        BorderSizePixel = 0,
        LayoutOrder = 2,
        Size = UDim2.new(1, 0, 1, 0)
    }
    local t6 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            VerticalAlignment = "Center",
            HorizontalAlignment = "Center",
            Padding = UDim.new(0, 0)
        })
    }
    local v27 = #t6
    local killIcons = p1.KillFeedData.killIcons

    if killIcons then
        local killIcons2 = p1.KillFeedData.killIcons

        local function v28(p5, p6) -- line: 205
            -- upvalues: src (copy)
            return src.createFragment({
                KillFeedIcon = src.createElement("ImageLabel", {
                    ScaleType = "Fit",
                    SizeConstraint = "RelativeYY",
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    ImageTransparency = 1,
                    Size = UDim2.fromScale(1, 1),
                    Image = p5,
                    LayoutOrder = p6
                })
            })
        end

        local v30 = table.create(#killIcons2)

        for v31, v32 in killIcons2 do
            v30[v31] = v28(v32, v31 - 1, killIcons2)
        end

        local t7 = {
            AutomaticSize = "X",
            BackgroundTransparency = 0.3,
            BorderSizePixel = 0,
            LayoutOrder = 2,
            Size = UDim2.fromScale(0, 1),
            BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        }
        local t10 = {
            src.createElement("UIPadding", {
                PaddingTop = UDim.new(0, DeviceUtil.isSmallScreen() and 2 or 6),
                PaddingBottom = UDim.new(0, DeviceUtil.isSmallScreen() and 2 or 6),
                PaddingLeft = UDim.new(0, DeviceUtil.isSmallScreen() and 4 or 6),
                PaddingRight = UDim.new(0, DeviceUtil.isSmallScreen() and 4 or 6)
            }),
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                SortOrder = "LayoutOrder",
                VerticalAlignment = "Center",
                HorizontalAlignment = "Center",
                Padding = UDim.new(0, DeviceUtil.isSmallScreen() and 3 or 6)
            })
        }
        local v34 = #t10

        for v35, v36 in v30 do
            t10[v34 + v35] = v36
        end

        killIcons = src.createFragment({
            KillFeedIconsWrapper = src.createElement("Frame", t7, t10)
        })
    end

    local t11 = {
        Size = UDim2.new(1, 0, 0, v1)
    }
    local t12 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            SortOrder = "LayoutOrder",
            VerticalAlignment = "Center",
            HorizontalAlignment = "Center",
            Padding = UDim.new(0, 0)
        }),
        src.createElement(KillFeedCardEntity, {
            Position = "left",
            Entity = p1.KillFeedData.killer
        })
    }

    t12[#t12 + 1] = killIcons
    t12[#t12 + 1] = src.createElement(KillFeedCardEntity, {
        Position = "right",
        Entity = p1.KillFeedData.victim
    })
    t6[v27 + 1] = src.createElement(Empty, t11, t12)

    local v37 = p1.KillFeedData.killPayout and src.createElement(KillFeedPayout, {
        Size = UDim2.new(1, 0, 0, v2),
        killPayout = p1.KillFeedData.killPayout
    })

    if v37 then
        t6[v27 + 2] = v37
    end

    t4.KillFeedCardInner = src.createElement(Empty, t5, t6)

    local createFragment, t13, createElement, t14, t15, createElement2, t16, new, v38, v39

    if p1.KillFeedData.multiKillCount ~= nil then
        if p1.KillFeedData.multiKillCount > 1 then
            createFragment = src.createFragment
            t13 = {}
            createElement = src.createElement
            t14 = {
                AutomaticSize = "X",
                BackgroundTransparency = 0.3,
                BorderSizePixel = 0,
                LayoutOrder = 0,
                Size = UDim2.new(0, 0, 0, v1),
                AnchorPoint = Vector2.new(1, 0),
                Position = UDim2.fromScale(0, 0),
                BackgroundColor3 = Color3.fromRGB(0, 0, 0)
            }
            t15 = {}
            createElement2 = src.createElement
            t16 = {}
            new = UDim.new
            v38 = if DeviceUtil.isSmallScreen() then 3 else 6
            t16.PaddingLeft = new(0, v38)
            t16.PaddingRight = UDim.new(0, DeviceUtil.isSmallScreen() and 3 or 6)
            t15[1] = createElement2("UIPadding", t16)
            t15.MultiKillText = src.createElement("TextLabel", {
                AutomaticSize = "X",
                AutoLocalize = false,
                SizeConstraint = "RelativeYY",
                TextYAlignment = "Center",
                BackgroundTransparency = 1,
                TextTransparency = 1,
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Size = UDim2.fromScale(0, 0.5),
                Text = EnchantTableUIUtil.convertToRoman(p1.KillFeedData.multiKillCount),
                TextColor3 = ColorUtil.WHITE,
                Font = Enum.Font.GothamBold,
                TextSize = DeviceUtil.isSmallScreen() and 8 or 14
            })
            t13.MultiKillCountBox = createElement("Frame", t14, t15)
            v39 = createFragment(t13)
        else
            v39 = false
        end
    else
        v39 = false
    end

    if v39 then
        t4[v26 + 1] = v39
    end

    t2.KillFeedCard = src.createElement(Empty, t3, t4)

    return src.createFragment({
        KillFeedCardWrapper = src.createElement(Empty, t1, t2)
    })
end

return {
    KillFeedCard = src2.new(src)(v3)
}
