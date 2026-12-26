-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, Empty = out.ColorUtil, out.DeviceUtil, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "sorcerer-balance")
local SorcererBalance, SorcererTier = v1.SorcererBalance, v1.SorcererTier
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local _ = images.ui.common.icons.crystal_base
local _ = images.ui.common.ability_tracker_panel
local _ = images.ui.common.backgrounds.glow_panel

local function v2(p1, p2) -- line: 19
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), Empty (copy), src (copy), Players (copy), SorcererBalance (copy), SorcererTier (copy), BedwarsImageId (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v3, v4 = useState(0)
    local v5, v6 = useState(0)
    local v7, v8 = useState(SorcererBalance.getSorcererTierData(SorcererTier.TIER_2).numTotalCrystalsReq)
    local v9, v10 = useState(SorcererBalance.getSorcererTier(Players.LocalPlayer))
    local v11 = SorcererBalance.getSorcererTierData(v9)
    local v12 = if v11.nextTier then SorcererBalance.getSorcererTierData(v11.nextTier) else nil

    useEffect(function() -- line: 30
        -- upvalues: v4 (copy), v6 (copy), v8 (copy), v10 (copy), DeviceUtil (copy), Players (copy), SorcererBalance (copy)
        local connection, connection2

        if not DeviceUtil.isHoarceKat() then
            local function v13() -- line: 35
                -- upvalues: v4 (copy), v8 (copy), v10 (copy), Players (copy), SorcererBalance (copy)
                local CrystalsCollected = Players.LocalPlayer:GetAttribute("CrystalsCollected")
                local v14, v15

                if CrystalsCollected == 0 then
                    v15 = false
                elseif CrystalsCollected == CrystalsCollected and CrystalsCollected then
                    v14 = CrystalsCollected
                    v15 = true
                else
                    v15 = false
                end

                if not v15 then
                    v14 = 0
                end

                local v16 = SorcererBalance.getSorcererTier(Players.LocalPlayer)
                local v17 = SorcererBalance.getSorcererTierData(v16)
                local nextTier = v17.nextTier

                if nextTier then
                    v8(SorcererBalance.getSorcererTierData(nextTier).numTotalCrystalsReq - v17.numTotalCrystalsReq)
                else
                    v8(0)
                end

                v10(v16)

                if not nextTier then
                    v4(1)

                    return
                end

                local v18 = SorcererBalance.getSorcererTierData(nextTier).numTotalCrystalsReq - v17.numTotalCrystalsReq

                v4((math.min((v14 - v17.numTotalCrystalsReq) / v18, 1)))
            end

            connection = Players.LocalPlayer:GetAttributeChangedSignal("CrystalsCollected"):Connect(v13)
            v13()
            connection2 = Players.LocalPlayer:GetAttributeChangedSignal("SpellCharges"):Connect(function() -- line: 60
                -- upvalues: v6 (copy), Players (copy)
                local SpellCharges = Players.LocalPlayer:GetAttribute("SpellCharges")
                local v20, v21

                if SpellCharges == 0 then
                    v21 = false
                elseif SpellCharges == SpellCharges and SpellCharges then
                    v20 = SpellCharges
                    v21 = true
                else
                    v21 = false
                end

                if not v21 then
                    v20 = 0
                end

                v6(v20)
            end)
        end

        return function() -- line: 70
            -- upvalues: connection (ref), connection2 (ref), DeviceUtil (copy)
            if DeviceUtil.isHoarceKat() then
                return
            end

            connection:Disconnect()
            connection2:Disconnect()
        end
    end, {})

    local t1 = {
        ResetOnSpawn = false
    }
    local t2 = {}
    local v22 = #t2
    local t3 = {
        Transparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(0.25, 0.4),
        Position = UDim2.fromScale(0.025, DeviceUtil.isMobileControls() and 0.25 or 0.3)
    }
    local t4 = {}
    local v23 = #t4
    local t5 = {
        BorderSizePixel = 0,
        ImageTransparency = 0.7,
        BackgroundTransparency = 0.7,
        BackgroundColor3 = Color3.fromRGB(222, 171, 38),
        Size = UDim2.fromScale(0.5, 1)
    }
    local t6 = {}
    local v24 = #t6

    v12 = v12 and src.createFragment({
        nextMagicCircleIcon = src.createFragment({
            nextMagicCircleIcon = src.createElement("ImageLabel", {
                BorderSizePixel = 0,
                BackgroundTransparency = 1,
                Image = v12.abilityIcon,
                Size = UDim2.fromScale(0.34, 0.11),
                Position = UDim2.fromScale(0.035, 0.05)
            })
        }),
        src.createElement("TextLabel", {
            TextScaled = true,
            BackgroundTransparency = 0,
            ZIndex = 2,
            Text = tostring(v11.nextTier),
            TextColor3 = ColorUtil.BLACK,
            TextXAlignment = Enum.TextXAlignment.Center,
            TextYAlignment = Enum.TextYAlignment.Center,
            Size = UDim2.fromScale(0.2, 0.06),
            Position = UDim2.fromScale(0.11, 0.075),
            FontFace = Font.new(Font.fromEnum(Enum.Font.Roboto).Family, Enum.FontWeight.Bold, Enum.FontStyle.Normal),
            BackgroundColor3 = Color3.fromRGB(250, 20, 255)
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(90, 90)
            })
        })
    })

    if v12 then
        t6[v24 + 1] = v12
    end

    local v26 = #t6
    local t8 = {
        Transparency = 0.2,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(0.175, 0.65),
        Position = UDim2.fromScale(0.2, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = Color3.fromRGB(33, 33, 33)
    }
    local t9 = {}
    local v27 = #t9
    local t10 = {
        Size = UDim2.fromScale(1, 1),
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.fromScale(0.5, 0)
    }
    local t11 = {}
    local v28 = #t11
    local t12 = {}
    local n1 = 0
    local v29 = false

    while true do
        if v29 then
            n1 += 1
        else
            v29 = true
        end

        if n1 < v7 - 1 then
            table.insert(t12, (src.createFragment({
                Divider = src.createElement("Frame", {
                    BackgroundTransparency = 0.2,
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    Size = UDim2.fromScale(1, 0.01),
                    AnchorPoint = Vector2.new(0.5, 0),
                    Position = UDim2.fromScale(0.5, (n1 + 1) / v7),
                    BackgroundColor3 = Color3.fromRGB(0, 0, 0)
                })
            })))
            continue
        end

        break
    end

    for v31, v32 in t12 do
        t11[v28 + v31] = v32
    end

    t9.PillDividersWrapper = src.createElement(Empty, t10, t11)

    local _UDim2 = UDim2
    local progress = p1.progress

    if progress == nil then
        progress = 1 * v3
    end

    local t13 = {
        Size = _UDim2.fromScale(1, progress),
        Position = UDim2.fromScale(0, 1),
        AnchorPoint = Vector2.new(0, 1),
        BackgroundColor3 = Color3.fromRGB(255, 0, 230),
        Transparency = 0.1,
        BorderSizePixel = 0
    }

    t9.InnerProgressBar = src.createElement("Frame", t13, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 4)
        })
    })
    t9[v27 + 1] = src.createElement("UICorner", {
        CornerRadius = UDim.new(0, 4)
    })
    t6.OuterProgressBar = src.createElement("Frame", t8, t9)
    t6.currentMagicCircleIcon = src.createElement("ImageLabel", {
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        Image = v11.abilityIcon,
        Size = UDim2.fromScale(0.34, 0.11),
        Position = UDim2.fromScale(0.035, 0.85)
    })
    t6[v26 + 1] = src.createElement("TextLabel", {
        TextScaled = true,
        BackgroundTransparency = 0,
        ZIndex = 2,
        Text = tostring(v9),
        TextColor3 = ColorUtil.BLACK,
        TextXAlignment = Enum.TextXAlignment.Center,
        TextYAlignment = Enum.TextYAlignment.Center,
        Size = UDim2.fromScale(0.2, 0.06),
        Position = UDim2.fromScale(0.11, 0.875),
        FontFace = Font.new(Font.fromEnum(Enum.Font.Roboto).Family, Enum.FontWeight.Bold, Enum.FontStyle.Normal),
        BackgroundColor3 = Color3.fromRGB(250, 20, 255)
    }, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(90, 90)
        })
    })

    local t14 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ClipsDescendants = true,
        Size = UDim2.fromScale(0.6, 0.86),
        Position = UDim2.fromScale(0.6, 0.5),
        AnchorPoint = Vector2.new(0.4, 0.5)
    }
    local t15 = {}
    local v33 = #t15
    local t16 = {}
    local HIGHEST_TIER = SorcererBalance.HIGHEST_TIER
    local v34 = SorcererBalance.getSorcererTierData(HIGHEST_TIER)
    local v35 = false
    local n2 = 1

    while true do
        if v35 then
            n2 += 1
        else
            v35 = true
        end

        if not (n2 <= v34.maxSpellCharges) then
            break
        end

        local t17 = {
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 0.17),
            BackgroundColor3 = Color3.fromRGB(33, 33, 33),
            Visible = n2 <= v11.maxSpellCharges,
            LayoutOrder = v34.maxSpellCharges - n2
        }
        local t18 = {}
        local _ = #t18
        local t19 = {
            BorderSizePixel = 100,
            BackgroundTransparency = 1,
            Image = BedwarsImageId.ALCHEMY_CRYSTAL_EMPTY_SLOT,
            ScaleType = Enum.ScaleType.Fit,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(1, 1),
            Visible = n2 <= v11.maxSpellCharges,
            BorderColor3 = Color3.fromRGB(33, 33, 33)
        }
        local t20 = {}
        local _ = #t20
        local t21 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.49, 0.52),
            Size = UDim2.fromScale(0.98, 0.96)
        }
        local t22 = {}
        local _ = #t22
        local t23 = {
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            Image = BedwarsImageId.ALCHEMY_CRYSTAL,
            ScaleType = Enum.ScaleType.Fit,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(1, 1)
        }
        local spellCharges = p1.spellCharges

        if spellCharges == nil then
            spellCharges = v5
        end

        t23.Visible = n2 <= spellCharges
        t22.CrystalBackground = src.createElement("ImageLabel", t23)
        t20["ActiveCrystalSlot" .. tostring(v11.maxSpellCharges - n2)] = src.createElement("Frame", t21, t22)
        t18.CrystalBackground = src.createElement("ImageLabel", t19, t20)
        table.insert(t16, (src.createFragment({
            ["InactiveCrystalSlot" .. tostring(v34.maxSpellCharges - n2)] = src.createElement("Frame", t17, t18)
        })))
    end

    for v39, v40 in t16 do
        t15[v33 + v39] = v40
    end

    local v41 = #t15

    t15[v41 + 1] = src.createElement("TextLabel", {
        Text = "Charges",
        TextScaled = true,
        BackgroundTransparency = 1,
        TextColor3 = ColorUtil.BLACK,
        AutomaticSize = Enum.AutomaticSize.XY,
        TextXAlignment = Enum.TextXAlignment.Center,
        TextYAlignment = Enum.TextYAlignment.Bottom,
        FontFace = Font.new(Font.fromEnum(Enum.Font.Roboto).Family, Enum.FontWeight.Bold, Enum.FontStyle.Normal),
        Size = UDim2.fromScale(0.8, 0.05),
        LayoutOrder = SorcererBalance.getSorcererTierData(SorcererBalance.HIGHEST_TIER).maxSpellCharges + 1
    })
    t15[v41 + 2] = src.createElement("UIListLayout", {
        FillDirection = Enum.FillDirection.Vertical,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        Padding = UDim.new(0.01),
        VerticalAlignment = Enum.VerticalAlignment.Bottom,
        SortOrder = Enum.SortOrder.LayoutOrder
    })
    t6.CrystalContainer = src.createElement("Frame", t14, t15)
    t6[v26 + 2] = src.createElement("UIAspectRatioConstraint", {
        AspectRatio = 0.3333333333333333
    })
    t6[v26 + 3] = src.createElement("UIStroke", {
        Thickness = 1,
        Transparency = 0.5,
        Color = Color3.fromRGB(255, 255, 0)
    })
    t6[v26 + 4] = src.createElement("UICorner", {
        CornerRadius = UDim.new(0, 4)
    })
    t4.OuterContainer = src.createElement("ImageLabel", t5, t6)
    t4[v23 + 1] = src.createElement("UIAspectRatioConstraint", {
        AspectRatio = 0.75
    })
    t2[v22 + 1] = src.createElement("Frame", t3, t4)

    return src.createFragment({
        SpellScreenGUI = src.createElement("ScreenGui", t1, t2)
    })
end

return {
    SorcererKit = src2.new(src)(v2)
}
