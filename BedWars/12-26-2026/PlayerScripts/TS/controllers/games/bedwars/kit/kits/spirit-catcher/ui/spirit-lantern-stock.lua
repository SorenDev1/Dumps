-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, DeviceUtil, TooltipContainer = out.AutoSizedText, out.DeviceUtil, out.TooltipContainer
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService, Workspace = services.Players, services.RunService, services.Workspace
local useAbilityStockScale = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "use-ability-stock-scale").useAbilityStockScale
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "spirit-catcher", "spirit-catcher-balance")
local SpiritCatcherAttributes, SpiritCatcherBalance = v1.SpiritCatcherAttributes, v1.SpiritCatcherBalance
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local SLICE_META = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "radial-wheel", "radial-wheel-type").SLICE_META
local v2 = Color3.fromRGB(165, 230, 255)
local v3 = Color3.fromRGB(28, 32, 39)
local v4 = Color3.fromRGB(74, 83, 96)
local v5 = SLICE_META[SpiritCatcherBalance.MaxCharges]
local v6 = UDim2.fromScale(v5.imageSize.X / 500, v5.imageSize.Y / 500)
local v7 = (250 - v5.imageSize.X / 2) / 500
local v8 = 360 / SpiritCatcherBalance.MaxCharges
local t1 = {}
local n1 = 0
local v9 = false

while true do
    if v9 then
        n1 += 1
    else
        v9 = true
    end

    if n1 < SpiritCatcherBalance.MaxCharges then
        table.insert(t1, n1)
        continue
    end

    break
end

local function getNumberAttribute(p1) -- line: 47
    -- upvalues: Players (copy)
    local Attribute = Players.LocalPlayer:GetAttribute(p1)

    if type(Attribute) == "number" then
        return Attribute
    end

    return 0
end

local function equipLanternFromHotbar() -- line: 51
    -- upvalues: Players (copy), ClientStore (copy), ItemType (copy)
    local Inventory = ClientStore:getState().Inventory

    if Inventory.observedPlayer ~= Players.LocalPlayer then
        return nil
    end

    local hotbar = Inventory.observedInventory.hotbar

    local function v10(p2) -- line: 57
        -- upvalues: ItemType (copy)
        local item = p2.item

        if item ~= nil then
            item = item.itemType
        end

        return item == ItemType.SPIRIT_LANTERN
    end

    local n2 = -1

    for v11, v12 in hotbar do
        local _ = v11 - 1
        local item = v12.item

        if item ~= nil then
            item = item.itemType
        end

        if item == ItemType.SPIRIT_LANTERN == true then
            n2 = v11 - 1
            break
        end
    end

    if n2 >= 0 then
        ClientStore:dispatch({
            type = "InventorySelectHotbarSlot",
            slot = n2
        })
    end
end

local function v13(p3, p4) -- line: 81
    -- upvalues: AutoSizedText (copy), DeviceUtil (copy), TooltipContainer (copy), Maid (copy), src (copy), Players (copy), RunService (copy), Workspace (copy), useAbilityStockScale (copy), images (copy), SpiritCatcherAttributes (copy), SpiritCatcherBalance (copy), v2 (copy), v3 (copy), v4 (copy), v5 (copy), v6 (copy), v7 (copy), v8 (copy), t1 (copy), equipLanternFromHotbar (copy)
    local useState, useEffect, useBinding = p4.useState, p4.useEffect, p4.useBinding
    local v14 = p4.useMemo(function() -- line: 87
        -- upvalues: src (copy)
        return src.createRef()
    end, {})
    local v15 = useAbilityStockScale(p4, v14, p3.InAbilityBar)
    local Charges = SpiritCatcherAttributes.Charges
    local Attribute = Players.LocalPlayer:GetAttribute(Charges)

    if type(Attribute) ~= "number" then
        Attribute = 0
    end

    local v16, v17 = useState(Attribute)
    local ActiveSpirits = SpiritCatcherAttributes.ActiveSpirits
    local Attribute2 = Players.LocalPlayer:GetAttribute(ActiveSpirits)

    if type(Attribute2) ~= "number" then
        Attribute2 = 0
    end

    local v18, v19 = useState(Attribute2)
    local v20, v21 = useBinding("")
    local v22, v23 = useBinding(0)
    local v24, v25 = useBinding(false)
    local v26 = if v16 >= 2 then 1 else 0
    local v27 = if v16 == 0 or v16 == 3 then 1 else 0

    useEffect(function() -- line: 98
        -- upvalues: v17 (copy), v19 (copy), v21 (copy), v23 (copy), v25 (copy), Maid (copy), Players (copy), RunService (copy), Workspace (copy), SpiritCatcherAttributes (copy), SpiritCatcherBalance (copy)
        local v28 = Maid.new()
        local n3 = 0

        local function v29() -- line: 101
            -- upvalues: v21 (copy), v23 (copy), v25 (copy), Players (copy), Workspace (copy), SpiritCatcherAttributes (copy), SpiritCatcherBalance (copy)
            local Charges = SpiritCatcherAttributes.Charges
            local Attribute = Players.LocalPlayer:GetAttribute(Charges)

            if type(Attribute) ~= "number" then
                Attribute = 0
            end

            local NextChargeAt = SpiritCatcherAttributes.NextChargeAt
            local Attribute2 = Players.LocalPlayer:GetAttribute(NextChargeAt)

            if type(Attribute2) ~= "number" then
                Attribute2 = 0
            end

            local v31 = math.max(0, Attribute2 - Workspace:GetServerTimeNow())
            local v32 = SpiritCatcherBalance.MaxCharges <= Attribute

            v25(not v32 and Attribute2 > 0)
            v21(if v32 or not (Attribute2 > 0) then "" else tostring((math.ceil(v31))) .. "s")
            v23(if v32 or Attribute2 <= 0 then 0 else math.clamp(1 - v31 / SpiritCatcherBalance.RechargeSeconds, 0, 1))
        end

        local function v37() -- line: 110
            -- upvalues: v29 (copy), v17 (copy), v19 (copy), Players (copy), SpiritCatcherAttributes (copy)
            local Charges = SpiritCatcherAttributes.Charges
            local Attribute = Players.LocalPlayer:GetAttribute(Charges)

            if type(Attribute) ~= "number" then
                Attribute = 0
            end

            v17(Attribute)

            local ActiveSpirits = SpiritCatcherAttributes.ActiveSpirits
            local Attribute2 = Players.LocalPlayer:GetAttribute(ActiveSpirits)

            if type(Attribute2) ~= "number" then
                Attribute2 = 0
            end

            v19(Attribute2)
            v29()
        end

        for _, v38 in {
                SpiritCatcherAttributes.Charges,
                SpiritCatcherAttributes.NextChargeAt,
                SpiritCatcherAttributes.ActiveSpirits
            } do
            v28:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal(v38):Connect(v37))
        end

        v28:GiveTask(RunService.Heartbeat:Connect(function(p5) -- line: 118
            -- upvalues: n3 (ref), v29 (copy)
            n3 += p5

            if n3 < 0.1 then
                return nil
            end

            n3 = 0
            v29()
        end))

        local Charges = SpiritCatcherAttributes.Charges
        local Attribute = Players.LocalPlayer:GetAttribute(Charges)

        if type(Attribute) ~= "number" then
            Attribute = 0
        end

        v17(Attribute)

        local ActiveSpirits = SpiritCatcherAttributes.ActiveSpirits
        local Attribute2 = Players.LocalPlayer:GetAttribute(ActiveSpirits)

        if type(Attribute2) ~= "number" then
            Attribute2 = 0
        end

        v19(Attribute2)
        v29()

        return function() -- line: 127
            -- upvalues: v28 (copy)
            return v28:DoCleaning()
        end
    end, {})

    local t2 = {
        [src.Ref] = v14,
        Size = v15:map(function(p6) -- line: 133
            -- upvalues: p3 (copy)
            if p3.InAbilityBar then
                return (UDim2.fromOffset(52 * p6, 52 * p6))
            end

            return (UDim2.new(0, 52 * p6, 1, 0))
        end),
        LayoutOrder = if p3.InAbilityBar then 1000 else nil,
        BackgroundTransparency = 1
    }
    local t3 = {}
    local _ = #t3
    local t4 = {
        AnchorPoint = Vector2.new(0, p3.InAbilityBar and 0 or 1),
        Position = v15:map(function(p7) -- line: 143
            -- upvalues: p3 (copy), DeviceUtil (copy)
            if p3.InAbilityBar then
                return (UDim2.fromOffset(0, 2 * p7))
            end

            if DeviceUtil.isMobileControls() then
                return (UDim2.new(-0.15, 0, 1, -12 * p7))
            end

            return (UDim2.new(0, 0, 0, -8 * p7))
        end),
        Size = UDim2.fromOffset(52, 74),
        Image = "",
        AutoButtonColor = false,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        [src.Event.Activated] = equipLanternFromHotbar
    }
    local t5 = {
        src.createElement("UIScale", {
            Scale = v15
        }),
        RingBackdrop = src.createElement("Frame", {
            BackgroundTransparency = 0.12,
            BorderSizePixel = 0,
            ZIndex = 1,
            Position = UDim2.fromOffset(0, -2),
            Size = UDim2.fromOffset(52, 52),
            BackgroundColor3 = Color3.fromRGB(18, 23, 29)
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(1, 0)
            }),
            src.createElement("UIStroke", {
                Thickness = 1,
                Transparency = 0.55,
                Color = Color3.fromRGB(133, 148, 163)
            })
        })
    }
    local v39 = #t5

    local function v40(p8) -- line: 176
        -- upvalues: v16 (copy), src (copy), v2 (copy), v4 (copy), v5 (copy), v6 (copy), v7 (copy), v8 (copy)
        local v41 = 135 + p8 * v8
        local v42 = math.rad(v41)
        local v43 = p8 < v16

        return src.createFragment({
            [tostring(p8)] = src.createElement("ImageLabel", {
                ScaleType = "Fit",
                BackgroundTransparency = 1,
                ZIndex = 2,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5 + math.cos(v42) * v7, 0.5 + math.sin(v42) * v7),
                Size = v6,
                Rotation = v41,
                Image = v5.image,
                ImageColor3 = if v43 then v2 else v4,
                ImageTransparency = v43 and 0 or 0.35
            })
        })
    end

    local v46 = table.create(#t1)

    for v47, v48 in t1 do
        v46[v47] = v40(v48, v47 - 1, t1)
    end

    local t8 = {
        BackgroundTransparency = 1,
        ZIndex = 2,
        Position = UDim2.fromOffset(2, 0),
        Size = UDim2.fromOffset(48, 48)
    }
    local t9 = {}
    local v49 = #t9

    for v50, v51 in v46 do
        t9[v49 + v50] = v51
    end

    local v52 = #t9
    local v53 = v16 < SpiritCatcherBalance.MaxCharges and src.createFragment({
        RechargeClip = src.createElement("Frame", {
            ClipsDescendants = true,
            BackgroundTransparency = 1,
            ZIndex = 3,
            Position = UDim2.fromScale(v26 / 2, v27 / 2),
            Size = UDim2.fromScale(0.5, 0.5),
            Visible = v24
        }, {
            RechargeFill = src.createElement("Frame", {
                BackgroundTransparency = 0.35,
                BorderSizePixel = 0,
                ZIndex = 3,
                Position = UDim2.fromScale(-v26, -v27),
                Size = UDim2.fromScale(2, 2),
                BackgroundColor3 = v2
            }, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(1, 0)
                }),
                Sweep = src.createElement("UIGradient", {
                    Rotation = v22:map(function(p9) -- line: 234
                        -- upvalues: v16 (copy)
                        return 180 + v16 * 90 + p9 * 90
                    end),
                    Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 0),
                        NumberSequenceKeypoint.new(0.499, 0),
                        NumberSequenceKeypoint.new(0.501, 1),
                        NumberSequenceKeypoint.new(1, 1)
                    })
                })
            })
        })
    })

    if v53 then
        t9[v52 + 1] = v53
    end

    local v54 = #t9

    local function v55(p10) -- line: 246
        -- upvalues: src (copy), v8 (copy)
        local v56 = 135 + (p10 - 0.5) * v8
        local v57 = math.rad(v56)

        return src.createFragment({
            ["Gap" .. tostring(p10)] = src.createElement("Frame", {
                BorderSizePixel = 0,
                ZIndex = 3,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromOffset(math.cos(v57) * 22 + 24, math.sin(v57) * 22 + 24),
                Size = UDim2.fromOffset(7, 3),
                Rotation = v56,
                BackgroundColor3 = Color3.fromRGB(18, 23, 29)
            })
        })
    end

    local v59 = table.create(#t1)

    for v60, v61 in t1 do
        v59[v60] = v55(v61, v60 - 1, t1)
    end

    for v62, v63 in v59 do
        t9[v54 + v62] = v63
    end

    t5.ChargeRing = src.createElement("Frame", t8, t9)
    t5.Disc = src.createElement("Frame", {
        BorderSizePixel = 0,
        ZIndex = 4,
        Position = UDim2.fromOffset(7, 5),
        Size = UDim2.fromOffset(38, 38),
        BackgroundColor3 = v3
    }, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(1, 0)
        }),
        Icon = src.createElement("ImageLabel", {
            ScaleType = "Fit",
            BackgroundTransparency = 1,
            ZIndex = 5,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = v24:map(function(p11) -- line: 283
                return UDim2.new(0.5, 0, 0.5, if p11 then -5 else 0)
            end),
            Size = UDim2.fromOffset(28, 28),
            Image = images.kits.spirit_catcher.spirit_image,
            ImageTransparency = v16 > 0 and 0 or 0.4
        }),
        Recharge = src.createElement("TextLabel", {
            TextSize = 10,
            BackgroundTransparency = 1,
            ZIndex = 5,
            Position = UDim2.fromOffset(0, 27),
            Size = UDim2.fromOffset(38, 11),
            Text = v20,
            Visible = v24,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextColor3 = v2
        })
    })
    t5.StockBadge = src.createElement("Frame", {
        BorderSizePixel = 0,
        ZIndex = 3,
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(0.5, 0, 0, 54),
        Size = UDim2.fromOffset(44, 18),
        BackgroundColor3 = v3
    }, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(1, 0)
        }),
        src.createElement("UIStroke", {
            Thickness = 1,
            Transparency = 0.5,
            Color = v4
        }),
        Count = src.createElement("TextLabel", {
            TextScaled = true,
            BackgroundTransparency = 1,
            ZIndex = 4,
            Position = UDim2.fromOffset(3, 0),
            Size = UDim2.new(1, -6, 1, 0),
            Text = tostring(v16) .. "/" .. tostring(SpiritCatcherBalance.MaxCharges),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextColor3 = Color3.fromRGB(255, 255, 255)
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 16
            })
        })
    })
    t5[v39 + 1] = src.createElement(TooltipContainer, {}, {
        src.createElement(AutoSizedText, {
            Text = "Spirit Jar",
            TextSize = 16,
            LayoutOrder = 1,
            Font = Enum.Font.Roboto,
            TextColor3 = v2
        }),
        src.createElement(AutoSizedText, {
            TextSize = 14,
            LayoutOrder = 2,
            Text = tostring(v16) .. " available · " .. tostring(v18) .. " deployed",
            Font = Enum.Font.Roboto
        }),
        src.createElement(AutoSizedText, {
            Text = "Four spirit slots. Catch wisps to recharge; recall unused spirits. Fusions haunt for 6s. Your hits spend ghosts for guaranteed crits: larger fusions give stronger bonuses, direct arrows give half. Unused ghosts refund 13s recharge each on expiry or target death.",
            TextSize = 14,
            LayoutOrder = 3,
            Font = Enum.Font.Roboto,
            Limits = Vector2.new(260, 100)
        }),
        src.createElement(AutoSizedText, {
            Text = "Select to equip the jar from your hotbar.",
            TextSize = 14,
            LayoutOrder = 4,
            Font = Enum.Font.Roboto,
            Limits = Vector2.new(260, 40)
        })
    })
    t3.StockIcon = src.createElement("ImageButton", t4, t5)

    return src.createFragment({
        SpiritLanternStock = src.createElement("Frame", t2, t3)
    })
end

return {
    SpiritLanternStock = src2.new(src)(v13)
}
