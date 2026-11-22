-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local HalloweenStageConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2024-event", "halloween-stage-config").HalloweenStageConfig
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local v1 = Color3.fromRGB(235, 45, 45)
local v2 = TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
local v3 = TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.In)

local function v4(p1, p2) -- line: 16
    -- upvalues: AudioManager (copy), src (copy), TweenService (copy), HalloweenStageConfig (copy), GameSound (copy), v1 (copy), v2 (copy), v3 (copy)
    local useEffect, useMemo, useState = p2.useEffect, p2.useMemo, p2.useState
    local v5 = useMemo(function() -- line: 20
        -- upvalues: src (copy)
        return src.createRef()
    end, {})
    local v6 = useMemo(function() -- line: 23
        -- upvalues: src (copy)
        return src.createRef()
    end, {})
    local v7 = useMemo(function() -- line: 26
        -- upvalues: src (copy)
        return src.createRef()
    end, {})
    local STAGE1_GUARD_ALERTED_ATTRIBUTE = HalloweenStageConfig.STAGE1_GUARD_ALERTED_ATTRIBUTE
    local v8, v9 = useState(p1.Guard:GetAttribute(STAGE1_GUARD_ALERTED_ATTRIBUTE) == true)

    useEffect(function() -- line: 32
        -- upvalues: p1 (copy), STAGE1_GUARD_ALERTED_ATTRIBUTE (copy), v9 (copy)
        local connection = p1.Guard:GetAttributeChangedSignal(STAGE1_GUARD_ALERTED_ATTRIBUTE):Connect(function() -- line: 33
            -- upvalues: p1 (copy), STAGE1_GUARD_ALERTED_ATTRIBUTE (copy), v9 (copy)
            v9(p1.Guard:GetAttribute(STAGE1_GUARD_ALERTED_ATTRIBUTE) == true)
        end)

        return function() -- line: 36
            -- upvalues: connection (copy)
            return connection:Disconnect()
        end
    end, {})
    useEffect(function() -- line: 41
        -- upvalues: p1 (copy), v5 (copy), v6 (copy), v7 (copy), v8 (copy), AudioManager (copy), TweenService (copy), GameSound (copy), v2 (copy), v3 (copy)
        local v10 = v5:getValue()
        local v11 = v6:getValue()
        local v12 = v7:getValue()

        if not (v10 and v11 and v12) then
            return nil
        end

        local v13 = if v8 then v2 else v3

        if v8 then
            v12.Rotation = -25
            AudioManager:playAudio(GameSound.DETECTED_1, {
                rollOffMaxDistance = 150,
                position = p1.Guard:GetPivot().Position
            })
        end

        local t3 = {
            TweenService:Create(v11, v13, {
                Scale = v8 and 1 or 0
            }),
            TweenService:Create(v12, v13, {
                Rotation = 0
            }),
            TweenService:Create(v10, v13, {
                StudsOffset = if v8 then Vector3.new(0, 4.5, 0) else Vector3.new(0, 3.5, 0)
            })
        }

        local function v16(p3) -- line: 63
            return p3:Play()
        end

        for v17, v18 in t3 do
            local _ = v17 - 1

            v18:Play()
        end

        return function() -- line: 69
            -- upvalues: t3 (copy)
            local function v19(p4) -- line: 70
                return p4:Cancel()
            end

            for v20, v21 in t3 do
                local _ = v20 - 1

                v21:Cancel()
            end

            return nil
        end
    end, { v8 })

    return src.createElement("BillboardGui", {
        [src.Ref] = v5,
        Size = UDim2.fromOffset(60, 60),
        StudsOffset = Vector3.new(0, 3.5, 0),
        MaxDistance = 150,
        LightInfluence = 0
    }, {
        src.createElement("TextLabel", {
            [src.Ref] = v7,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            Text = "!",
            Font = Enum.Font.LuckiestGuy,
            TextColor3 = v1,
            TextScaled = true
        }, {
            src.createElement("UIScale", {
                [src.Ref] = v6,
                Scale = 0
            }),
            src.createElement("UIStroke", {
                Thickness = 3,
                Color = Color3.fromRGB(0, 0, 0)
            })
        })
    })
end

return {
    HalloweenGuardAlertMarker = src2.new(src)(v4)
}
