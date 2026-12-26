-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, ColorUtil, DarkBackground, DeviceUtil = out.AutoCanvasScrollingFrame, out.ColorUtil, out.DarkBackground, out.DeviceUtil
local Empty = out.Empty
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local HalloweenAbilityMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2024-event", "halloween-ability-meta").HalloweenAbilityMeta
local HalloweenAbilityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2024-event", "halloween-ability-util").HalloweenAbilityUtil

local function v2(p1, p2) -- line: 17
    -- upvalues: AutoCanvasScrollingFrame (copy), ColorUtil (copy), DarkBackground (copy), DeviceUtil (copy), Empty (copy), v1 (copy), src (copy), Players (copy), EntityUtil (copy), HalloweenAbilityMeta (copy), HalloweenAbilityUtil (copy)
    local _, _ = p2.useState, p2.useEffect
    local t1 = {}

    if DeviceUtil.isHoarceKat() then
        for v3, v4 in (v1.entries(HalloweenAbilityMeta)) do
            local _ = v3 - 1

            table.insert(t1, {
                tier = 2,
                abilityType = v4[1]
            })
        end
    else
        local v5 = v1.entries(HalloweenAbilityMeta)

        local function v6(p3) -- line: 23
            -- upvalues: t1 (copy), Players (copy), EntityUtil (copy), HalloweenAbilityUtil (copy)
            local v7 = p3[1]
            local v8 = HalloweenAbilityUtil:getAttributeName(v7)

            if Players.LocalPlayer:GetAttribute(v8) ~= true then
                return
            end

            local v9 = EntityUtil:getEntity(Players.LocalPlayer)

            if v9 ~= nil then
                v9 = v9:getInstance()
            end

            local t3 = {
                abilityType = v7
            }

            if v9 ~= nil then
                v9 = v9:GetAttribute(v8)
            end

            t3.tier = if v9 == nil then 0 else v9
            table.insert(t1, t3)
        end

        for v10, v11 in v5 do
            v6(v11, v10 - 1, v5)
        end
    end

    local t4 = {
        DisplayOrder = 20,
        ResetOnSpawn = false,
        IgnoreGuiInset = DeviceUtil.isSmallScreen()
    }
    local t5 = {
        src.createElement(DarkBackground, {
            BackgroundTransparency = 0.9,
            AppId = p1.AppId
        })
    }
    local v12 = #t5
    local t6 = {
        BorderSizePixel = 0,
        Size = UDim2.fromScale(0.6, 0.9),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = ColorUtil.WHITE
    }
    local t7 = {
        src.createElement("UIGradient", {
            Rotation = -90,
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(125, 69, 0)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0))
            }),
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0.1),
                NumberSequenceKeypoint.new(1, 0.1)
            })
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 10)
        }),
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 10)
        }),
        src.createElement(Empty, {
            LayoutOrder = 0,
            Size = UDim2.fromScale(1, 0.02)
        }),
        src.createElement("TextLabel", {
            Text = "CURRENT UPGRADES",
            TextScaled = true,
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Font = Enum.Font.LuckiestGuy,
            Size = UDim2.fromScale(1, 0.05),
            TextColor3 = ColorUtil.WHITE
        })
    }
    local v13 = #t7
    local t8 = {}
    local t9 = {
        Size = UDim2.new(0, 400, 0.9, 0) - UDim2.fromOffset(0, 10),
        Position = UDim2.fromScale(0, 0),
        AnchorPoint = Vector2.new(0, 0),
        LayoutOrder = 2
    }

    t9.ScrollingDirection = Enum.ScrollingDirection.Y
    t8.ScrollingFrameProps = t9

    local function v14(p4, p5) -- line: 126
        -- upvalues: ColorUtil (copy), src (copy), HalloweenAbilityMeta (copy)
        return src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            RichText = true,
            Size = UDim2.new(1, 0, 0, 20),
            Text = "<b>" .. HalloweenAbilityMeta[p4.abilityType].hudDescription .. "</b> x" .. tostring(p4.tier),
            LayoutOrder = p5,
            FontSize = Enum.FontSize.Size18,
            TextColor3 = ColorUtil.WHITE,
            Font = Enum.Font.Roboto
        })
    end

    local v16 = table.create(#t1)

    for v17, v18 in t1 do
        v16[v17] = v14(v18, v17 - 1, t1)
    end

    local t11 = {
        src.createElement("UIGridLayout", {
            HorizontalAlignment = "Center",
            VerticalAlignment = "Top",
            SortOrder = "LayoutOrder",
            FillDirectionMaxCells = 2,
            CellSize = UDim2.fromOffset(200, 30)
        })
    }
    local v19 = #t11

    for v20, v21 in v16 do
        t11[v19 + v20] = v21
    end

    t7[v13 + 1] = src.createElement(AutoCanvasScrollingFrame, t8, t11)
    t5[v12 + 1] = src.createElement("Frame", t6, t7)

    return src.createElement("ScreenGui", t4, t5)
end

local v22 = src2.new(src)(v2)

return {
    HalloweenAbilityViewApp = src3.connect(function(_, p7) -- line: 162
        local t12 = {}

        for v23, v24 in p7 do
            t12[v23] = v24
        end

        return t12
    end)(v22)
}
