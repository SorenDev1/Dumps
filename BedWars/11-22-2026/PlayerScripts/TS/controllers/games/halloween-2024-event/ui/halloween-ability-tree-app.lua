-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local CircularProgress, AudioManager = out.CircularProgress, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local HalloweenAbilityType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2024-event", "halloween-ability-type").HalloweenAbilityType
local HalloweenLevelConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2024-event", "halloween-level-config").HalloweenLevelConfig
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local HalloweenAbilityTreeChoiceArea = RuntimeLib.import(script, script.Parent, "halloween-ability-tree-choice-area").HalloweenAbilityTreeChoiceArea

local function v1(_, p2) -- line: 15
    -- upvalues: CircularProgress (copy), AudioManager (copy), src (copy), HalloweenAbilityType (copy), HalloweenLevelConfig (copy), BedwarsImageId (copy), default (copy), GameSound (copy), HalloweenAbilityTreeChoiceArea (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(1)
    local v4, v5 = useState(0)
    local v6, v7 = useState(false)
    local v8, v9 = useState(HalloweenAbilityType.DEATH_ADDER_COOLDOWN)
    local v10, v11 = useState(HalloweenAbilityType.DEATH_ADDER_COOLDOWN)

    useEffect(function() -- line: 23
        -- upvalues: v3 (copy), v5 (copy), v7 (copy), v9 (copy), v11 (copy), AudioManager (copy), default (copy), GameSound (copy)
        default.Client:GetNamespace("Halloween2024Remotes"):Get("PlayerLevelUp"):Connect(function(p3) -- line: 24
            -- upvalues: v3 (copy), v7 (copy), v9 (copy), v11 (copy), AudioManager (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.MATCH_LEVEL_UP_2)
            v3(p3.level)

            if p3.ability1 ~= nil then
                v9(p3.ability1)
            end

            if p3.ability2 ~= nil then
                v11(p3.ability2)
            end

            v7(true)
        end)
        default.Client:GetNamespace("Halloween2024Remotes"):Get("ExperienceProgress"):Connect(function(p4) -- line: 35
            -- upvalues: v5 (copy)
            v5(p4.experience)
        end)
    end, { v4 })

    local t1 = {
        DisplayOrder = 10,
        ResetOnSpawn = false
    }
    local t2 = {}
    local _ = #t2
    local t3 = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.fromScale(0.5, 0.99),
        Size = UDim2.fromScale(0.6, 0.08)
    }
    local t4 = {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 9
        }),
        (src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            ZIndex = 7,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.fromScale(0.2, 1.7),
            Position = UDim2.fromScale(1.2, 0.5),
            Image = BedwarsImageId.MISSION_TICKET_GLOW,
            ImageTransparency = 1 - v4 / HalloweenLevelConfig.EXPERIENCE_NEEDED_PER_LEVEL
        }))
    }
    local v12 = src.createElement("ImageLabel", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScaleType = "Fit",
        ZIndex = 9,
        AnchorPoint = Vector2.new(0.5, 0),
        Size = UDim2.fromScale(0.1, 0.8),
        Position = UDim2.fromScale(1.2, 0),
        Image = BedwarsImageId.CIRCLE_PROGRESS_BAR,
        ImageColor3 = Color3.fromHex("#1d1a1e")
    })

    t4.BackgroundCircle = v12

    local v13 = src.createElement("ImageLabel", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScaleType = "Fit",
        ZIndex = 8,
        AnchorPoint = Vector2.new(0.5, 0),
        Size = UDim2.fromScale(0.1, 0.8),
        Position = UDim2.fromScale(1.2, 0),
        Image = BedwarsImageId.CIRCLE_SOILD,
        ImageColor3 = Color3.fromHex("#2f2f2d")
    }, {
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            TextStrokeTransparency = 0,
            TextScaled = true,
            ZIndex = 11,
            Text = tostring(v2),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(0.4, 0.4),
            AutomaticSize = Enum.AutomaticSize.X,
            Font = Enum.Font.ArialBold,
            TextStrokeColor3 = Color3.fromHex("#aa7c47"),
            TextXAlignment = Enum.TextXAlignment.Center,
            TextColor3 = Color3.fromHex("#f6cd8e")
        })
    })

    t4.LevelBackground = v13

    local createElement = src.createElement
    local t5 = {
        ZIndex = 10,
        AnchorPoint = Vector2.new(0.5, 0),
        Size = UDim2.fromScale(0.1, 0.8),
        Position = UDim2.fromScale(1.2, 0),
        Progress = v4,
        Color = Color3.fromHex("#aa7c47")
    }

    t4 = {
        BackgroundCircle = v12,
        LevelBackground = v13,
        t4[1],
        t4[2],
        createElement(CircularProgress, t5)
    }

    local v14 = #t4

    v6 = v6 and src.createElement(HalloweenAbilityTreeChoiceArea, {
        level = v2,
        halloweenAbilityOne = v8,
        halloweenAbilityTwo = v10,
        onSelected = function() -- onSelected | line: 117
            -- upvalues: v7 (copy)
            return v7(false)
        end
    })

    if v6 then
        t4[v14 + 1] = v6
    end

    t2.HalloweenTreeArea = src.createElement("Frame", t3, t4)

    return src.createElement("ScreenGui", t1, t2)
end

local v15 = src2.new(src)(v1)

return {
    HalloweenAbilityTreeApp = src3.connect(function(_, p6) -- line: 128
        local t7 = {}

        for v16, v17 in p6 do
            t7[v16] = v17
        end

        return t7
    end)(v15)
}
