-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ProgressBar, UIUtil = out.ProgressBar, out.UIUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local attributes = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "attributes")
local InfectedDisruptorPointsAttr, InfectedProwlerPointsAttr, InfectedRushPointsAttr, InfectedTankPointsAttr = attributes.InfectedDisruptorPointsAttr, attributes.InfectedProwlerPointsAttr, attributes.InfectedRushPointsAttr, attributes.InfectedTankPointsAttr
local INFECTED_SCALING_DEFINITION = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "infected", "infected-scaling-definitions").INFECTED_SCALING_DEFINITION
local InfectedVariantType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "infected", "infected-variant-type").InfectedVariantType
local GetAttribute = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "typesafe-attributes").GetAttribute
local getAllScalingTiers, getLocalPlayerInfectedPoints, getPlayerScalingTierProgress, getProgress

local function v1(_, p2) -- line: 18
    -- upvalues: ProgressBar (copy), UIUtil (copy), src (copy), Players (copy), InfectedDisruptorPointsAttr (copy), InfectedProwlerPointsAttr (copy), InfectedRushPointsAttr (copy), InfectedTankPointsAttr (copy), GetAttribute (copy), getAllScalingTiers (ref), getLocalPlayerInfectedPoints (ref), getPlayerScalingTierProgress (ref), getProgress (ref)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(0)
    local v4, v5 = useState(getAllScalingTiers()[1])
    local v6, v7 = useState(getAllScalingTiers()[2])
    local v8, v9 = useState(0.01)

    useEffect(function() -- line: 25
        -- upvalues: v3 (copy), Players (copy), InfectedDisruptorPointsAttr (copy), InfectedProwlerPointsAttr (copy), InfectedRushPointsAttr (copy), InfectedTankPointsAttr (copy), GetAttribute (copy), getLocalPlayerInfectedPoints (ref)
        Players.LocalPlayer:GetAttributeChangedSignal("InfectedVariantType"):Connect(function() -- line: 26
            -- upvalues: v3 (copy), getLocalPlayerInfectedPoints (ref)
            v3(getLocalPlayerInfectedPoints())
        end)
        Players.LocalPlayer:GetAttributeChangedSignal(InfectedTankPointsAttr.Name):Connect(function() -- line: 30
            -- upvalues: v3 (copy), Players (copy), InfectedTankPointsAttr (copy), GetAttribute (copy)
            local v10 = GetAttribute(Players.LocalPlayer, InfectedTankPointsAttr)

            if v10 == nil then
                v10 = 0
            end

            v3(v10)
        end)
        Players.LocalPlayer:GetAttributeChangedSignal(InfectedRushPointsAttr.Name):Connect(function() -- line: 38
            -- upvalues: v3 (copy), Players (copy), InfectedRushPointsAttr (copy), GetAttribute (copy)
            local v11 = GetAttribute(Players.LocalPlayer, InfectedRushPointsAttr)

            if v11 == nil then
                v11 = 0
            end

            v3(v11)
        end)
        Players.LocalPlayer:GetAttributeChangedSignal(InfectedDisruptorPointsAttr.Name):Connect(function() -- line: 46
            -- upvalues: v3 (copy), Players (copy), InfectedDisruptorPointsAttr (copy), GetAttribute (copy)
            local v12 = GetAttribute(Players.LocalPlayer, InfectedDisruptorPointsAttr)

            if v12 == nil then
                v12 = 0
            end

            v3(v12)
        end)
        Players.LocalPlayer:GetAttributeChangedSignal(InfectedProwlerPointsAttr.Name):Connect(function() -- line: 54
            -- upvalues: v3 (copy), Players (copy), InfectedProwlerPointsAttr (copy), GetAttribute (copy)
            local v13 = GetAttribute(Players.LocalPlayer, InfectedProwlerPointsAttr)

            if v13 == nil then
                v13 = 0
            end

            v3(v13)
        end)
    end, {})
    useEffect(function() -- line: 63
        -- upvalues: v2 (copy), v5 (copy), v7 (copy), v9 (copy), getAllScalingTiers (ref), getPlayerScalingTierProgress (ref), getProgress (ref)
        local v14 = getPlayerScalingTierProgress(getAllScalingTiers(), v2)

        v5(v14.prev)
        v7(v14.next)
        v9(getProgress(v2, v14.prev, v14.next))
    end, { v2 })

    local t1 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UIUtil:getActionBarPosition(),
        AnchorPoint = Vector2.new(0.5, 1),
        Size = UDim2.fromScale(0.35, 0.04)
    }
    local t2 = {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 12.441176470588236
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Center",
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    local v15 = #t2
    local t3 = {
        SizeConstraint = "RelativeYY",
        BackgroundTransparency = 1,
        ImageTransparency = 0,
        Size = UDim2.fromScale(1, 1)
    }

    t3.Image = if v4 ~= nil then v4.progressBarIcon else v4
    t3.LayoutOrder = 0
    t2.PreviousTierRepresentativeImage = src.createElement("ImageLabel", t3)
    t2[v15 + 1] = src.createElement(ProgressBar, {
        LayoutOrder = 1,
        AcceptZero = true,
        Progress = v8
    })

    local t4 = {
        SizeConstraint = "RelativeYY",
        BackgroundTransparency = 1,
        ImageTransparency = 0,
        Size = UDim2.fromScale(1, 1)
    }

    t4.Image = if v6 ~= nil then v6.progressBarIcon else v6
    t4.LayoutOrder = 2
    t2.NextTierRepresentativeImage = src.createElement("ImageLabel", t4)

    return src.createElement("Frame", t1, t2)
end

function getPlayerScalingTierProgress(p3, p4) -- line: 121
    local n1 = 0
    local v17 = false
    local v18
    local v16

    while true do
        if v17 then
            n1 += 1
        else
            v17 = true
        end

        if n1 < #p3 then
            if p3[n1 + 1].minPointsRequired <= p4 then
                v16 = p3[n1 + 1]
                continue
            end

            v18 = p3[n1 + 1]
        else
            v18 = nil
        end

        break
    end

    return {
        prev = v16,
        next = v18
    }
end

function getAllScalingTiers() -- line: 149
    -- upvalues: Players (copy), INFECTED_SCALING_DEFINITION (copy)
    local scalingTiers = INFECTED_SCALING_DEFINITION[Players.LocalPlayer:GetAttribute("InfectedVariantType")].scalingTiers

    local function v19(p5, p6) -- line: 152
        return p5.minPointsRequired < p6.minPointsRequired
    end

    table.sort(scalingTiers, v19)

    return scalingTiers
end

function getProgress(p7, p8, p9) -- line: 158
    local v20 = if p8 == nil then p8 else p8.minPointsRequired

    if v20 == nil then
        v20 = 0
    end

    local v21 = p7 - v20
    local v22 = if p9 == nil then p9 else p9.minPointsRequired

    if v22 == nil then
        v22 = p7
    end

    return v21 / (v22 - v20)
end

function getLocalPlayerInfectedPoints() -- line: 180
    -- upvalues: Players (copy), InfectedDisruptorPointsAttr (copy), InfectedProwlerPointsAttr (copy), InfectedRushPointsAttr (copy), InfectedTankPointsAttr (copy), InfectedVariantType (copy), GetAttribute (copy)
    local InfectedVariantType2 = Players.LocalPlayer:GetAttribute("InfectedVariantType")

    if InfectedVariantType2 == InfectedVariantType.TANK then
        local v23 = GetAttribute(Players.LocalPlayer, InfectedTankPointsAttr)

        if v23 == nil then
            v23 = 0
        end

        return v23
    end

    if InfectedVariantType2 == InfectedVariantType.RUSH then
        local v24 = GetAttribute(Players.LocalPlayer, InfectedRushPointsAttr)

        if v24 == nil then
            v24 = 0
        end

        return v24
    end

    if InfectedVariantType2 == InfectedVariantType.DISRUPTOR then
        local v25 = GetAttribute(Players.LocalPlayer, InfectedDisruptorPointsAttr)

        if v25 == nil then
            v25 = 0
        end

        return v25
    end

    if InfectedVariantType2 ~= InfectedVariantType.PROWLER then
        return
    end

    local v26 = GetAttribute(Players.LocalPlayer, InfectedProwlerPointsAttr)

    if v26 == nil then
        v26 = 0
    end

    return v26
end

return {
    InfectionPointsBar = src2.new(src)(v1)
}
