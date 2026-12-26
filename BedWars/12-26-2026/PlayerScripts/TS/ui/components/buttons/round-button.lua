-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty, AudioManager = out.ColorUtil, out.Empty, out.AudioManager
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound

local function v1(p1, p2) -- line: 12
    -- upvalues: ColorUtil (copy), Empty (copy), AudioManager (copy), Maid (copy), src (copy), TweenService (copy), GameSound (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(false)
    local v4 = src.createRef()
    local v5 = src.createRef()

    useEffect(function() -- line: 18
        -- upvalues: p1 (copy), v3 (copy)
        if p1.Hovered then
            v3(p1.Hovered)
        end
    end, { p1.Hovered })
    useEffect(function() -- line: 23
        -- upvalues: v2 (copy), v4 (copy), v5 (copy), Maid (copy), TweenService (copy)
        local v6 = v4:getValue()
        local v7 = v5:getValue()

        if not (v6 and v7) then
            return nil
        end

        local v8 = Maid.new()
        local v10 = TweenService:Create(v6, TweenInfo.new(0.2, Enum.EasingStyle.Exponential, Enum.EasingDirection.InOut), {
            Size = UDim2.fromScale(v2 and 1.05 or 1, v2 and 1.05 or 1)
        })

        v10:Play()
        v8:GiveTask(function() -- line: 34
            -- upvalues: v10 (copy)
            v10:Cancel()
            v10:Destroy()
        end)

        local v12 = TweenService:Create(v7, TweenInfo.new(0.2, Enum.EasingStyle.Exponential, Enum.EasingDirection.InOut), {
            Transparency = v2 and 0 or 0.5
        })

        v12:Play()
        v8:GiveTask(function() -- line: 42
            -- upvalues: v12 (copy)
            v12:Cancel()
            v12:Destroy()
        end)

        return function() -- line: 46
            -- upvalues: v8 (copy)
            v8:DoCleaning()
        end
    end, { v2 })

    local t3 = {}

    for v13, v14 in p1 do
        t3[v13] = v14
    end

    t3.Image = nil
    t3.Hovered = nil
    t3.OnClick = nil
    t3.ImageButtonProps = nil
    t3[src.Children] = nil

    local t4 = {}

    for v15, v16 in t3 do
        t4[v15] = v16
    end

    t4.SizeConstraint = "RelativeYY"

    local t5 = {}
    local v17 = #t5
    local v18 = p1[src.Children]

    if v18 then
        for v19, v20 in v18 do
            if type(v19) == "number" then
                t5[v17 + v19] = v20
            else
                t5[v19] = v20
            end
        end
    end

    local v21 = #t5
    local t6 = {
        Size = UDim2.fromScale(1, 1),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        BackgroundColor3 = ColorUtil.BLACK,
        ImageTransparency = 1,
        Transparency = 0.5,
        BorderSizePixel = 0,
        LayoutOrder = 1,
        [src.Ref] = v4,
        [src.Event.MouseButton1Click] = p1.OnClick,
        [src.Event.MouseEnter] = function() -- line: 89
            -- upvalues: v3 (copy), AudioManager (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.UI_HOVER)
            v3(true)
        end,
        [src.Event.MouseLeave] = function() -- line: 93
            -- upvalues: v3 (copy)
            v3(false)
        end,
        ZIndex = t3.ZIndex
    }
    local ImageButtonProps = p1.ImageButtonProps

    if ImageButtonProps then
        for v22, v23 in ImageButtonProps do
            t6[v22] = v23
        end
    end

    t5[v21 + 1] = src.createElement("ImageButton", t6, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(1, 0)
        }),
        src.createElement("UIStroke", {
            Transparency = 0,
            Color = ColorUtil.WHITE,
            Thickness = 2,
            [src.Ref] = v5
        }, {
            src.createElement("UIGradient", {
                Rotation = -90,
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0),
                    NumberSequenceKeypoint.new(0.5, 1),
                    NumberSequenceKeypoint.new(1, 1)
                })
            })
        }),
        src.createElement("ImageLabel", {
            Transparency = 1,
            BorderSizePixel = 0,
            LayoutOrder = 0,
            Size = UDim2.fromScale(0.65, 0.65),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Image = p1.Image,
            ScaleType = Enum.ScaleType.Fit,
            ZIndex = t3.ZIndex
        })
    })

    return src.createElement(Empty, t4, t5)
end

return {
    RoundButton = src2.new(src)(v1)
}
