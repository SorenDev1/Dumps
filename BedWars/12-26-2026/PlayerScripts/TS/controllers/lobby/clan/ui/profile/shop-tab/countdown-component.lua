-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, ColorUtil, AudioManager, StringUtil = out.AudioCategory, out.ColorUtil, out.AudioManager, out.StringUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local RunService, Workspace = services.RunService, services.Workspace
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local t1 = {
    GameSound.COUNTDOWN_TICK_5,
    GameSound.COUNTDOWN_TICK_4,
    GameSound.COUNTDOWN_TICK_3,
    GameSound.COUNTDOWN_TICK_2,
    GameSound.COUNTDOWN_TICK_1
}

local function v1(p1, p2) -- line: 15
    -- upvalues: AudioCategory (copy), ColorUtil (copy), AudioManager (copy), StringUtil (copy), src (copy), RunService (copy), Workspace (copy), GameSound (copy), t1 (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState("00:00:00:00")

    useEffect(function() -- line: 19
        -- upvalues: p1 (copy), v3 (copy), AudioCategory (copy), AudioManager (copy), StringUtil (copy), RunService (copy), Workspace (copy), GameSound (copy), t1 (copy)
        local function v4() -- line: 20
            -- upvalues: p1 (copy), StringUtil (copy), Workspace (copy)
            local v6 = math.max(0, p1.EndTime - Workspace:GetServerTimeNow())
            local v7 = p1.CountdownOptions or {
                days = true,
                hours = true,
                seperator = " : "
            }

            return StringUtil.formatCountdownTime(v6, v7)
        end

        local v8 = p1.EndTime - Workspace:GetServerTimeNow()
        local n1 = 0
        local v9 = false
        local v10
        local n2 = 0
        local v11 = ""
        local n3 = 0
        local connection = RunService.Heartbeat:Connect(function(p3) -- line: 39
            -- upvalues: v4 (copy), v8 (copy), n1 (ref), v9 (ref), v10 (ref), n2 (ref), v11 (ref), n3 (ref), p1 (copy), v3 (copy), AudioCategory (copy), AudioManager (copy), GameSound (copy), t1 (copy)
            n1 += p3
            n2 += p3

            if n3 < 0.2 then
                n3 += p3

                return nil
            end

            n3 = 0

            local v12 = v4()

            if p1.EnableCountdownSounds and v12 ~= v11 then
                local v13 = math.round(v8 - n1)
                local OnlyPlaySoundLastNSec = p1.OnlyPlaySoundLastNSec

                if OnlyPlaySoundLastNSec == 0 or OnlyPlaySoundLastNSec ~= OnlyPlaySoundLastNSec or not OnlyPlaySoundLastNSec or v13 <= p1.OnlyPlaySoundLastNSec then
                    local PlayCustomSoundAtTime = p1.PlayCustomSoundAtTime

                    if PlayCustomSoundAtTime ~= nil then
                        PlayCustomSoundAtTime = PlayCustomSoundAtTime.timeLeftSec
                    end

                    local v16 = PlayCustomSoundAtTime ~= nil

                    if v16 then
                        local PlayCustomSoundAtTime = p1.PlayCustomSoundAtTime

                        if PlayCustomSoundAtTime ~= nil then
                            PlayCustomSoundAtTime = PlayCustomSoundAtTime.timeLeftSec
                        end

                        v16 = v13 <= PlayCustomSoundAtTime and not v9
                    end

                    if v16 then
                        v10 = AudioManager:playAudio(p1.PlayCustomSoundAtTime.sound, {
                            category = AudioCategory.UI
                        })
                        v9 = true
                    else
                        AudioManager:playAudio(if v13 <= 5 then t1[math.max(v13 - 1, 0) + 1] else GameSound.COUNTDOWN_TICK, {
                            category = AudioCategory.UI
                        })
                    end
                end

                v11 = v12
            end

            v3(v12)
        end)

        return function() -- line: 87
            -- upvalues: v10 (ref), connection (copy)
            connection:Disconnect()

            local v19 = v10

            if v19 ~= nil then
                v19:Destroy()
            end
        end
    end, { p1.EndTime })

    local t2 = {}

    for v20, v21 in p1 do
        t2[v20] = v21
    end

    t2.EndTime = nil
    t2.PreText = nil
    t2.CountdownOptions = nil
    t2.MaxTextSize = nil
    t2.EnableCountdownSounds = nil
    t2.OnlyPlaySoundLastNSec = nil
    t2.PlayCustomSoundAtTime = nil
    t2[src.Children] = nil

    local t3 = {
        AutomaticSize = "Y",
        SizeConstraint = "RelativeXX",
        Size = UDim2.fromScale(1, 0)
    }
    local PreText = p1.PreText

    t3.Text = (if PreText == "" or not PreText then "" else p1.PreText) .. "<b>" .. v2 .. "</b>"
    t3.TextScaled = true
    t3.RichText = true
    t3.Font = "Roboto"
    t3.TextColor3 = ColorUtil.WHITE
    t3.TextXAlignment = "Left"
    t3.TextYAlignment = "Center"
    t3.BackgroundTransparency = 1
    t3.LayoutOrder = 2

    for v22, v23 in t2 do
        t3[v22] = v23
    end

    local t4 = {}
    local v24 = #t4
    local MaxTextSize = p1.MaxTextSize

    if MaxTextSize == nil then
        MaxTextSize = 18
    end

    local t5 = {
        MaxTextSize = MaxTextSize
    }

    t4[v24 + 1] = src.createElement("UITextSizeConstraint", t5)

    local v25 = p1[src.Children]

    if v25 then
        for v26, v27 in v25 do
            if type(v26) == "number" then
                t4[v24 + 1 + v26] = v27
            else
                t4[v26] = v27
            end
        end
    end

    return src.createFragment({
        RotationTimer = src.createElement("TextLabel", t3, t4)
    })
end

return {
    CountdownComponent = src2.new(src)(v1)
}
