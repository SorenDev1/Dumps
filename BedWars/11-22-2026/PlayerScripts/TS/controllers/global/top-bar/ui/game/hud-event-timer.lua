-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Countdown, DeviceUtil, Empty = out.ColorUtil, out.Countdown, out.DeviceUtil, out.Empty
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local TopBarCard = RuntimeLib.import(script, script.Parent.Parent, "top-bar-card").TopBarCard
local TopBarTheme = RuntimeLib.import(script, script.Parent.Parent, "top-bar-theme").TopBarTheme

local function v2(p1, p2) -- line: 17
    -- upvalues: ColorUtil (copy), Countdown (copy), DeviceUtil (copy), Empty (copy), v1 (copy), Maid (copy), src (copy), Workspace (copy), MatchState (copy), TopBarCard (copy), TopBarTheme (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v3, v4 = useState({})
    local v5 = useState(Maid.new())
    local v6

    useEffect(function() -- line: 26
        -- upvalues: p1 (copy), v5 (copy), v6 (ref), MatchState (copy)
        if p1.MatchStartTime == nil then
            return nil
        end

        if p1.MatchState == MatchState.POST then
            v5:DoCleaning()

            return nil
        end

        if p1.MatchState ~= MatchState.RUNNING then
            return nil
        end

        local v7 = true

        task.spawn(function() -- line: 39
            -- upvalues: v7 (ref), v6 (ref)
            while v7 do
                v6()
                task.wait(0.5)
            end
        end)
        v5:GiveTask(function() -- line: 45
            -- upvalues: v7 (ref)
            v7 = false
        end)

        return function() -- line: 48
            -- upvalues: v7 (ref)
            v7 = false
        end
    end, {
        p1.MatchState,
        p1.MatchStartTime,
        p1.MatchEvents
    })

    v6 = function() -- line: 53
        -- upvalues: p1 (copy), v3 (copy), v4 (copy), ColorUtil (copy), DeviceUtil (copy), Workspace (copy)
        if DeviceUtil.isHoarceKat() then
            return nil
        end

        local ServerTimeNow = Workspace:GetServerTimeNow()
        local t1 = {}

        for v8, v9 in v3 do
            t1[v8] = v9
        end

        local MatchEvents = p1.MatchEvents

        local function v10(p3, p4) -- line: 64
            -- upvalues: ServerTimeNow (copy), t1 (copy), v4 (copy), ColorUtil (copy)
            local v11 = p3.time - ServerTimeNow

            if (p3.isOnTopHud.permanentDisplay or v11 < 60) and v11 >= 0 then
                p3.isOnTopHud.shouldDisplay = true
                t1[p4] = true

                if v11 < 10 then
                    p3.textColor = Color3.fromRGB(255, 0, 0)
                elseif v11 < 30 then
                    p3.textColor = Color3.fromRGB(255, 204, 0)
                else
                    p3.textColor = ColorUtil.WHITE
                end
            else
                p3.isOnTopHud.shouldDisplay = false
                t1[p4] = false
            end

            if math.floor(v11) ~= 9 and math.floor(v11) ~= 29 then
                return
            end

            t1[p4] = false
            v4(t1)
            t1[p4] = true
        end

        for v12, v13 in MatchEvents do
            v10(v13, v12, MatchEvents)
        end

        v4(t1)
    end

    local v14 = not DeviceUtil.isSmallScreen() and not DeviceUtil.isHoarceKat()

    if v14 then
        local v15 = v1.values(p1.MatchEvents)

        local function v16(p5) -- line: 96
            -- upvalues: p1 (copy), v3 (copy), Countdown (copy), Empty (copy), src (copy), TopBarCard (copy), TopBarTheme (copy)
            local v17 = v3[p5.id]

            if v17 then
                v17 = p5.isOnTopHud.shouldDisplay
                v17 = v17 and src.createElement(TopBarCard, {
                    LayoutOrder = p1.LayoutOrder,
                    Size = UDim2.fromOffset(120, TopBarTheme.height),
                    AutomaticSize = Enum.AutomaticSize.None
                }, {
                    src.createElement("ImageLabel", {
                        ScaleType = "Fit",
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        Size = UDim2.fromOffset(24, 24),
                        Image = p5.image
                    }),
                    src.createElement(Empty, {
                        AutomaticSize = "X",
                        LayoutOrder = 1,
                        Size = UDim2.new(0.5, 0, 1, 0)
                    }, {
                        src.createElement("UIListLayout", {
                            FillDirection = "Vertical",
                            SortOrder = "LayoutOrder",
                            VerticalAlignment = "Center",
                            HorizontalAlignment = "Left",
                            Padding = UDim.new(0, 0)
                        }),
                        Title = src.createElement("TextLabel", {
                            AutomaticSize = "X",
                            TextScaled = false,
                            RichText = false,
                            TextXAlignment = "Left",
                            BackgroundTransparency = 1,
                            TextTransparency = 0.3,
                            LayoutOrder = 2,
                            TextSize = 9,
                            Size = UDim2.fromOffset(0, 10),
                            Text = p5.name,
                            TextColor3 = Color3.fromRGB(255, 212, 13),
                            FontFace = TopBarTheme.fontFace
                        }),
                        src.createElement(Countdown, {
                            EndTime = p5.time,
                            CountdownConfig = {
                                days = false,
                                hours = false
                            },
                            TextLabel = {
                                BackgroundTransparency = 1,
                                BorderSizePixel = 0,
                                TextSize = 16,
                                RichText = true,
                                LayoutOrder = 3,
                                TextScaled = false,
                                Size = UDim2.fromOffset(0, 18),
                                TextTransparency = p5.textTransparency,
                                AutomaticSize = Enum.AutomaticSize.X,
                                FontFace = TopBarTheme.fontFace,
                                TextXAlignment = Enum.TextXAlignment.Left,
                                TextColor3 = p5.textColor
                            }
                        }, {
                            src.createElement("UIStroke", {
                                Thickness = 2,
                                Color = Color3.fromRGB(0, 0, 0)
                            })
                        })
                    })
                })
            end

            return v17
        end

        local v20 = table.create(#v15)

        for v21, v22 in v15 do
            v20[v21] = v16(v22, v21 - 1, v15)
        end

        local t7 = {}
        local v23 = #t7

        for v24, v25 in v20 do
            t7[v23 + v24] = v25
        end

        v14 = src.createFragment(t7)
    end

    local t8 = {}
    local v26 = #t8

    if v14 then
        t8[v26 + 1] = v14
    end

    return src.createFragment(t8)
end

local v27 = src2.new(src)(v2)

return {
    HudEventTimer = src3.connect(function(p6, p7) -- line: 185
        local t9 = {}

        for v28, v29 in p7 do
            t9[v28] = v29
        end

        t9.MatchEvents = p6.Game.matchEvents
        t9.MatchState = p6.Game.matchState
        t9.MatchStartTime = p6.Game.startTime

        return t9
    end)(v27)
}
