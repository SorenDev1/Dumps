-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, AudioManager = out.ColorUtil, out.DeviceUtil, out.AudioManager
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local RunService, TweenService = services.RunService, services.TweenService
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound

local function v1(p1, p2) -- line: 14
    -- upvalues: RuntimeLib (copy), ColorUtil (copy), DeviceUtil (copy), AudioManager (copy), Maid (copy), src (copy), RunService (copy), TweenService (copy), GameSound (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(p1.MatchExperienceEarned.reasons[1])
    local v4, v5 = useState(false)
    local v6, v7 = useState(0)
    local v8, v9 = useState(p1.InitialExpProgress)
    local v10, v11 = useState(v8)
    local v12, v13 = useState(p1.LevelAfterExp)
    local v14, v15 = useState(0)
    local v16 = if v2 == nil then v2 else v2.experience

    if v16 == nil then
        v16 = 0
    end

    local v17 = v8 - v16
    local v18 = src.createRef()
    local v19 = src.createRef()
    local v20 = p1.Color or Color3.fromRGB(122, 255, 82)
    local v21 = src.createRef()
    local v22 = src.createRef()
    local v23 = src.createRef()

    useEffect(function() -- line: 55
        -- upvalues: p1 (copy), v8 (copy), v11 (copy), v12 (copy), v13 (copy), v14 (copy), v15 (copy), v17 (copy), v21 (copy), RuntimeLib (copy), AudioManager (copy), TweenService (copy), GameSound (copy)
        local v24 = v21:getValue()

        local function v25() -- line: 57
            -- upvalues: p1 (copy), v8 (copy), v12 (copy), v14 (copy)
            local v26 = 0
            local v27 = v12 - v14
            local v28 = false

            while true do
                if v28 then
                    v27 += 1
                else
                    v28 = true
                end

                if v27 < v12 then
                    v26 += p1.GetExpForLevel(v27)
                    continue
                end

                break
            end

            return v8 - v26
        end

        local function v29() -- line: 76
            -- upvalues: p1 (copy), v8 (copy), v12 (copy), v14 (copy)
            local v30 = v12 + 1
            local v31 = v14 + 1
            local n1 = 0
            local v32 = v30
            local v33 = false

            while true do
                if v33 then
                    v32 -= 1
                else
                    v33 = true
                end

                if v30 - v31 < v32 then
                    n1 += p1.GetExpForLevel(v32)
                    continue
                end

                break
            end

            return v8 - n1
        end

        local function v34() -- line: 108
            -- upvalues: v24 (copy), v29 (copy), p1 (copy), v11 (copy), v12 (copy), v13 (copy), v14 (copy), v15 (copy), RuntimeLib (copy), AudioManager (copy), TweenService (copy), GameSound (copy)
            local v35 = v29()
            local v36 = TweenService:Create(v24, TweenInfo.new(0.125, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                Size = UDim2.fromScale(1, 1)
            })

            v13(v12 + 1)
            v15(v14 + 1)
            v11(v35)

            if not p1.DisableSound then
                AudioManager:playAudio(GameSound.BATTLE_PASS_PROGRESS_LEVEL_UP)
            end

            local v37 = TweenService:Create(v24, TweenInfo.new(0.001), {
                Size = UDim2.fromScale(0, 1)
            })
            local v38 = TweenService:Create(v24, TweenInfo.new(0.125, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                Size = UDim2.fromScale(v35 / p1.GetExpForLevel(v12 + 1), 1)
            })

            v36:Play()
            RuntimeLib.Promise.fromEvent(v36.Completed):andThen(function() -- line: 124
                -- upvalues: v37 (copy)
                v37:Play()
            end)
            RuntimeLib.Promise.fromEvent(v37.Completed):andThen(function() -- line: 129
                -- upvalues: v38 (copy), p1 (copy), AudioManager (copy), GameSound (copy)
                v38:Play()

                if not p1.DisableSound then
                    AudioManager:playAudio(GameSound.BATTLE_PASS_PROGRESS_EXP_GAIN)
                end
            end)
        end

        local function v39() -- line: 137
            -- upvalues: v25 (copy), p1 (copy), v11 (copy), v12 (copy), v21 (copy), AudioManager (copy), TweenService (copy), GameSound (copy)
            local v40 = v25()
            local v44 = TweenService:Create(v21:getValue(), TweenInfo.new(0.25, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                Size = UDim2.fromScale(math.min(v40 / p1.GetExpForLevel(v12 + 1), 1), 1)
            })

            v11(v40)
            v44:Play()

            if not p1.DisableSound then
                AudioManager:playAudio(GameSound.BATTLE_PASS_PROGRESS_EXP_GAIN)
            end
        end

        local v45 = p1.GetExpForLevel(v12 + 1, true) - p1.GetExpForLevel(v12 - v14, true)

        if not (v45 < v8 and v17 < v45) then
            if p1.DisableAnimation then
                v24.Size = UDim2.fromScale(math.min(v8 / p1.GetExpForLevel(v12 + 1), 1), 1)
                v11(v8)
            else
                v39()
            end
        elseif p1.DisableAnimation then
            local v47 = v29()

            v13(v12 + 1)
            v15(v14 + 1)
            v11(v47)

            if not p1.DisableSound then
                AudioManager:playAudio(GameSound.BATTLE_PASS_PROGRESS_LEVEL_UP)
            end

            v11(v47)
            v24.Size = UDim2.fromScale(v47 / p1.GetExpForLevel(v12 + 1), 1)
        else
            v34()
        end
    end, { v8 })
    useEffect(function() -- line: 168
        -- upvalues: p1 (copy), v3 (copy), v4 (copy), v5 (copy), v7 (copy), v8 (copy), v9 (copy), v18 (copy), RuntimeLib (copy), Maid (copy), RunService (copy), TweenService (copy)
        local v48 = Maid.new()
        local v49 = true
        local n2 = 0
        local v50 = v8
        local n3 = 0
        local n4 = 0
        local reasons = p1.MatchExperienceEarned.reasons
        local v51 = v18:getValue()

        if p1.DisableAnimation then
            v51.TextTransparency = 0
            v51.Position = UDim2.fromScale(0, 0)
            v5(true)

            for v52, v53 in reasons do
                local _ = v52 - 1
                local experience = v53.experience

                n2 += experience
            end

            v7(n2)
            v9(v8 + n2)

            return nil
        end

        local v55 = TweenService:Create(v51, TweenInfo.new(0.25), {
            TextTransparency = 0,
            Position = UDim2.fromScale(0, 0)
        })
        local v56 = TweenService:Create(v51, TweenInfo.new(0.001), {
            TextTransparency = 1,
            Position = UDim2.fromScale(0.1, 0)
        })

        local function v57() -- line: 201
            -- upvalues: n2 (ref), v50 (ref), n3 (ref), reasons (copy), v55 (copy), v3 (copy), v4 (copy), v5 (copy), v7 (copy), v9 (copy)
            local v58 = n3

            if v58 < #reasons then
                v3(reasons[n3 + 1])

                local v59 = n2

                n2 = v59 + reasons[n3 + 1].experience
                v7(n2)

                local v60 = v50

                v50 = v60 + reasons[n3 + 1].experience
                v9(v50)

                if v55 ~= nil then
                    v55:Play()
                end
            elseif not v4 then
                v5(true)

                if v55 ~= nil then
                    v55:Play()
                end
            end
        end

        v48:GiveTask(RunService.Heartbeat:Connect(function(p3) -- line: 220
            -- upvalues: v48 (copy), v49 (ref), n3 (ref), n4 (ref), reasons (copy), v55 (copy), v56 (copy), v57 (copy), RuntimeLib (copy)
            n4 += p3

            if not (n4 >= 1.5 and v49) then
                return
            end

            n4 -= 1.5
            v57()
            RuntimeLib.Promise.fromEvent(v55.Completed):andThen(function() -- line: 226
                -- upvalues: v48 (copy), n3 (ref), reasons (copy), v56 (copy)
                if n3 >= #reasons + 1 then
                    v48:DoCleaning()
                else
                    wait(1.1)

                    if v56 ~= nil then
                        v56:Play()
                    end
                end
            end)
            n3 += 1
        end))

        return function() -- line: 242
            -- upvalues: v48 (copy), v49 (ref)
            v49 = false
            v48:DoCleaning()
        end
    end, {})

    local t2 = {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = p1.Size,
        BackgroundTransparency = 1,
        LayoutOrder = p1.LayoutOrder,
        [src.Ref] = v19
    }
    local t3 = {
        (src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 10)
        }))
    }

    t3.LevelContainer = src.createElement("Frame", {
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        Size = UDim2.new(1, 0, 0, DeviceUtil.isSmallScreen() and 15 or 30),
        BackgroundColor3 = ColorUtil.BLACK
    }, {
        CurrentLevel = src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            Position = UDim2.fromScale(0, 1),
            AnchorPoint = Vector2.new(0, 1),
            Text = "Level " .. tostring(v12),
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Bottom,
            TextColor3 = ColorUtil.WHITE,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextSize = DeviceUtil.isSmallScreen() and 14 or 18
        }),
        NextLevel = src.createElement("TextLabel", {
            Size = UDim2.fromScale(1, 1),
            Position = UDim2.fromScale(1, 1),
            AnchorPoint = Vector2.new(1, 1),
            BackgroundTransparency = 1,
            Text = "Level " .. tostring(v12 + 1),
            TextXAlignment = Enum.TextXAlignment.Right,
            TextYAlignment = Enum.TextYAlignment.Bottom,
            TextTransparency = 0.3,
            TextColor3 = ColorUtil.WHITE,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextSize = DeviceUtil.isSmallScreen() and 14 or 18,
            [src.Ref] = v23
        }),
        ProgressionTitle = src.createElement("TextLabel", {
            Size = UDim2.fromScale(1, 1),
            AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.fromScale(0.5, 0),
            BackgroundTransparency = 1,
            Text = tostring(p1.Title),
            TextColor3 = ColorUtil.WHITE,
            TextYAlignment = Enum.TextYAlignment.Top,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextSize = DeviceUtil.isSmallScreen() and 16 or 24,
            [src.Ref] = v22
        })
    })

    local createElement5 = src.createElement
    local t9 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 0.7,
        LayoutOrder = 2,
        Size = UDim2.new(1, 0, 0, DeviceUtil.isSmallScreen() and 8 or 16),
        BackgroundColor3 = ColorUtil.BLACK
    }
    local createElement6 = src.createElement
    local fromScale = UDim2.fromScale
    local LevelAfterExp = p1.LevelAfterExp

    t3.ProgressBar = createElement5("Frame", t9, {
        CurrProgress = createElement6("Frame", {
            Size = fromScale(math.min(p1.MatchExperienceEarned.startingExperience / p1.GetExpForLevel(LevelAfterExp + 1), 1), 1),
            BackgroundColor3 = v20,
            BorderSizePixel = 0,
            BackgroundTransparency = 0,
            ZIndex = 2,
            [src.Ref] = v21
        }),
        TotalProgress = src.createElement("Frame", {
            BorderSizePixel = 0,
            BackgroundTransparency = 0,
            ZIndex = 1,
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = ColorUtil.hexColor(5132418)
        })
    })

    local _ = #t3
    local t12 = {
        BackgroundTransparency = 1,
        LayoutOrder = 3,
        Size = UDim2.fromScale(1, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundColor3 = ColorUtil.BLACK
    }
    local t13 = {}
    local _ = #t13
    local t14 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        AnchorPoint = Vector2.new(0, 0),
        Position = UDim2.fromScale(0, 0)
    }

    if v4 then
        t14.Text = "<b><font color=\"" .. ColorUtil.richTextColor(v20) .. "\">" .. tostring((math.floor(v6))) .. "</font> TOTAL XP EARNED</b>"
    else
        local v66 = if v2 == nil then v2 else string.upper(v2.name)
        local v67 = ColorUtil.richTextColor(v20)
        local _math = math

        if v2 ~= nil then
            v2 = v2.experience
        end

        if v2 == nil then
            v2 = 0
        end

        t14.Text = "<b>" .. tostring(v66) .. " <font color=\"" .. v67 .. "\">+" .. tostring((_math.ceil(v2))) .. "</font></b>"
    end

    t14.TextColor3 = ColorUtil.WHITE
    t14.TextTransparency = 1
    t14.RichText = true
    t14.Font = Enum.Font.Roboto
    t14.TextSize = DeviceUtil.isSmallScreen() and 15 or 20
    t14[src.Ref] = v18
    t14.TextXAlignment = Enum.TextXAlignment.Left
    t13.ReasonExpDisplay = src.createElement("TextLabel", t14)
    t13.ExpProgress = src.createElement("TextLabel", {
        Size = UDim2.fromScale(1, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.fromScale(1, 0),
        BackgroundTransparency = 1,
        Text = "<b>" .. tostring((math.floor(v10))) .. " / " .. tostring(p1.GetExpForLevel(v12 + 1)) .. "</b>",
        TextColor3 = ColorUtil.WHITE,
        TextXAlignment = Enum.TextXAlignment.Right,
        RichText = true,
        Font = Enum.Font.Roboto,
        TextSize = 16,
        [src.Ref] = v22
    })
    t3.ExpContainer = src.createElement("Frame", t12, t13)

    return src.createFragment({
        ProgressionWrapper = src.createElement("Frame", t2, t3)
    })
end

return {
    MatchExpProgressionCore = src2.new(src)(v1)
}
