-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnnouncementUtil, ColorUtil, Countdown, Empty = out.AnnouncementUtil, out.ColorUtil, out.Countdown, out.Empty
local Padding, AudioManager, UIUtil = out.Padding, out.AudioManager, out.UIUtil
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound

local function v1(p1, p2) -- line: 17
    -- upvalues: Flamework (copy), AnnouncementUtil (copy), ColorUtil (copy), Countdown (copy), Empty (copy), Padding (copy), AudioManager (copy), UIUtil (copy), Maid (copy), src (copy), RunService (copy), GameSound (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v2 = src.createRef()
    local v3 = src.createRef()

    useEffect(function() -- line: 22
        -- upvalues: p1 (copy), v2 (copy), v3 (copy), Flamework (copy), AnnouncementUtil (copy), AudioManager (copy), UIUtil (copy), Maid (copy), RunService (copy), GameSound (copy)
        local v4 = true
        local v5 = v2:getValue()
        local v6 = v3:getValue()
        local v7 = Maid.new()

        if not (v5 and v6) then
            return nil
        end

        v7:GiveTask(RunService.Heartbeat:Connect(function(p3) -- line: 31
            -- upvalues: v6 (copy)
            v6.Rotation = (v6.Rotation + 360 * p3) % 360
        end))
        task.spawn(function() -- line: 36
            -- upvalues: v4 (ref), AudioManager (copy), GameSound (copy)
            while v4 do
                AudioManager:playAudio(GameSound.COUNTDOWN_TICK)
                task.wait(1)
            end
        end)

        local duration = p1.Announcement.duration

        if duration == nil then
            duration = AnnouncementUtil.DEFAULT_DURATION
        end

        task.delay(duration - 0.3, function() -- line: 47
            -- upvalues: v5 (copy), UIUtil (copy)
            UIUtil:setContainerTransparency(v5, 1, {
                onSetTweenInfo = TweenInfo.new(0.3, Enum.EasingStyle.Exponential)
            })
        end)
        task.delay(duration, function() -- line: 52
            -- upvalues: v4 (ref), p1 (copy), Flamework (copy), AudioManager (copy), GameSound (copy)
            v4 = false
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/announcement/announcement-controller@AnnouncementController"):endAnnouncement(p1.Announcement.important)
            AudioManager:playAudio(GameSound.COUNTDOWN_GAMESTART)
        end)

        return function() -- line: 57
            -- upvalues: v4 (ref), v7 (copy)
            v7:DoCleaning()
            v4 = false
        end
    end, {})

    local t1 = {
        ResetOnSpawn = false
    }
    local t2 = {}
    local v8 = #t2
    local t3 = {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromScale(0.3, 0.175),
        Position = p1.Announcement.position or UDim2.fromScale(0.5, 0.5),
        [src.Ref] = v2
    }
    local t4 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Center",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.025, 0)
        })
    }
    local v9 = #t4
    local v10 = p1.Announcement.message ~= "" and src.createFragment({
        Message = src.createElement("TextLabel", {
            TextScaled = true,
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Text = string.upper(p1.Announcement.message),
            Size = UDim2.fromScale(1, 0.4),
            TextColor3 = ColorUtil.WHITE,
            Font = Enum.Font.GothamBlack
        }, {
            src.createElement("UIStroke", {
                Thickness = 1
            })
        })
    })

    if v10 then
        t4[v9 + 1] = v10
    end

    local _ = #t4

    t4.FirstDropTimeCountdown = src.createElement("Frame", {
        BackgroundTransparency = 0.3,
        LayoutOrder = 2,
        Size = UDim2.fromScale(0.3, 0.6),
        BackgroundColor3 = ColorUtil.BLACK
    }, {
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
                [src.Ref] = v3
            })
        }),
        src.createElement(Padding, {
            Padding = UDim.new(0.1, 0)
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(1, 0)
        }),
        src.createElement(Countdown, {
            EndTime = p1.Announcement.endTime,
            CountdownConfig = {
                days = false,
                hours = false,
                minutes = false
            }
        })
    })
    t2[v8 + 1] = src.createElement(Empty, t3, t4)

    return src.createElement("ScreenGui", t1, t2)
end

return {
    CircleCountdownAnnouncementComponent = v1,
    CircleCountdownAnnouncement = src2.new(src)(v1)
}
