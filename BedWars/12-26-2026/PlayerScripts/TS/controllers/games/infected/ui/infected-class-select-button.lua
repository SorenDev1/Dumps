-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, ShineEffect, ShineEffectVariation = out.ColorUtil, out.DeviceUtil, out.ShineEffect, out.ShineEffectVariation
local AudioManager = out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound

local function v1(p1, p2) -- line: 14
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), ShineEffect (copy), ShineEffectVariation (copy), AudioManager (copy), src (copy), Players (copy), default (copy), GameSound (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(false)
    local v4, v5 = useState(false)

    local function v6(p3) -- line: 19
        -- upvalues: default (copy)
        default.Client:Get("InfectedSelectVariant"):SendToServer({
            variantType = p3
        })
    end

    useEffect(function() -- line: 24
        -- upvalues: p1 (copy), v3 (copy), DeviceUtil (copy), Players (copy)
        if DeviceUtil.isHoarceKat() then
            return nil
        end

        if Players.LocalPlayer:GetAttribute("InfectedVariantType") == p1.VariantType then
            v3(true)
        else
            v3(false)
        end

        local connection = Players.LocalPlayer:GetAttributeChangedSignal("InfectedVariantType"):Connect(function() -- line: 37
            -- upvalues: p1 (copy), v3 (copy), Players (copy)
            if Players.LocalPlayer:GetAttribute("InfectedVariantType") == p1.VariantType then
                v3(true)
            else
                v3(false)
            end
        end)

        return function() -- line: 40
            -- upvalues: connection (copy)
            return connection:Disconnect()
        end
    end, {})

    local t1 = {
        Size = UDim2.fromScale(0.2, 0.85),
        BackgroundColor3 = if v4 then ColorUtil.WHITE else ColorUtil.BLACK,
        BackgroundTransparency = 0.7,
        LayoutOrder = p1.LayoutOrder,
        [src.Event.Activated] = function() -- line: 49
            -- upvalues: p1 (copy), v2 (copy), AudioManager (copy), default (copy), GameSound (copy)
            if v2 then
                return nil
            end

            local VariantType = p1.VariantType

            default.Client:Get("InfectedSelectVariant"):SendToServer({
                variantType = VariantType
            })
            AudioManager:playAudio(GameSound.UI_CLICK_2)
        end,
        [src.Event.MouseEnter] = function() -- line: 56
            -- upvalues: v5 (copy), AudioManager (copy), GameSound (copy)
            v5(true)
            AudioManager:playAudio(GameSound.UI_HOVER)
        end,
        [src.Event.MouseLeave] = function() -- line: 60
            -- upvalues: v5 (copy)
            v5(false)
        end
    }
    local t2 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.1, 0)
        })
    }
    local v7 = #t2
    local v8 = not v2 and src.createElement(ShineEffect, {
        OnHover = true,
        ZIndex = 100,
        Variation = ShineEffectVariation.solid
    })

    if v8 then
        t2[v7 + 1] = v8
    end

    local v9 = #t2
    local v10 = v2 and src.createFragment({
        Overlay = src.createElement("Frame", {
            BackgroundTransparency = 0.3,
            BorderSizePixel = 0,
            ZIndex = 11,
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = ColorUtil.BLACK
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.1, 0)
            }),
            VariantName = src.createElement("TextLabel", {
                Text = "EQUIPPED",
                TextScaled = true,
                TextStrokeTransparency = 1,
                TextYAlignment = "Center",
                BackgroundTransparency = 1,
                ZIndex = 12,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromScale(0.8, 0.15),
                FontFace = Font.fromName("GothamBold", Enum.FontWeight.Bold),
                TextColor3 = ColorUtil.WHITE
            })
        })
    })

    if v10 then
        t2[v9 + 1] = v10
    end

    local _ = #t2

    t2.VariantRender = src.createElement("ImageLabel", {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        ScaleType = Enum.ScaleType.Fit,
        Image = p1.Metadata.image
    })
    t2.VariantName = src.createElement("TextLabel", {
        TextScaled = true,
        TextStrokeTransparency = 1,
        TextYAlignment = "Center",
        BackgroundTransparency = 1,
        ZIndex = 10,
        Text = string.upper(p1.VariantType),
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.fromScale(0.5, 0.9),
        Size = UDim2.fromScale(0.8, 0.15),
        FontFace = Font.fromName("GothamBold", Enum.FontWeight.Bold),
        TextColor3 = ColorUtil.WHITE
    }, {
        src.createElement("UIStroke", {
            Color = ColorUtil.BLACK
        })
    })

    return src.createFragment({
        SelectBanner = src.createElement("ImageButton", t1, t2)
    })
end

return {
    InfectedClassSelectButton = src2.new(src)(v1)
}
