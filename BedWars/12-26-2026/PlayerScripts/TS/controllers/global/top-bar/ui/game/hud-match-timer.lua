-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local TimerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "timer-util").TimerUtil
local TopBarCard = RuntimeLib.import(script, script.Parent.Parent, "top-bar-card").TopBarCard
local TopBarTheme = RuntimeLib.import(script, script.Parent.Parent, "top-bar-theme").TopBarTheme

local function v1(p1, p2) -- line: 14
    -- upvalues: ColorUtil (copy), Maid (copy), src (copy), Workspace (copy), BedwarsImageId (copy), MatchState (copy), TimerUtil (copy), TopBarCard (copy), TopBarTheme (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState("00:00")
    local v4 = useState(Maid.new())

    useEffect(function() -- line: 20
        -- upvalues: p1 (copy), v3 (copy), v4 (copy), Workspace (copy), MatchState (copy), TimerUtil (copy)
        if p1.MatchStartTime == nil then
            return nil
        end

        if p1.MatchState == MatchState.POST then
            v4:DoCleaning()

            return nil
        end

        if p1.MatchState ~= MatchState.RUNNING then
            return nil
        end

        local v5 = true
        local v6

        v6 = function() -- line: 33
            -- upvalues: v6 (ref), v5 (ref), p1 (copy), v3 (copy), Workspace (copy), TimerUtil (copy)
            task.delay(1, function() -- line: 34
                -- upvalues: v6 (ref), v5 (ref), p1 (copy), v3 (copy), Workspace (copy), TimerUtil (copy)
                if not v5 then
                    return nil
                end

                local v7 = Workspace:GetServerTimeNow() - p1.MatchStartTime

                v3(TimerUtil.getTimeString(v7))
                v6()
            end)
        end

        v6()
        v4:GiveTask(function() -- line: 44
            -- upvalues: v5 (ref)
            v5 = false
        end)

        return function() -- line: 47
            -- upvalues: v5 (ref)
            v5 = false
        end
    end, {
        p1.MatchState,
        p1.MatchStartTime
    })

    return src.createElement(TopBarCard, {
        LayoutOrder = p1.LayoutOrder,
        Inline = p1.Inline
    }, {
        src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Image = BedwarsImageId.HUD_TIMER_ICON,
            Size = UDim2.fromOffset(20, 20),
            ImageColor3 = Color3.fromRGB(0, 209, 255)
        }),
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            TextSize = 16,
            Text = v2,
            Size = UDim2.fromOffset(56, 20),
            AutomaticSize = Enum.AutomaticSize.None,
            FontFace = TopBarTheme.fontFace,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextColor3 = ColorUtil.WHITE
        })
    })
end

local v8 = src2.new(src)(v1)

return {
    HudMatchTimer = src3.connect(function(p3, p4) -- line: 76
        local t1 = {}

        for v9, v10 in p4 do
            t1[v9] = v10
        end

        t1.MatchState = p3.Game.matchState
        t1.MatchStartTime = p3.Game.startTime

        return t1
    end)(v8)
}
