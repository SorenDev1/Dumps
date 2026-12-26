-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ColorUtil, DeviceUtil, TooltipContainer = out.AutoSizedText, out.ColorUtil, out.DeviceUtil, out.TooltipContainer
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "slime-tamer", "slime-util")
local SlimeMeta, SlimeType = v1.SlimeMeta, v1.SlimeType
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local slime_tamer_background = images.kits.slime_tamer.slime_tamer_background
local v2 = Color3.fromRGB(122, 207, 69)
local heart_outline, heart_2 = images.kits.slime_tamer.heart_outline, images.kits.slime_tamer.heart_2

local function v3(p1, p2) -- line: 19
    -- upvalues: AutoSizedText (copy), ColorUtil (copy), DeviceUtil (copy), TooltipContainer (copy), Maid (copy), src (copy), SlimeMeta (copy), SlimeType (copy), slime_tamer_background (copy), v2 (copy), heart_outline (copy), heart_2 (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v4 = src.createRef()
    local v5, v6 = useState(0)
    local v7, v8 = useState(0)
    local v9, v10 = useState(0)
    local v11, v12 = useState(0)
    local v13, v14 = useState(0)
    local v15, v16 = useState(0)
    local v17, v18 = useState(0)
    local v19, v20 = useState(0)

    useEffect(function() -- line: 31
        -- upvalues: p1 (copy), v4 (copy), v6 (copy), v8 (copy), v10 (copy), v12 (copy), v14 (copy), v16 (copy), v18 (copy), v20 (copy), DeviceUtil (copy), Maid (copy), SlimeType (copy)
        if not v4:getValue() then
            return nil
        end

        local v21 = Maid.new()

        if not DeviceUtil.isHoarceKat() then
            for _, v22 in p1.tamedSlimeData do
                local SlimeType2 = v22:GetAttribute("SlimeType")
                local Friendship = v22:GetAttribute("Friendship")

                if SlimeType2 == SlimeType.VOID then
                    v8(Friendship)
                elseif SlimeType2 == SlimeType.HEALING then
                    v6(Friendship)
                elseif SlimeType2 == SlimeType.STICKY then
                    v10(Friendship)
                elseif SlimeType2 == SlimeType.FROSTY then
                    v12(Friendship)
                end

                v21:GiveTask(v22:GetAttributeChangedSignal("Friendship"):Connect(function() -- line: 62
                    -- upvalues: v22 (copy), SlimeType2 (copy), v6 (copy), v8 (copy), v10 (copy), v12 (copy), SlimeType (copy)
                    local Friendship = v22:GetAttribute("Friendship")

                    if SlimeType2 == SlimeType.VOID then
                        v8(Friendship)
                    elseif SlimeType2 == SlimeType.HEALING then
                        v6(Friendship)
                    elseif SlimeType2 == SlimeType.STICKY then
                        v10(Friendship)
                    elseif SlimeType2 == SlimeType.FROSTY then
                        v12(Friendship)
                    end
                end))

                local Buff = v22:GetAttribute("Buff")

                if SlimeType2 == SlimeType.VOID then
                    v16(Buff)
                elseif SlimeType2 == SlimeType.HEALING then
                    v14(Buff)
                elseif SlimeType2 == SlimeType.STICKY then
                    v18(Buff)
                elseif SlimeType2 == SlimeType.FROSTY then
                    v20(Buff)
                end

                v21:GiveTask(v22:GetAttributeChangedSignal("Buff"):Connect(function() -- line: 104
                    -- upvalues: v22 (copy), SlimeType2 (copy), v14 (copy), v16 (copy), v18 (copy), v20 (copy), SlimeType (copy)
                    local Buff = v22:GetAttribute("Buff")

                    if SlimeType2 == SlimeType.VOID then
                        v16(Buff)
                    elseif SlimeType2 == SlimeType.HEALING then
                        v14(Buff)
                    elseif SlimeType2 == SlimeType.STICKY then
                        v18(Buff)
                    elseif SlimeType2 == SlimeType.FROSTY then
                        v20(Buff)
                    end
                end))
            end
        end

        return function() -- line: 128
            -- upvalues: v21 (copy), DeviceUtil (copy)
            if not DeviceUtil.isHoarceKat() then
                v21:DoCleaning()
            end
        end
    end, {})

    local t1 = {
        ResetOnSpawn = false
    }
    local t2 = {}
    local v23 = #t2
    local t3 = {
        Transparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(0.2, 0.34),
        Position = UDim2.fromScale(0.025, DeviceUtil.isMobileControls() and 0.25 or 0.3)
    }
    local t4 = {}
    local v24 = #t4
    local t5 = {
        ImageTransparency = 0.3,
        BorderSizePixel = 3,
        BackgroundTransparency = 1,
        ScaleType = "Crop",
        Image = slime_tamer_background,
        ImageColor3 = Color3.fromRGB(63, 128, 59),
        Size = UDim2.fromScale(0.5, 1)
    }
    local t6 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 8)
        }),
        src.createElement("UIStroke", {
            Thickness = 2,
            Transparency = 0.1,
            Color = Color3.fromRGB(50, 104, 49)
        })
    }
    local _ = #t6
    local t7 = {
        [src.Ref] = v4,
        Size = UDim2.fromScale(1, 0.95),
        Position = UDim2.fromScale(0.5, 0.495),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ClipsDescendants = false
    }
    local t8 = {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 0.3333333333333333
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 8)
        }),
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            Padding = UDim.new(0.02)
        })
    }
    local v25 = #t8

    local function v26() -- line: 190
        -- upvalues: p1 (copy), v5 (copy), v7 (copy), v9 (copy), v11 (copy), v13 (copy), v15 (copy), v17 (copy), v19 (copy), AutoSizedText (copy), ColorUtil (copy), TooltipContainer (copy), src (copy), SlimeMeta (copy), v2 (copy), heart_outline (copy), heart_2 (copy)
        local t9 = {}
        local t10 = {
            v5,
            v7,
            v9,
            v11
        }
        local t11 = {
            v13,
            v15,
            v17,
            v19
        }
        local n1 = 0
        local v27 = false

        while true do
            if v27 then
                n1 += 1
            else
                v27 = true
            end

            if not (n1 < 4) then
                break
            end

            local v28 = t10[n1 + 1]
            local v29 = t11[n1 + 1]
            local v30 = SlimeMeta[n1]
            local tamedSlimes = p1.tamedSlimes
            local v31 = table.find(tamedSlimes, n1) ~= nil

            v31 = v31 and src.createFragment({
                ["SlotDetails_" .. tostring(n1)] = src.createElement("Frame", {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    AnchorPoint = Vector2.new(0, 0),
                    Position = UDim2.fromScale(1.05, 0),
                    Size = UDim2.fromScale(0.4, 1)
                }, {
                    ["Outline_" .. tostring(n1)] = src.createElement("ImageLabel", {
                        ImageTransparency = 0.1,
                        BorderSizePixel = 0,
                        BackgroundTransparency = 1,
                        ZIndex = 12,
                        Image = heart_outline,
                        ImageColor3 = if v28 == 100 then Color3.fromRGB(171, 41, 28) else Color3.fromRGB(50, 104, 49),
                        ScaleType = Enum.ScaleType.Fit,
                        AnchorPoint = Vector2.new(0.5, 0),
                        Position = UDim2.fromScale(0.5, 0.5),
                        Size = UDim2.fromScale(1, 0.5)
                    }),
                    ["SlimeFriendship_" .. tostring(n1)] = src.createElement("ImageLabel", {
                        ImageTransparency = 0.15,
                        BorderSizePixel = 0,
                        BackgroundTransparency = 1,
                        ZIndex = 11,
                        Image = heart_2,
                        ImageColor3 = ColorUtil.WHITE,
                        ScaleType = Enum.ScaleType.Fit,
                        AnchorPoint = Vector2.new(0.5, 0),
                        Position = UDim2.fromScale(0.5, 0.5),
                        Size = UDim2.fromScale(1, 0.5)
                    }, {
                        src.createElement("UIGradient", {
                            Rotation = -90,
                            Color = if v28 == 100 then ColorSequence.new(Color3.fromRGB(194, 52, 39)) else ColorSequence.new({
                                ColorSequenceKeypoint.new(0, ColorUtil.WHITE),
                                ColorSequenceKeypoint.new(0.5, ColorUtil.WHITE),
                                ColorSequenceKeypoint.new(0.5001, Color3.fromRGB(20, 20, 20)),
                                ColorSequenceKeypoint.new(1, Color3.fromRGB(20, 20, 20))
                            }),
                            Offset = Vector2.new(0, 0.5 - v28 / 100)
                        })
                    })
                })
            })

            local t18 = {
                BackgroundTransparency = 0.3,
                BorderSizePixel = 0,
                Size = UDim2.fromScale(0.75, 0.24),
                BackgroundColor3 = Color3.fromRGB(20, 20, 20)
            }
            local t20 = {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0, 8)
                }),
                src.createElement("UIStroke", {
                    Transparency = 0.1,
                    Thickness = p1.selectedSlimeType == n1 and 2 or 1,
                    Color = if p1.selectedSlimeType == n1 then v2 else Color3.fromRGB(50, 104, 49)
                })
            }
            local v36 = #t20

            if v31 then
                t20[v36 + 1] = v31
            end

            local _ = #t20
            local v37 = v30 ~= nil

            if v37 then
                local image = v30.image

                if image == nil then
                    image = ""
                end

                local t21 = {}

                t21.Image = image

                local tamedSlimes = p1.tamedSlimes

                t21.ImageColor3 = if table.find(tamedSlimes, n1) == nil then ColorUtil.BLACK else nil

                local tamedSlimes2 = p1.tamedSlimes

                t21.ImageTransparency = table.find(tamedSlimes2, n1) == nil and 0.6 or 0
                t21.ScaleType = Enum.ScaleType.Fit
                t21.AnchorPoint = Vector2.new(0.5, 0.5)
                t21.Position = UDim2.fromScale(0.5, 0.5)
                t21.Size = UDim2.fromScale(0.9, 0.9)
                t21.BorderSizePixel = 0
                t21.BackgroundTransparency = 1
                t21.ZIndex = 11
                v37 = src.createFragment({
                    SlimeImage = src.createElement("ImageLabel", t21, {
                        src.createElement(TooltipContainer, {}, {
                            src.createElement(AutoSizedText, {
                                TextSize = 16,
                                Text = v30.name,
                                Font = Enum.Font.SourceSansBold,
                                TextColor3 = v30.color,
                                TextXAlignment = Enum.TextXAlignment.Left,
                                Limits = Vector2.new(300, 60)
                            }),
                            src.createElement(AutoSizedText, {
                                TextSize = 14,
                                Text = v30.description,
                                Font = Enum.Font.SourceSansSemibold,
                                TextXAlignment = Enum.TextXAlignment.Left,
                                Limits = Vector2.new(300, 60)
                            }),
                            src.createElement(AutoSizedText, {
                                TextSize = 14,
                                Text = v30.buffDescription .. ": " .. tostring((math.round(v29 * 100))) .. "% (Max: " .. tostring((math.round(v30.maxBuffPercent * 100))) .. "%)",
                                Font = Enum.Font.SourceSansSemibold,
                                TextXAlignment = Enum.TextXAlignment.Left,
                                Limits = Vector2.new(300, 60)
                            })
                        })
                    })
                })
            end

            local t25 = {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromScale(1, 1)
            }
            local t26 = {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0, 4)
                })
            }
            local v45 = #t26

            if v37 then
                t26[v45 + 1] = v37
            end

            t20["SlotContent_" .. tostring(n1)] = src.createElement("Frame", t25, t26)
            table.insert(t9, (src.createFragment({
                ["Slot_" .. tostring(n1)] = src.createElement("Frame", t18, t20)
            })))
        end

        return t9
    end

    for v47, v48 in v26() do
        t8[v25 + v47] = v48
    end

    t6.SlimeContainer = src.createElement("Frame", t7, t8)
    t4.OuterContainer = src.createElement("ImageLabel", t5, t6)
    t4[v24 + 1] = src.createElement("UIAspectRatioConstraint", {
        AspectRatio = 0.75
    })
    t2[v23 + 1] = src.createElement("Frame", t3, t4)

    return src.createFragment({
        SlimeTamerGUI = src.createElement("ScreenGui", t1, t2)
    })
end

return {
    SlimeTamerSidebar = src2.new(src)(v3)
}
