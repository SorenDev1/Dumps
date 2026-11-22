-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Countdown, DeviceUtil, Padding = out.ColorUtil, out.Countdown, out.DeviceUtil, out.Padding
local AudioManager = out.AudioManager
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound

local function v1(p1, p2) -- line: 15
    -- upvalues: ColorUtil (copy), Countdown (copy), DeviceUtil (copy), Padding (copy), AudioManager (copy), Maid (copy), src (copy), RunService (copy), GameSound (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v2 = src.createRef()
    local FrameProps = p1.FrameProps

    if FrameProps ~= nil then
        FrameProps = FrameProps.ZIndex
    end

    local v3 = DeviceUtil.isMobileControls()
    local AnnouncementText = p1.AnnouncementText

    if AnnouncementText == "" or not AnnouncementText then
        AnnouncementText = ""
    end

    useEffect(function() -- line: 29
        -- upvalues: p1 (copy), v2 (copy), AudioManager (copy), Maid (copy), RunService (copy), GameSound (copy)
        local v4 = true
        local v5 = v2:getValue()
        local v6 = Maid.new()

        if not v5 then
            return nil
        end

        v6:GiveTask(RunService.Heartbeat:Connect(function(p3) -- line: 37
            -- upvalues: v5 (copy)
            v5.Rotation = (v5.Rotation + 360 * p3) % 360
        end))

        if not p1.DisableSounds then
            task.spawn(function() -- line: 43
                -- upvalues: v4 (ref), AudioManager (copy), GameSound (copy)
                while v4 do
                    AudioManager:playAudio(GameSound.COUNTDOWN_TICK)
                    task.wait(1)
                end
            end)
        end

        return function() -- line: 50
            -- upvalues: v4 (ref), v6 (copy)
            v6:DoCleaning()
            v4 = false
        end
    end, {})

    local t1 = {
        DisplayOrder = 20,
        IgnoreGuiInset = true,
        ResetOnSpawn = false
    }
    local t2 = {
        BridgeDuelRoundAnnouncementFrame = src.createElement("Frame", {
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            Size = UDim2.fromScale(0.2, 0.08),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = if v3 then UDim2.fromScale(0.5, 0.22) else UDim2.fromScale(0.5, 0.125),
            BackgroundColor3 = ColorUtil.BLACK,
            ZIndex = FrameProps
        }, {
            TouchdownScoredText = src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                TextScaled = true,
                TextStrokeTransparency = 0,
                TextWrapped = true,
                Text = AnnouncementText,
                Size = UDim2.fromScale(1, 0.8),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Font = Enum.Font.GothamBold,
                TextColor3 = Color3.fromRGB(245, 245, 220),
                TextStrokeColor3 = Color3.fromRGB(0, 0, 0),
                TextXAlignment = Enum.TextXAlignment.Center,
                TextYAlignment = Enum.TextYAlignment.Center
            })
        })
    }
    local _ = #t2
    local t4 = {
        BackgroundTransparency = 0.3,
        LayoutOrder = 2,
        Size = UDim2.fromScale(0.08, 0.06),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = if v3 then UDim2.fromScale(0.5, 0.27) else UDim2.fromScale(0.5, 0.2),
        BackgroundColor3 = ColorUtil.BLACK
    }
    local FrameProps2 = p1.FrameProps

    if FrameProps2 then
        for v7, v8 in FrameProps2 do
            t4[v7] = v8
        end
    end

    t4.ZIndex = FrameProps
    t2.BridgeDuelRoundCountdownGuiFrame = src.createElement("Frame", t4, {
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
        }),
        src.createElement(Countdown, {
            DisableHideOnComplete = true,
            OnCompleteText = "DUEL!",
            EndTime = p1.EndTime,
            CountdownConfig = {
                days = false,
                hours = false,
                minutes = false
            },
            TextLabel = {
                ZIndex = FrameProps
            }
        })
    })

    return src.createFragment({
        BridgeDuelRoundCountdownScreenGui = src.createElement("ScreenGui", t1, t2)
    })
end

local v9 = src2.new(src)(v1)

return {
    BridgeDuelRoundCountdownGui = src3.connect(function(_, p5) -- line: 140
        local t5 = {}

        for v10, v11 in p5 do
            t5[v10] = v11
        end

        return t5
    end)(v9)
}
