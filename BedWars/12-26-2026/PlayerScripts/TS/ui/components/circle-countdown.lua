-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Padding = out.ColorUtil, out.Padding
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local CountdownComponent = RuntimeLib.import(script, script.Parent.Parent.Parent, "controllers", "lobby", "clan", "ui", "profile", "shop-tab", "countdown-component").CountdownComponent

local function v1(p1, p2) -- line: 11
    -- upvalues: ColorUtil (copy), Padding (copy), Maid (copy), src (copy), RunService (copy), CountdownComponent (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v2 = src.createRef()
    local FrameProps = p1.FrameProps

    if FrameProps ~= nil then
        FrameProps = FrameProps.ZIndex
    end

    useEffect(function() -- line: 20
        -- upvalues: v2 (copy), Maid (copy), RunService (copy)
        local v3 = true
        local v4 = v2:getValue()
        local v5 = Maid.new()

        if not v4 then
            return nil
        end

        v5:GiveTask(RunService.Heartbeat:Connect(function(p3) -- line: 28
            -- upvalues: v4 (copy)
            v4.Rotation = (v4.Rotation + 360 * p3) % 360
        end))

        return function() -- line: 32
            -- upvalues: v3 (ref), v5 (copy)
            v5:DoCleaning()
            v3 = false
        end
    end, {})

    local t1 = {
        BackgroundTransparency = 0.3,
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 1),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        BackgroundColor3 = ColorUtil.BLACK
    }
    local FrameProps2 = p1.FrameProps

    if FrameProps2 then
        for v6, v7 in FrameProps2 do
            t1[v6] = v7
        end
    end

    t1.ZIndex = FrameProps

    local t2 = {
        src.createElement("UIStroke", {
            Thickness = 2,
            Color = ColorUtil.WHITE
        }, {
            src.createElement("UIGradient", {
                Rotation = 90,
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0),
                    NumberSequenceKeypoint.new(0.3, 1),
                    NumberSequenceKeypoint.new(1, 1)
                }),
                [src.Ref] = v2
            })
        }),
        src.createElement(Padding, {
            Padding = UDim.new(0.1, 0)
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(1, 0)
        })
    }
    local v8 = #t2
    local t3 = {
        MaxTextSize = 70,
        TextXAlignment = "Center",
        TextScaled = true,
        EndTime = p1.EndTime,
        CountdownOptions = {
            days = false,
            hours = false,
            minutes = false,
            seconds = true
        },
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromScale(0.75, 0.55),
        ZIndex = FrameProps,
        EnableCountdownSounds = not p1.DisableSounds,
        OnlyPlaySoundLastNSec = p1.OnlyPlaySoundLastNSec,
        PlayCustomSoundAtTime = p1.PlayCustomSoundAtTime
    }

    t2[v8 + 1] = src.createElement(CountdownComponent, t3)

    return src.createFragment({
        FirstDropTimeCountdown = src.createElement("Frame", t1, t2)
    })
end

return {
    CircleCountdownComponent = v1,
    CircleCountdown = src2.new(src)(v1)
}
