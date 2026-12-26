-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ButtonComponent = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ButtonComponent
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local ClassSelectionColors = RuntimeLib.import(script, script.Parent, "halloween-ability-selection-constants").ClassSelectionColors

local function v1(p1, p2) -- line: 10
    -- upvalues: ButtonComponent (copy), src (copy), TweenService (copy), GameSound (copy), ClassSelectionColors (copy)
    local useEffect = p2.useEffect
    local v2 = p2.useMemo(function() -- line: 13
        -- upvalues: src (copy)
        return src.createRef()
    end, {})

    useEffect(function() -- line: 17
        -- upvalues: v2 (copy), TweenService (copy)
        local v3 = v2:getValue()

        if not v3 then
            return nil
        end

        local v4 = TweenService:Create(v3, TweenInfo.new(5, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, true), {
            Offset = Vector2.new(0, -0.5)
        })

        v4:Play()

        return function() -- line: 26
            -- upvalues: v4 (copy)
            return v4:Cancel()
        end
    end, {})

    return src.createElement(ButtonComponent, {
        Text = "",
        BorderSizePixel = 0,
        AnchorPoint = p1.AnchorPoint,
        Position = p1.Position,
        Size = p1.Size,
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        ClickSound = GameSound.UI_CLICK_2,
        CornerRadius = UDim.new(0, 10),
        OnClick = p1.OnClick
    }, {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 12),
            PaddingBottom = UDim.new(0, 12)
        }),
        src.createElement("UIGradient", {
            [src.Ref] = v2,
            Rotation = 90,
            Color = ColorSequence.new(ClassSelectionColors.CONFIRM, ClassSelectionColors.CONFIRM_LIGHT)
        }),
        src.createElement("UIStroke", {
            Thickness = 2,
            Color = ClassSelectionColors.CONFIRM_STROKE,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        }, {
            src.createElement("UIGradient", {
                Rotation = -90,
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0),
                    NumberSequenceKeypoint.new(1, 1)
                })
            })
        }),
        Label = src.createElement("TextLabel", {
            ZIndex = 2,
            BackgroundTransparency = 1,
            TextScaled = true,
            Size = UDim2.fromScale(1, 1),
            Text = p1.Text,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextColor3 = Color3.fromRGB(255, 255, 255)
        })
    })
end

return {
    HalloweenClassConfirmButton = src2.new(src)(v1)
}
