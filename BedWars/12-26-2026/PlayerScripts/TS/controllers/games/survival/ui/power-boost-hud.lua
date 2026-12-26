-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, UserInputService = services.Players, services.UserInputService
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local anvil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "survival", "anvil")
local anvilBoostAttribute, anvilStats, displayedAnvilStats = anvil.anvilBoostAttribute, anvil.anvilStats, anvil.displayedAnvilStats
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local anvilIcons = RuntimeLib.import(script, script.Parent, "anvil-picker").anvilIcons

local function readBoosts() -- line: 15
    -- upvalues: Players (copy), anvilBoostAttribute (copy), anvilStats (copy), displayedAnvilStats (copy)
    local function v1(p1) -- line: 16
        -- upvalues: Players (copy), anvilBoostAttribute (copy), anvilStats (copy)
        local Attribute = Players.LocalPlayer:GetAttribute(anvilBoostAttribute(p1))

        if type(Attribute) ~= "number" or Attribute <= 0 then
            return nil
        end

        local v2

        for v3, v4 in anvilStats do
            local _ = v3 - 1

            if v4.stat == p1 == true then
                v2 = v4
                break
            end

            v2 = nil
        end

        if v2 then
            return {
                stat = p1,
                value = Attribute,
                title = v2.title,
                unit = v2.unit
            }
        end
    end

    local t1 = {}
    local n1 = 0

    for v5, v6 in displayedAnvilStats do
        local v7 = v1(v6, v5 - 1, displayedAnvilStats)

        if v7 ~= nil then
            n1 += 1
            t1[n1] = v7
        end
    end

    return t1
end

local function v8(_, p3) -- line: 56
    -- upvalues: src (copy), Players (copy), UserInputService (copy), BedwarsImageId (copy), anvilBoostAttribute (copy), displayedAnvilStats (copy), Theme (copy), anvilIcons (copy), readBoosts (copy)
    local useState, useEffect = p3.useState, p3.useEffect
    local v9, v10 = useState(false)
    local v11, v12 = useState(nil)
    local v13, v14 = useState((readBoosts()))

    useEffect(function() -- line: 62
        -- upvalues: v14 (copy), Players (copy), anvilBoostAttribute (copy), displayedAnvilStats (copy), readBoosts (copy)
        local function v15() -- line: 63
            -- upvalues: v14 (copy), readBoosts (copy)
            return v14((readBoosts()))
        end

        local v17 = table.create(#displayedAnvilStats)

        for v18, v19 in displayedAnvilStats do
            local _ = v18 - 1

            v17[v18] = Players.LocalPlayer:GetAttributeChangedSignal(anvilBoostAttribute(v19)):Connect(v15)
        end

        v14((readBoosts()))

        return function() -- line: 77
            -- upvalues: v17 (copy)
            local function v20(p4) -- line: 78
                return p4:Disconnect()
            end

            for v21, v22 in v17 do
                local _ = v21 - 1

                v22:Disconnect()
            end

            return nil
        end
    end, {})

    local v23 = if v9 then 0 else #v13
    local v24 = math.clamp(v23, 1, 3)
    local v26 = math.ceil(v23 / v24)
    local v28 = math.max(104, v24 * 68)
    local v29

    if v26 > 0 and v11 then
        for v30, v31 in v13 do
            local _ = v30 - 1

            if v31.stat == v11 == true then
                v29 = v31
                break
            end

            v29 = nil
        end

        if v29 ~= nil then
            v29 = v29.title
        end
    end

    local function v32(p5) -- line: 115
        -- upvalues: v12 (copy)
        return v12(function(p6) -- line: 116
            -- upvalues: p5 (copy)
            return if p6 ~= p5 then p6 else nil
        end)
    end

    local t2 = {
        ResetOnSpawn = false,
        ZIndexBehavior = "Sibling",
        Enabled = #v13 ~= 0
    }
    local t3 = {}
    local v33 = #t3
    local t4 = {
        BackgroundTransparency = 0.08,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0, 0),
        Position = UDim2.new(0.015, 0, 0.27, -36),
        Size = UDim2.new(0, v28, v26 * 0.05, 36),
        BackgroundColor3 = Theme.backgroundTertiaryCard
    }
    local t5 = {
        src.createElement("UISizeConstraint", {
            MaxSize = Vector2.new(v28, v26 * 24 + 36)
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 9)
        }),
        src.createElement("UIStroke", {
            Color = Theme.backgroundPrimary
        })
    }
    local v34 = #t5
    local v35 = v29 ~= nil and src.createFragment({
        StatTooltip = src.createElement("TextLabel", {
            AutomaticSize = "X",
            BorderSizePixel = 0,
            Font = "GothamBold",
            TextSize = 14,
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.fromOffset(0, -6),
            Size = UDim2.fromOffset(0, 28),
            BackgroundColor3 = Theme.interactionPrimary,
            Text = v29,
            TextColor3 = Color3.fromRGB(255, 255, 255)
        }, {
            src.createElement("UIPadding", {
                PaddingLeft = UDim.new(0, 10),
                PaddingRight = UDim.new(0, 10)
            }),
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 6)
            }),
            src.createElement("UIStroke", {
                ApplyStrokeMode = "Border",
                Color = Theme.backgroundPrimary
            })
        })
    })

    if v35 then
        t5[v34 + 1] = v35
    end

    local v36 = #t5
    local v37 = v26 > 0

    if v37 then
        local function v38(p7, p8) -- line: 179
            -- upvalues: v11 (copy), v12 (copy), v24 (copy), v26 (copy), v32 (copy), src (copy), UserInputService (copy), Theme (copy), anvilIcons (copy)
            local stat, value, unit = p7.stat, p7.value, p7.unit

            return src.createFragment({
                [stat] = src.createElement("Frame", {
                    BackgroundColor3 = Theme.backgroundPrimary,
                    BackgroundTransparency = v11 == stat and 0.4 or 1,
                    BorderSizePixel = 0,
                    [src.Event.MouseEnter] = function() -- line: 188
                        -- upvalues: stat (copy), v12 (copy), UserInputService (copy)
                        if UserInputService.PreferredInput == Enum.PreferredInput.KeyboardAndMouse then
                            v12(stat)
                        end
                    end,
                    [src.Event.MouseLeave] = function() -- line: 193
                        -- upvalues: stat (copy), v32 (copy)
                        return v32(stat)
                    end,
                    [src.Event.TouchLongPress] = function(_, _, p11) -- line: 196
                        -- upvalues: stat (copy), v12 (copy)
                        if p11 == Enum.UserInputState.Begin then
                            v12(stat)
                        elseif p11 == Enum.UserInputState.End or p11 == Enum.UserInputState.Cancel then
                            v12(function(p12) -- line: 116
                                -- upvalues: stat (copy)
                                return if p12 ~= stat then p12 else nil
                            end)
                        end
                    end,
                    Position = UDim2.fromScale(p8 % v24 / v24, math.floor(p8 / v24) / v26),
                    Size = UDim2.fromScale(1 / v24, 1 / v26)
                }, {
                    src.createElement("UICorner", {
                        CornerRadius = UDim.new(0, 6)
                    }),
                    src.createElement("ImageLabel", {
                        BackgroundTransparency = 1,
                        ScaleType = "Fit",
                        Image = anvilIcons[stat],
                        Position = UDim2.new(0, 4, 0.1, 0),
                        Size = UDim2.new(0, 18, 0.8, 0)
                    }),
                    src.createElement("TextLabel", {
                        BackgroundTransparency = 1,
                        Font = "GothamBold",
                        TextXAlignment = "Left",
                        TextScaled = true,
                        Position = UDim2.new(0, 24, 0.1, 0),
                        Size = UDim2.new(1, -26, 0.8, 0),
                        Text = "+" .. tostring(value) .. unit,
                        TextColor3 = Color3.fromRGB(255, 255, 255)
                    }, {
                        src.createElement("UITextSizeConstraint", {
                            MaxTextSize = 17
                        })
                    })
                })
            })
        end

        local v42 = table.create(#v13)

        for v43, v44 in v13 do
            v42[v43] = v38(v44, v43 - 1, v13)
        end

        local t8 = {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 1, -36),
            Position = UDim2.fromOffset(0, 36)
        }
        local t9 = {}
        local v45 = #t9

        for v46, v47 in v42 do
            t9[v45 + v46] = v47
        end

        v37 = src.createElement("Frame", t8, t9)
    end

    if v37 then
        t5[v36 + 1] = v37
    end

    t5[#t5 + 1] = src.createElement("TextButton", {
        Size = UDim2.new(1, 0, 0, 36),
        BackgroundColor3 = Theme.backgroundTertiary,
        BorderSizePixel = 0,
        Text = "BOOSTS",
        TextColor3 = Theme.textPrimary,
        TextSize = 13,
        Font = "GothamBold",
        [src.Event.Activated] = function() -- line: 263
            -- upvalues: v9 (copy), v10 (copy), v12 (copy)
            v12(nil)
            v10(not v9)
        end
    }, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 9)
        }),
        src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            Image = BedwarsImageId.TRIANGLE_ARROW_RIGHT,
            ImageColor3 = Theme.textPrimary,
            Rotation = v9 and 90 or -90,
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, -8, 0.5, 0),
            Size = UDim2.fromOffset(10, 10)
        })
    })
    t3[v33 + 1] = src.createElement("Frame", t4, t5)

    return src.createElement("ScreenGui", t2, t3)
end

return {
    PowerBoostHud = src2.new(src)(v8)
}
