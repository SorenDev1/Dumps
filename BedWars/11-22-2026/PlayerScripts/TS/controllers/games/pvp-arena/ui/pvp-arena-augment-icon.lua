-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, Empty, TooltipContainer = out.AutoSizedText, out.Empty, out.TooltipContainer
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local getPvpArenaAugmentCategoryMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "pvp-arena", "augments", "pvp-arena-augment-category-meta").getPvpArenaAugmentCategoryMeta
local PvPArenaAugmentClass = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "pvp-arena", "augments", "pvp-arena-augment-class").PvPArenaAugmentClass
local getPvpArenaAugmentClassMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "pvp-arena", "augments", "pvp-arena-augment-class-meta").getPvpArenaAugmentClassMeta
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "pvp-arena", "augments", "pvp-arena-augment-meta")
local getPvPArenaAugmentDescription, getPvPArenaAugmentMeta = v1.getPvPArenaAugmentDescription, v1.getPvPArenaAugmentMeta
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

local function v2(p1, p2) -- line: 18
    -- upvalues: AutoSizedText (copy), Empty (copy), TooltipContainer (copy), Maid (copy), src (copy), RunService (copy), getPvpArenaAugmentCategoryMeta (copy), PvPArenaAugmentClass (copy), getPvpArenaAugmentClassMeta (copy), getPvPArenaAugmentDescription (copy), getPvPArenaAugmentMeta (copy), images (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v3 = getPvPArenaAugmentMeta(p1.Augment)
    local v4 = getPvpArenaAugmentCategoryMeta(v3.augmentCategory)
    local augmentClass = v3.augmentClass

    if augmentClass == nil then
        augmentClass = PvPArenaAugmentClass.STAT
    end

    local v5 = getPvpArenaAugmentClassMeta(augmentClass)
    local v6, v7 = useState(0)

    useEffect(function() -- line: 29
        -- upvalues: v7 (copy), Maid (copy), RunService (copy)
        local v8 = Maid.new()
        local v9 = math.random() * 30
        local v10 = math.random() * 0.2 + 0.9

        v8:GiveTask(RunService.Heartbeat:Connect(function(p3) -- line: 33
            -- upvalues: v9 (ref), v10 (copy), v7 (copy)
            v9 += p3 * v10
            v7(v9)
        end))

        return function() -- line: 37
            -- upvalues: v8 (copy)
            v8:DoCleaning()
        end
    end, {})

    local t1 = {}
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v12, v13 in FrameProps do
            t1[v12] = v13
        end
    end

    local t2 = {}
    local v14 = #t2
    local t3 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.915, 0.915),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Image = images.ui.common.icons.crystal_base
    }
    local FrameProps2 = p1.FrameProps

    if FrameProps2 ~= nil then
        FrameProps2 = FrameProps2.ZIndex
    end

    t3.ZIndex = if FrameProps2 == nil then 2 else FrameProps2
    t3.Rotation = 90
    t2.OuterHexagon = src.createElement("ImageLabel", t3, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1.1504424778761062
        }),
        src.createElement("UIGradient", {
            Color = v4.hexagonOutlineGradient,
            Rotation = 45 + v6 * 150
        })
    })

    local t4 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.815, 0.815),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Image = images.ui.common.icons.crystal_base
    }
    local FrameProps3 = p1.FrameProps

    if FrameProps3 ~= nil then
        FrameProps3 = FrameProps3.ZIndex
    end

    if FrameProps3 == nil then
        FrameProps3 = 3
    end

    t4.ZIndex = FrameProps3 + 1
    t4.Rotation = 90
    t2.InnerHexagon = src.createElement("ImageLabel", t4, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1.1497584541062802
        }),
        src.createElement("UIGradient", {
            Rotation = -45,
            Color = ColorSequence.new(Color3.fromRGB(23, 23, 23), Color3.fromRGB(97, 97, 97)),
            Offset = Vector2.new(0.5, 0)
        })
    })

    local t5 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.4, 0.4),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Image = v5.image
    }
    local FrameProps4 = p1.FrameProps

    if FrameProps4 ~= nil then
        FrameProps4 = FrameProps4.ZIndex
    end

    if FrameProps4 == nil then
        FrameProps4 = 4
    end

    t5.ZIndex = FrameProps4 + 2
    t2.CutoutImageIcon = src.createElement("ImageLabel", t5, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1.1497584541062802
        })
    })

    local t6 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.3233333333333333, 0.3233333333333333),
        Position = UDim2.new(0.85, 0, 0.85, 0),
        AnchorPoint = Vector2.new(1, 1),
        Image = v3.image
    }
    local FrameProps5 = p1.FrameProps

    if FrameProps5 ~= nil then
        FrameProps5 = FrameProps5.ZIndex
    end

    if FrameProps5 == nil then
        FrameProps5 = 5
    end

    t6.ZIndex = FrameProps5 + 3
    t2.CutoutImageSubIcon = src.createElement("ImageLabel", t6, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1.1497584541062802
        })
    })

    local EnableTooltip = p1.EnableTooltip

    if EnableTooltip then
        local t7 = {
            src.createElement(AutoSizedText, {
                TextSize = 16,
                Text = v3.displayName,
                Font = Enum.Font.SourceSansBold,
                Limits = Vector2.new(300, 60)
            })
        }
        local v15 = #t7
        local v16 = v4.title ~= nil and src.createElement(AutoSizedText, {
            TextSize = 14,
            Text = v4.title.displayName .. " Relic",
            Font = Enum.Font.SourceSans,
            TextColor3 = v4.title.color,
            Limits = Vector2.new(300, 60)
        })

        if v16 then
            t7[v15 + 1] = v16
        end

        t7[#t7 + 1] = src.createElement(AutoSizedText, {
            TextSize = 14,
            Text = getPvPArenaAugmentDescription(p1.Augment, true),
            Font = Enum.Font.SourceSans,
            TextColor3 = Color3.fromRGB(191, 191, 191),
            Limits = Vector2.new(300, 60)
        })
        EnableTooltip = src.createElement(TooltipContainer, {}, t7)
    end

    if EnableTooltip then
        t2[v14 + 1] = EnableTooltip
    end

    return src.createFragment({
        AugmentIcon = src.createElement(Empty, t1, t2)
    })
end

return {
    PvPArenaAugmentIcon = src2.new(src)(v2)
}
