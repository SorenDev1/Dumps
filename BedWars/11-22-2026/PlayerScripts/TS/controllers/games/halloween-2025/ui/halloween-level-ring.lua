-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioManager, CircularProgress = out.AudioManager, out.CircularProgress
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local RunService, TweenService = services.RunService, services.TweenService
local HalloweenLevelConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2024-event", "halloween-level-config").HalloweenLevelConfig
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local ClassSelectionColors = RuntimeLib.import(script, script.Parent, "halloween-ability-selection-constants").ClassSelectionColors

local function Component(p1, p2) -- line: 26
    -- upvalues: AudioManager (copy), CircularProgress (copy), src (copy), RunService (copy), TweenService (copy), HalloweenLevelConfig (copy), BedwarsImageId (copy), GameSound (copy), ClassSelectionColors (copy)
    local useState, useEffect, useMemo = p2.useState, p2.useEffect, p2.useMemo
    local v1, v2 = useState(p1.Level)
    local v3, v4 = useState(p1.Experience)
    local v5 = useMemo(function() -- line: 32
        -- upvalues: src (copy)
        return src.createRef()
    end, {})
    local v6 = useMemo(function() -- line: 35
        -- upvalues: src (copy)
        return src.createRef()
    end, {})
    local v7 = useMemo(function() -- line: 38
        -- upvalues: src (copy)
        return src.createRef()
    end, {})
    local v8 = useMemo(function() -- line: 41
        -- upvalues: src (copy)
        return src.createRef()
    end, {})
    local v9 = useMemo(function() -- line: 46
        -- upvalues: p1 (copy)
        return {
            hold = 0,
            level = p1.Level,
            experience = p1.Experience
        }
    end, {})
    local EXPERIENCE_NEEDED_PER_LEVEL = HalloweenLevelConfig.EXPERIENCE_NEEDED_PER_LEVEL
    local v10 = HalloweenLevelConfig.MAX_LEVEL <= v1
    local v11 = if v10 then 100 else math.clamp(v3 / EXPERIENCE_NEEDED_PER_LEVEL * 100, 0, 100)

    local function v13(p3) -- line: 57
        -- upvalues: v5 (copy), v6 (copy), v7 (copy), v8 (copy), TweenService (copy)
        local v14 = v5:getValue()

        if not v14 then
            return nil
        end

        v14.Scale = p3 and 1.3 or 1.12
        TweenService:Create(v14, TweenInfo.new(p3 and 0.45 or 0.3, Enum.EasingStyle.Back), {
            Scale = 1
        }):Play()

        if not p3 then
            return nil
        end

        local v16 = v6:getValue()
        local v17 = v7:getValue()
        local v18 = v8:getValue()

        if not (v16 and v17 and v18) then
            return nil
        end

        v16.ImageTransparency = 0.1
        TweenService:Create(v16, TweenInfo.new(0.45, Enum.EasingStyle.Quad), {
            ImageTransparency = 1
        }):Play()
        v17.Size = UDim2.fromScale(1, 1)
        v17.ImageTransparency = 0
        TweenService:Create(v17, TweenInfo.new(0.5, Enum.EasingStyle.Quad), {
            ImageTransparency = 1,
            Size = UDim2.fromScale(2, 2)
        }):Play()
        v18.Position = UDim2.new(0.5, 0, 0, -4)
        v18.TextTransparency = 0
        v18.TextStrokeTransparency = 0.2
        TweenService:Create(v18, TweenInfo.new(0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            TextTransparency = 1,
            TextStrokeTransparency = 1,
            Position = UDim2.new(0.5, 0, 0, -30)
        }):Play()
    end

    useEffect(function() -- line: 98
        -- upvalues: p1 (copy), v2 (copy), v4 (copy), v5 (copy), v9 (copy), EXPERIENCE_NEEDED_PER_LEVEL (copy), v13 (copy), AudioManager (copy), RunService (copy), TweenService (copy), GameSound (copy)
        if p1.Level < v9.level then
            v9.level = p1.Level
            v9.experience = p1.Experience
            v9.hold = 0
            v2(v9.level)
            v4(v9.experience)

            return nil
        end

        if v9.hold <= 0 and v9.level == p1.Level and v9.experience == p1.Experience then
            return nil
        end

        local v19 = v5:getValue()

        if v19 then
            v19.Scale = 1.12
            TweenService:Create(v19, TweenInfo.new(0.3, Enum.EasingStyle.Back), {
                Scale = 1
            }):Play()
        end

        local connection

        connection = RunService.RenderStepped:Connect(function(p4) -- line: 114
            -- upvalues: connection (ref), p1 (copy), v2 (copy), v4 (copy), v9 (copy), EXPERIENCE_NEEDED_PER_LEVEL (copy), v13 (copy), AudioManager (copy), GameSound (copy)
            if v9.hold > 0 then
                v9.hold -= p4

                if v9.hold > 0 then
                    return nil
                end

                v9.experience = 0
            end

            local v20 = v9.level < p1.Level
            local v21 = if v20 then EXPERIENCE_NEEDED_PER_LEVEL else p1.Experience

            v9.experience = v9.experience + (v21 - v9.experience) * math.min(1, p4 * 8)

            if math.abs(v21 - v9.experience) < 0.5 then
                v9.experience = v21
            end

            if v20 and v9.experience >= EXPERIENCE_NEEDED_PER_LEVEL then
                v9.level += 1
                v9.hold = 0.45
                AudioManager:playAudio(GameSound.MATCH_LEVEL_UP_2)
                v13(true)
            end

            v2(v9.level)
            v4(v9.experience)

            if v9.hold <= 0 and v9.level == p1.Level and v9.experience == p1.Experience then
                connection:Disconnect()
            end
        end)

        return function() -- line: 143
            -- upvalues: connection (ref)
            return connection:Disconnect()
        end
    end, {
        p1.Level,
        p1.Experience
    })

    local createFragment = src.createFragment
    local t1 = {}
    local createElement = src.createElement
    local t2 = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.fromScale(0.5, 1),
        Size = UDim2.fromOffset(p1.RingSize + 12, p1.RingSize + 20)
    }
    local t3 = {}
    local createElement2 = src.createElement
    local t4 = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.fromScale(0.5, 0),
        Size = UDim2.fromOffset(p1.RingSize, p1.RingSize)
    }
    local t5 = {
        (src.createElement("UIScale", {
            [src.Ref] = v5,
            Scale = 1
        }))
    }
    local v25 = src.createElement("ImageLabel", {
        BackgroundTransparency = 1,
        ZIndex = 8,
        Size = UDim2.fromScale(1, 1),
        Image = BedwarsImageId.CIRCLE_SOILD,
        ImageColor3 = ClassSelectionColors.PANEL
    })

    t5.Background = v25

    local v26 = src.createElement("ImageLabel", {
        BackgroundTransparency = 1,
        ZIndex = 9,
        Size = UDim2.fromScale(1, 1),
        Image = BedwarsImageId.CIRCLE_PROGRESS_BAR,
        ImageColor3 = Color3.fromHex("514559")
    })

    t5.Track = v26

    local v27 = src.createElement(CircularProgress, {
        ZIndex = 10,
        Size = UDim2.fromScale(1, 1),
        Progress = v11,
        Color = ClassSelectionColors.HIGHLIGHT
    })

    t5 = {
        Background = v25,
        Track = v26,
        t5[1],
        v27
    }
    t5.Label = src.createElement("TextLabel", {
        Text = "LEVEL",
        BackgroundTransparency = 1,
        ZIndex = 11,
        Position = UDim2.fromScale(0.2, 0.2),
        Size = UDim2.fromScale(0.6, 0.2),
        Font = Enum.Font.GothamBold,
        TextSize = p1.MobileControls and 10 or 12,
        TextColor3 = ClassSelectionColors.TEXT
    })
    t5.Level = src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        ZIndex = 11,
        Position = UDim2.fromScale(0.1, 0.38),
        Size = UDim2.fromScale(0.8, 0.43),
        Text = tostring(v1),
        Font = Enum.Font.GothamBlack,
        TextSize = p1.MobileControls and 24 or 32,
        TextColor3 = ClassSelectionColors.HIGHLIGHT
    })
    t5.Flash = src.createElement("ImageLabel", {
        [src.Ref] = v6,
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        Image = BedwarsImageId.CIRCLE_SOILD,
        ImageColor3 = Color3.fromRGB(255, 255, 255),
        ImageTransparency = 1,
        ZIndex = 12
    })
    t5.Shockwave = src.createElement("ImageLabel", {
        [src.Ref] = v7,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        Image = BedwarsImageId.CIRCLE_PROGRESS_BAR,
        ImageColor3 = ClassSelectionColors.HIGHLIGHT,
        ImageTransparency = 1,
        ZIndex = 7
    })
    t3.Ring = createElement2("Frame", t4, t5)
    t3.LevelUp = src.createElement("TextLabel", {
        [src.Ref] = v8,
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.new(0.5, 0, 0, -4),
        Size = UDim2.new(2, 0, 0, 24),
        BackgroundTransparency = 1,
        Text = "LEVEL UP!",
        Font = Enum.Font.GothamBlack,
        TextSize = p1.MobileControls and 16 or 20,
        TextColor3 = ClassSelectionColors.HIGHLIGHT,
        TextStrokeColor3 = ClassSelectionColors.PANEL,
        TextTransparency = 1,
        TextStrokeTransparency = 1,
        ZIndex = 12
    })
    t3.Experience = src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        TextStrokeTransparency = 0.3,
        ZIndex = 11,
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.fromScale(0.5, 1),
        Size = UDim2.new(1, 0, 0, 18),
        Text = if v10 then "MAX LEVEL" else tostring((math.floor(v3))) .. "/" .. tostring(EXPERIENCE_NEEDED_PER_LEVEL) .. " XP",
        Font = Enum.Font.GothamBold,
        TextSize = p1.MobileControls and 12 or 14,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextStrokeColor3 = ClassSelectionColors.PANEL
    })
    t1.LevelPanel = createElement("Frame", t2, t3)

    return createFragment(t1)
end

return {
    HalloweenLevelRing = src2.new(src)(Component)
}
