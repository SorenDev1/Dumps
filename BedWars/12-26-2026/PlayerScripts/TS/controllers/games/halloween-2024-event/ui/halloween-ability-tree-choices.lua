-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ColorUtil, AudioManager, TooltipContainer = out.AutoSizedText, out.ColorUtil, out.AudioManager, out.TooltipContainer
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local HalloweenAbilityMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2024-event", "halloween-ability-meta").HalloweenAbilityMeta
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound

local function v1(p1, p2) -- line: 14
    -- upvalues: AutoSizedText (copy), ColorUtil (copy), AudioManager (copy), TooltipContainer (copy), src (copy), TweenService (copy), HalloweenAbilityMeta (copy), default (copy), GameSound (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2 = HalloweenAbilityMeta[p1.halloweenAbilityType]
    local v3 = src.createRef()
    local v4, v5 = useState(nil)
    local v6, v7 = useState(nil)

    useEffect(function() -- line: 21
        -- upvalues: v3 (copy), v5 (copy), v7 (copy), TweenService (copy)
        local v8 = v3:getValue()

        if not v8 then
            return nil
        end

        local v9 = TweenService:Create(v8, TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
            BackgroundTransparency = 0
        })
        local v10 = TweenService:Create(v8, TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            BackgroundTransparency = 0.5
        })

        v5(v9)
        v7(v10)
    end, {})

    local t1 = {
        [src.Ref] = v3,
        AnchorPoint = p1.AnchorPoint,
        Size = p1.Size,
        Position = p1.Position,
        BackgroundTransparency = 0.5,
        BorderSizePixel = 0,
        BackgroundColor3 = ColorUtil.WHITE,
        AutoButtonColor = false,
        [src.Event.Activated] = function(_) -- line: 44
            -- upvalues: p1 (copy), AudioManager (copy), default (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.UI_CLICK_2)
            default.Client:GetNamespace("Halloween2024Remotes"):Get("RequestSkillUpgrade"):SendToServer({
                halloweenAbilityType = p1.halloweenAbilityType,
                level = p1.level
            })
            p1.onSelected()
        end,
        [src.Event.MouseEnter] = function(_) -- line: 52
            -- upvalues: v4 (copy)
            if v4 then
                v4:Play()
            end
        end,
        [src.Event.MouseLeave] = function(_) -- line: 57
            -- upvalues: v6 (copy)
            if v6 then
                v6:Play()
            end
        end
    }
    local t2 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 8)
        })
    }
    local v11 = #t2
    local t3 = {
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromHex("#999a6a")),
            ColorSequenceKeypoint.new(0.5, Color3.fromHex("#7a4d3c")),
            ColorSequenceKeypoint.new(1, Color3.fromHex("#3c3130"))
        })
    }
    local Rotation = p1.Rotation

    t3.Rotation = if Rotation == nil then 0 else Rotation
    t2[v11 + 1] = src.createElement("UIGradient", t3)
    t2[v11 + 2] = src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        TextSize = 12,
        ZIndex = 3,
        TextScaled = true,
        Text = v2.hudDescription,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(0.75, 0.75),
        AutomaticSize = Enum.AutomaticSize.X,
        Font = Enum.Font.ArialBold,
        TextXAlignment = Enum.TextXAlignment.Center,
        TextColor3 = Color3.fromHex("#F2F3F2")
    })

    local t4 = {}
    local v12 = #t4
    local description = v2.description

    if description == nil then
        description = ""
    end

    local t5 = {
        Text = description,
        Font = Enum.Font.SourceSansBold,
        TextSize = 16,
        Limits = Vector2.new(300, 60)
    }

    t4[v12 + 1] = src.createElement(AutoSizedText, t5)
    t2[v11 + 3] = src.createElement(TooltipContainer, {}, t4)

    return src.createFragment({
        HalloweenChoices = src.createElement("ImageButton", t1, t2)
    })
end

return {
    HalloweenAbilityTreeChoices = src2.new(src)(v1)
}
