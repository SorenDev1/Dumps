-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Empty, ProgressBar, StringUtil = out.Empty, out.ProgressBar, out.StringUtil
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local TweenService, Workspace = services.TweenService, services.Workspace
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedPlatingUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "bed-plating", "bed-plating-util").BedPlatingUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 21
    -- upvalues: BlockEngine (copy), Empty (copy), ProgressBar (copy), StringUtil (copy), Maid (copy), src (copy), TweenService (copy), Workspace (copy), ClientStore (copy), BedPlatingUtil (copy), BedwarsImageId (copy), getItemMeta (copy), ItemType (copy), Theme (copy)
    local useState, useEffect = p2.useState, p2.useEffect

    local function v2(p3) -- line: 24
        -- upvalues: StringUtil (copy), Workspace (copy)
        local v4 = math.max(0, p3 - Workspace:GetServerTimeNow())

        return if v4 ~= 0 then StringUtil.formatCountdownTime(v4, {
            hours = false,
            days = false,
            seperator = ":"
        }) else nil
    end

    local TeamId = p1.BedBlock:GetAttribute("TeamId")
    local v5 = src.createRef()
    local PlatingExpireTime = p1.PlatingExpireTime

    if PlatingExpireTime == nil then
        PlatingExpireTime = 0
    end

    local v7 = math.max(0, PlatingExpireTime - Workspace:GetServerTimeNow())
    local v8, v9 = useState(if v7 == 0 then nil else StringUtil.formatCountdownTime(v7, {
        hours = false,
        days = false,
        seperator = ":"
    }))
    local ShieldExpireTime = p1.ShieldExpireTime

    if ShieldExpireTime == nil then
        ShieldExpireTime = 0
    end

    local v11 = math.max(0, ShieldExpireTime - Workspace:GetServerTimeNow())
    local v12, v13 = useState(if v11 == 0 then nil else StringUtil.formatCountdownTime(v11, {
        hours = false,
        days = false,
        seperator = ":"
    }))
    local BedPlatingAmount = p1.BedBlock:GetAttribute("BedPlatingAmount")

    if BedPlatingAmount == nil then
        BedPlatingAmount = 0
    end

    local v14, v15 = useState(BedPlatingAmount)
    local MaxHealth = p1.BedBlock:GetAttribute("MaxHealth")
    local v16

    if MaxHealth ~= nil then
        v16 = MaxHealth
    else
        local block = getItemMeta(ItemType.BED).block

        if block ~= nil then
            block = block.health
        end

        v16 = if block ~= nil then block else 18
    end

    local Health = p1.BedBlock:GetAttribute("Health")
    local v17 = BlockEngine:getStore():getBlockData(BlockEngine:getBlockPosition(p1.BedBlock.Position))

    if v17 then
        Health = v17:GetAttribute("Health")
    end

    local v18, v19

    if Health == 0 then
        v19 = false
    elseif Health == Health and Health then
        v18 = Health
        v19 = true
    else
        v19 = false
    end

    if not v19 then
        v18 = v16
    end

    if v18 == nil then
        v18 = 0
    end

    local v20, v21 = useState(v18)

    ClientStore:dispatch({
        type = "SetBedHealth",
        teamId = TeamId,
        bedHealth = v20,
        maxBedHealth = v16
    })

    local BedPlatingTotal = p1.BedBlock:GetAttribute("BedPlatingTotal")

    if BedPlatingTotal == nil then
        BedPlatingTotal = BedPlatingUtil.BED_PLATING_AMOUNT
    end

    local v22, v23 = useState(0)

    useEffect(function() -- line: 90
        -- upvalues: p1 (copy), v23 (copy)
        local connection = p1.BedBlock:GetAttributeChangedSignal("PunctureCount"):Connect(function() -- line: 91
            -- upvalues: p1 (copy), v23 (copy)
            v23(p1.BedBlock:GetAttribute("PunctureCount"))
        end)

        return function() -- line: 94
            -- upvalues: connection (copy)
            connection:Disconnect()
        end
    end, {})
    useEffect(function() -- line: 99
        -- upvalues: p1 (copy), v5 (copy), TweenService (copy)
        local v24 = v5:getValue()

        if not v24 or p1.ShieldExpireTime == nil then
            return nil
        end

        local v25 = TweenService:Create(v24, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
            Transparency = 0.85
        })
        local v26 = TweenService:Create(v24, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
            Transparency = 0
        })

        v25:Play()
        v25.Completed:Connect(function() -- line: 114
            -- upvalues: v26 (copy)
            v26:Play()
        end)
        v26.Completed:Connect(function() -- line: 117
            -- upvalues: v25 (copy)
            v25:Play()
        end)

        return function() -- line: 120
            -- upvalues: v25 (copy), v26 (copy)
            v25:Destroy()
            v26:Destroy()
        end
    end, { p1.ShieldExpireTime })
    useEffect(function() -- line: 125
        -- upvalues: p1 (copy), v9 (copy), v13 (copy), v15 (copy), v21 (copy), BlockEngine (copy), StringUtil (copy), Maid (copy), Workspace (copy)
        local v27 = true
        local v28 = Maid.new()

        v28:GiveTask(p1.BedBlock:GetAttributeChangedSignal("BedPlatingAmount"):Connect(function() -- line: 128
            -- upvalues: p1 (copy), v15 (copy)
            local BedPlatingAmount = p1.BedBlock:GetAttribute("BedPlatingAmount")

            if BedPlatingAmount ~= 0 and BedPlatingAmount == BedPlatingAmount and BedPlatingAmount then
                v15(BedPlatingAmount)
            end
        end))
        task.spawn(function() -- line: 134
            -- upvalues: v27 (ref), v28 (copy), p1 (copy), v21 (copy), BlockEngine (copy)
            local v29 = false

            while true do
                local v30 = task.wait(0.25)
                local v31
                local v32 = v30

                if v30 == 0 then
                elseif v30 == v30 and v30 then
                    v31 = v27 and not v29
                    v32 = v31
                end

                local v33, v34

                if v32 == 0 then
                    v34 = true
                elseif v32 == v32 and v32 then
                    local v35 = BlockEngine:getStore():getBlockData(BlockEngine:getBlockPosition(p1.BedBlock.Position))

                    if v35 then
                        local Health = v35:GetAttribute("Health")

                        if Health ~= 0 and Health == Health and Health then
                            v21(Health)
                        end

                        local Health2 = v35:GetAttributeChangedSignal("Health")

                        v33 = true
                        v28:GiveTask(Health2:Connect(function() -- line: 151
                            -- upvalues: v35 (copy), v21 (copy)
                            local Health = v35:GetAttribute("Health")

                            if Health ~= 0 and Health == Health and Health then
                                v21(Health)
                            end
                        end))
                    else
                        v33 = v29
                    end

                    v34 = false
                else
                    v34 = true
                end

                if v34 then
                    break
                end

                v29 = v33
            end
        end)
        task.spawn(function() -- line: 160
            -- upvalues: v27 (ref), p1 (copy), v9 (copy), StringUtil (copy), Workspace (copy)
            while true do
                local v36 = task.wait(1)

                if v36 ~= 0 and v36 == v36 then
                    v36 = v36 and v27
                end

                local PlatingExpireTime, v37

                if v36 == 0 then
                    v37 = true
                elseif v36 == v36 and v36 then
                    PlatingExpireTime = p1.PlatingExpireTime

                    if PlatingExpireTime == nil then
                        PlatingExpireTime = 0
                    end

                    v37 = false
                else
                    v37 = true
                end

                if v37 then
                    break
                end

                local v39 = math.max(0, PlatingExpireTime - Workspace:GetServerTimeNow())

                v9(if v39 == 0 then nil else StringUtil.formatCountdownTime(v39, {
                    hours = false,
                    days = false,
                    seperator = ":"
                }))
            end
        end)
        task.spawn(function() -- line: 176
            -- upvalues: v27 (ref), p1 (copy), v13 (copy), StringUtil (copy), Workspace (copy)
            while true do
                local v41 = task.wait(1)

                if v41 ~= 0 and v41 == v41 then
                    v41 = v41 and v27
                end

                local ShieldExpireTime, v42

                if v41 == 0 then
                    v42 = true
                elseif v41 == v41 and v41 then
                    ShieldExpireTime = p1.ShieldExpireTime

                    if ShieldExpireTime == nil then
                        ShieldExpireTime = 0
                    end

                    v42 = false
                else
                    v42 = true
                end

                if v42 then
                    break
                end

                local v44 = math.max(0, ShieldExpireTime - Workspace:GetServerTimeNow())

                v13(if v44 == 0 then nil else StringUtil.formatCountdownTime(v44, {
                    hours = false,
                    days = false,
                    seperator = ":"
                }))
            end
        end)

        return function() -- line: 192
            -- upvalues: v27 (ref), v28 (copy)
            v27 = false
            v28:DoCleaning()
        end
    end, {
        p1.PlatingExpireTime,
        p1.ShieldExpireTime
    })

    local v46 = p1.ShieldExpireTime ~= nil or p1.PlatingExpireTime ~= nil
    local t1 = {
        StudsOffsetWorldSpace = Vector3.new(0, 4.5, 1.5),
        ResetOnSpawn = false,
        MaxDistance = 150,
        Adornee = p1.BedBlock,
        Size = UDim2.fromScale(8, 2)
    }
    local t2 = {}
    local v47 = #t2

    if v46 then
        local t3 = {
            Size = UDim2.fromScale(1, 0.4)
        }
        local t4 = {}
        local _ = #t4
        local t5 = {
            Size = UDim2.fromScale(0.88, 1)
        }
        local t6 = {
            if p1.ShieldExpireTime == nil then src.createFragment({
                PlatingBar = src.createElement(ProgressBar, {
                    GradientRotation = 0,
                    AcceptZero = true,
                    AutoLocalize = false,
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.fromScale(0, 0.5),
                    Size = UDim2.fromScale(1, 0.8),
                    Progress = v14 / BedPlatingTotal,
                    BarGradient = ColorSequence.new({
                        ColorSequenceKeypoint.new(0, Color3.fromRGB(59, 125, 196)),
                        ColorSequenceKeypoint.new(1, Color3.fromRGB(88, 213, 253))
                    }),
                    BarCornerRadius = UDim.new(0.1),
                    BarOnlyChildren = {
                        src.createElement(Empty, {
                            ZIndex = 4,
                            AnchorPoint = Vector2.new(0, 0.5),
                            Position = UDim2.fromScale(0, 0.5),
                            Size = UDim2.new(1, -2, 1, -4)
                        }, {
                            src.createElement("UICorner", {
                                CornerRadius = UDim.new(0.1)
                            }),
                            src.createElement("UIStroke", {
                                Transparency = 0.55,
                                Thickness = 2,
                                Color = Color3.fromRGB(255, 255, 255)
                            })
                        })
                    }
                })
            }) else src.createElement(Empty, {
                [src.Ref] = v5,
                AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.fromScale(0, 0.5),
                Size = UDim2.fromScale(1, 0.85),
                BackgroundColor3 = Color3.fromRGB(88, 213, 253)
            }, {
                src.createElement("UIStroke", {
                    Thickness = 2,
                    Color = Color3.fromRGB(88, 213, 253)
                }),
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0.1)
                })
            })
        }
        local v48 = #t6
        local v49 = p1.PlatingExpireTime ~= nil and v8 ~= nil and src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            TextScaled = true,
            TextXAlignment = "Center",
            TextYAlignment = "Center",
            TextStrokeTransparency = 0,
            ZIndex = 60,
            Text = v8,
            Size = UDim2.fromScale(1, 1),
            FontFace = Font.fromName("RobotoMono", Enum.FontWeight.Bold),
            TextColor3 = Color3.fromRGB(255, 255, 255),
            TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
        })

        if v49 then
            t6[v48 + 1] = v49
        end

        local v50 = #t6
        local v51 = p1.ShieldExpireTime ~= nil and v12 ~= nil and src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            TextScaled = true,
            TextXAlignment = "Center",
            TextYAlignment = "Center",
            TextStrokeTransparency = 0,
            ZIndex = 60,
            Text = v12,
            Size = UDim2.fromScale(1, 1),
            FontFace = Font.fromName("RobotoMono", Enum.FontWeight.Bold),
            TextColor3 = Color3.fromRGB(255, 255, 255),
            TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
        })

        if v51 then
            t6[v50 + 1] = v51
        end

        t4.ShieldBarWrapper = src.createElement(Empty, t5, t6)
        t4.BarIcon = src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            ZIndex = 6,
            Image = BedwarsImageId.BED_PLATING_ICON,
            ImageColor3 = Color3.fromRGB(88, 213, 253),
            Position = UDim2.fromScale(0, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.fromScale(1, 1),
            SizeConstraint = Enum.SizeConstraint.RelativeYY
        })
        v46 = src.createFragment({
            ShieldAndPlatingContainer = src.createElement(Empty, t3, t4)
        })
    end

    local t7 = {
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(0, 0)
    }
    local t8 = {}
    local v52 = #t8

    if v46 then
        t8[v52 + 1] = v46
    end

    local v53 = #t8
    local v54 = v22 > 0 and src.createFragment({
        PunctureContainer = src.createElement(Empty, {
            Size = UDim2.fromScale(1, 0.4)
        }, {
            src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                TextScaled = true,
                TextXAlignment = "Center",
                TextYAlignment = "Center",
                TextStrokeTransparency = 1,
                ZIndex = 60,
                Text = "PUNCTURES: " .. tostring(v22),
                Size = UDim2.fromScale(1, 1),
                FontFace = Font.fromName("RobotoMono", Enum.FontWeight.Bold),
                TextColor3 = Theme.mcDarkRed,
                TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
            })
        })
    })

    if v54 then
        t8[v53 + 1] = v54
    end

    local _ = #t8

    t8.HealthContainer = src.createElement(Empty, {
        Position = UDim2.fromScale(0, 0.4),
        Size = UDim2.fromScale(1, 0.4)
    }, {
        HealthBarWrapper = src.createElement(Empty, {
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.fromScale(0, 0.5),
            Size = UDim2.fromScale(0.88, 1)
        }, {
            HealthBar = src.createElement(ProgressBar, {
                GradientRotation = 0,
                AcceptZero = true,
                AutoLocalize = false,
                AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.fromScale(0, 0.5),
                Size = UDim2.fromScale(1, 0.8),
                Progress = v20 / v16,
                BarGradient = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, Color3.fromRGB(33, 161, 45)),
                    ColorSequenceKeypoint.new(1, Color3.fromRGB(53, 238, 49))
                }),
                BarCornerRadius = UDim.new(0.1),
                BarOnlyChildren = {
                    src.createElement(Empty, {
                        ZIndex = 4,
                        AnchorPoint = Vector2.new(0, 0.5),
                        Position = UDim2.fromScale(0, 0.5),
                        Size = UDim2.new(1, -2, 1, -4)
                    }, {
                        src.createElement("UICorner", {
                            CornerRadius = UDim.new(0.1)
                        }),
                        src.createElement("UIStroke", {
                            Transparency = 0.55,
                            Thickness = 2,
                            Color = Color3.fromRGB(255, 255, 255)
                        })
                    })
                }
            })
        }),
        BarIcon = src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            ZIndex = 6,
            Image = BedwarsImageId.BED_HEALTH_ICON,
            ImageColor3 = Color3.fromRGB(53, 238, 49),
            Position = UDim2.fromScale(0, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.fromScale(1, 1),
            SizeConstraint = Enum.SizeConstraint.RelativeYY
        })
    })
    t2[v47 + 1] = src.createElement(Empty, t7, t8)

    return src.createFragment({
        BedHealthBillboard = src.createElement("BillboardGui", t1, t2)
    })
end

return {
    BedHealthBarUi = src2.new(src)(v1)
}
