-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, Empty = out.ColorUtil, out.DeviceUtil, out.Empty
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local Healthbar = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "hotbar", "ui", "healthbar", "healthbar").Healthbar
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local ShieldType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shield", "shield-type").ShieldType
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local v2 = TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)

local function v3(p1, p2) -- line: 21
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), Empty (copy), KnitClient (copy), v1 (copy), Maid (copy), src (copy), TweenService (copy), Healthbar (copy), EntityUtil (copy), getQueueMeta (copy), ShieldType (copy), Theme (copy), v2 (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v4, v5 = useState(1)
    local v6, v7 = useState(0)
    local v8, v9 = useState(nil)
    local v10, v11 = useState(0)
    local LocalPlayerTeam = p1.LocalPlayerTeam

    if LocalPlayerTeam ~= nil then
        LocalPlayerTeam = LocalPlayerTeam.id
    end

    local v12 = tonumber(LocalPlayerTeam)

    if v8 ~= nil then
        v8 = v8.id
    end

    local v13 = if v12 == tonumber(v8) then Theme.mcGreen else Theme.mcRed

    if p1.barColor then
        v13 = p1.barColor
    end

    local v14 = src.createRef()

    useEffect(function() -- line: 43
        -- upvalues: p1 (copy), v5 (copy), v7 (copy), v9 (copy), v11 (copy), v14 (copy), DeviceUtil (copy), KnitClient (copy), v1 (copy), Maid (copy), TweenService (copy), EntityUtil (copy), getQueueMeta (copy), ShieldType (copy), v2 (copy)
        local v15 = Maid.new()
        local v16 = v14:getValue()
        local v17 = EntityUtil:getEntity(p1.gameEntity)

        p1.serverInstance:SetAttribute("InvertHp", p1.invertHp)

        local Health = p1.serverInstance:GetAttribute("Health")
        local MaxHealth = p1.serverInstance:GetAttribute("MaxHealth")

        v5(if p1.invertHp then (MaxHealth - Health) / MaxHealth else Health / MaxHealth)

        local v19 = v1.values(ShieldType)
        local n1 = 0

        for i = 1, #v19 do
            local v21 = v19[i]
            local _ = i - 1
            local v22 = if v17 == nil then v17 else v17:getShield(v21)

            if v22 == nil then
                v22 = 0
            end

            n1 += v22
        end

        v7(n1)
        v15:GiveTask(p1.serverInstance:GetAttributeChangedSignal("Health"):Connect(function() -- line: 77
            -- upvalues: v16 (copy), p1 (copy), v5 (copy), TweenService (copy), v2 (copy)
            if not (p1.serverInstance and p1.serverInstance.Parent) then
                return nil
            end

            local Health = p1.serverInstance:GetAttribute("Health")
            local MaxHealth = p1.serverInstance:GetAttribute("MaxHealth")
            local v23 = if p1.serverInstance:GetAttribute("InvertHp") then (MaxHealth - Health) / MaxHealth else Health / MaxHealth

            v5(v23)

            if v16 then
                TweenService:Create(v16, v2, {
                    Size = UDim2.fromScale(v23, 1)
                }):Play()
            end
        end))
        v15:GiveTask(p1.serverInstance:GetAttributeChangedSignal("AdditionalHealthBarStatRatio"):Connect(function() -- line: 94
            -- upvalues: p1 (copy), v11 (copy)
            if not (p1.serverInstance and p1.serverInstance.Parent) then
                return nil
            end

            local AdditionalHealthBarStatRatio = p1.serverInstance:GetAttribute("AdditionalHealthBarStatRatio")

            if AdditionalHealthBarStatRatio == nil then
                AdditionalHealthBarStatRatio = 0
            end

            v11((math.min(1, AdditionalHealthBarStatRatio)))
        end))

        if not DeviceUtil.isHoarceKat() then
            local Team = p1.gameEntity:GetAttribute("Team")

            KnitClient.Controllers.MatchController:getQueueTypeAsync():andThen(function(p3) -- line: 109
                -- upvalues: Team (copy), v9 (copy), getQueueMeta (copy)
                local v24

                for v25, v26 in getQueueMeta(p3).teams do
                    local _ = v25 - 1

                    if tonumber(v26.id) == tonumber(Team) == true then
                        v24 = v26
                        break
                    end

                    v24 = nil
                end

                if v24 then
                    v9(v24)
                end
            end)
        end

        v15:GiveTask(p1.gameEntity:GetAttributeChangedSignal("Team"):Connect(function() -- line: 130
            -- upvalues: p1 (copy), v9 (copy), KnitClient (copy), getQueueMeta (copy)
            local Team = p1.gameEntity:GetAttribute("Team")

            KnitClient.Controllers.MatchController:getQueueTypeAsync():andThen(function(p4) -- line: 133
                -- upvalues: Team (copy), v9 (copy), getQueueMeta (copy)
                local v27

                for v28, v29 in getQueueMeta(p4).teams do
                    local _ = v28 - 1

                    if tonumber(v29.id) == tonumber(Team) == true then
                        v27 = v29
                        break
                    end

                    v27 = nil
                end

                if v27 then
                    v9(v27)
                end
            end)
        end))

        if v17 then
            for v30, v31 in (v1.values(ShieldType)) do
                local _ = v30 - 1

                v15:GiveTask(v17:onShieldChanged(v31):Connect(function() -- line: 158
                    -- upvalues: v17 (copy), v7 (copy), v1 (copy), ShieldType (copy)
                    local n2 = 0

                    for v33, v34 in (v1.values(ShieldType)) do
                        local _ = v33 - 1
                        local v35 = v17:getShield(v34)

                        if v35 == nil then
                            v35 = 0
                        end

                        n2 += v35
                    end

                    v7(n2)
                end))
            end
        end

        return function() -- line: 178
            -- upvalues: v15 (copy)
            v15:DoCleaning()
        end
    end, {})
    useEffect(function() -- line: 182
        -- upvalues: p1 (copy), v5 (copy)
        p1.serverInstance:SetAttribute("InvertHp", p1.invertHp)

        local Health = p1.serverInstance:GetAttribute("Health")
        local MaxHealth = p1.serverInstance:GetAttribute("MaxHealth")

        v5(if p1.invertHp then (MaxHealth - Health) / MaxHealth else Health / MaxHealth)
    end, { p1.invertHp })

    local v37 = p1.serverInstance:GetAttribute("Health") + v6
    local t1 = {}
    local v38 = EntityUtil:getEntity(p1.gameEntity)

    if v38 ~= nil then
        v38 = v38:getMaxHealth()
    end

    if v38 == nil then
        v38 = 0
    end

    local v39 = v38 - 1
    local v43 = math.min(math.floor(math.max(v39, v37 - 1) / 50), 30)
    local n3 = 1
    local v44 = false

    while true do
        if v44 then
            n3 += 1
        else
            v44 = true
        end

        if not (n3 <= v43) then
            break
        end

        table.insert(t1, (src.createFragment({
            Tick = src.createElement("Frame", {
                BorderSizePixel = 0,
                ZIndex = 10,
                Size = UDim2.new(0, 2, n3 % 4 == 0 and 0.7 or 0.5, 0),
                Position = UDim2.fromScale(n3 / (v43 + 1), 0),
                AnchorPoint = Vector2.new(0.5, 0),
                BackgroundColor3 = Color3.fromRGB(0, 0, 0)
            })
        })))
    end

    local t4 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        Size = p1.size or UDim2.fromScale(1, 0.8),
        Position = p1.position,
        AnchorPoint = p1.anchorPoint,
        LayoutOrder = p1.layoutOrder
    }
    local t5 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Center",
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0.03, 0)
        })
    }
    local v46 = #t5
    local t6 = {
        BackgroundTransparency = 0.5,
        BorderSizePixel = 1,
        ClipsDescendants = true,
        LayoutOrder = 0,
        Size = if v10 > 0 then UDim2.fromScale(1, 0.685) else UDim2.fromScale(1, 1),
        BorderColor3 = v13,
        BackgroundColor3 = Theme.Gray
    }
    local t7 = {
        ShieldBarContainer = src.createElement(Empty, {
            ZIndex = 2,
            Size = UDim2.fromScale(1, 1)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                VerticalAlignment = "Center",
                HorizontalAlignment = v37 < v39 and "Left" or "Right"
            }),
            src.createElement(Healthbar, {
                FillRatio = 1,
                BarTweenSpeed = 0.01,
                ZIndex = 2,
                Size = UDim2.fromScale(math.min(1, v6 / (v39 + v6)), 1),
                FillColor = ColorSequence.new(Color3.fromRGB(240, 240, 240), Color3.fromRGB(199, 199, 199)),
                BackgroundColor = ColorSequence.new(Color3.fromRGB(0, 0, 0))
            })
        })
    }
    local v49 = #t7

    for v50, v51 in t1 do
        t7[v49 + v50] = v51
    end

    local _ = #t7
    local t11 = {
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(v4, 1),
        BackgroundColor3 = v13
    }
    local t12 = {}
    local v52 = #t12
    local v53 = p1[src.Children]

    if v53 then
        for v54, v55 in v53 do
            if type(v54) == "number" then
                t12[v52 + v54] = v55
            else
                t12[v54] = v55
            end
        end
    end

    t7.HpBarOuter = src.createElement("Frame", t11, t12)
    t7.HpBarMiddle = src.createElement("Frame", {
        Size = UDim2.fromScale(0, 1),
        BackgroundTransparency = 0,
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BorderSizePixel = 0,
        [src.Ref] = v14
    })
    t5.HpBarInner = src.createElement("Frame", t6, t7)

    local v56 = v10 > 0 and src.createFragment({
        AdditionalStatBar = src.createElement("Frame", {
            BackgroundTransparency = 0.7,
            BorderSizePixel = 1,
            ClipsDescendants = true,
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0.285),
            BorderColor3 = v13,
            BackgroundColor3 = Theme.Gray
        }, {
            BarBackground = src.createElement("Frame", {
                BackgroundTransparency = 0.7,
                BorderSizePixel = 0,
                Size = UDim2.fromScale(1, 1),
                BackgroundColor3 = ColorUtil.WHITE
            }, {
                src.createElement("UIGradient", {
                    Color = ColorSequence.new(Color3.fromRGB(120, 120, 120))
                }),
                BarFill = src.createElement("Frame", {
                    BackgroundTransparency = 0,
                    BorderSizePixel = 0,
                    Size = UDim2.fromScale(v10, 1),
                    BackgroundColor3 = ColorUtil.WHITE
                }, {
                    src.createElement("UIGradient", {
                        Color = ColorSequence.new(Color3.fromRGB(140, 169, 200))
                    })
                })
            })
        })
    })

    if v56 then
        t5[v46 + 1] = v56
    end

    return src.createFragment({
        ContainerFrame = src.createElement("Frame", t4, t5)
    })
end

local v57 = src2.new(src)(v3)

return {
    StatefulEntityHpBar = src3.connect(function(p5, p6) -- line: 348
        local t18 = {}

        for v58, v59 in p6 do
            t18[v58] = v59
        end

        t18.LocalPlayerTeam = p5.Game.myTeam

        return t18
    end)(v57)
}
