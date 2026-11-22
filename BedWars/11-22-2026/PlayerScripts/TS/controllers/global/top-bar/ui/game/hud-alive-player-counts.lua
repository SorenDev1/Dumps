-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local EntityDeathEventZap = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "network").EntityDeathEventZap
local QueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").QueueMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local GamePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "player-util").GamePlayerUtil
local TopBarCard = RuntimeLib.import(script, script.Parent.Parent, "top-bar-card").TopBarCard
local TopBarTheme = RuntimeLib.import(script, script.Parent.Parent, "top-bar-theme").TopBarTheme

local function v1(p1, p2) -- line: 15
    -- upvalues: RuntimeLib (copy), ColorUtil (copy), default (copy), src (copy), Players (copy), EntityDeathEventZap (copy), QueueMeta (copy), BedwarsImageId (copy), GamePlayerUtil (copy), TopBarCard (copy), TopBarTheme (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(0)
    local v4 = if p1.QueueType then QueueMeta[p1.QueueType] else nil

    local function v5(p3) -- line: 29
        local teams = p3.teams

        local function v6(p4, p5) -- line: 31
            return p4 + p5.maxPlayers
        end

        local n1 = 0

        for i = 1, #teams do
            local v8 = teams[i]
            local _ = i - 1

            n1 += v8.maxPlayers
        end

        return n1
    end

    useEffect(function() -- line: 44
        -- upvalues: v3 (copy), RuntimeLib (copy), default (copy), Players (copy), EntityDeathEventZap (copy), GamePlayerUtil (copy)
        local function v9(p6) -- line: 45
            -- upvalues: RuntimeLib (copy), Players (copy), GamePlayerUtil (copy)
            return RuntimeLib.Promise.retryWithDelay(function() -- line: 46
                -- upvalues: RuntimeLib (copy), Players (copy), GamePlayerUtil (copy)
                return RuntimeLib.Promise.new(function(p7, p8) -- line: 47
                    -- upvalues: Players (copy), GamePlayerUtil (copy)
                    local Players2 = Players:GetPlayers()

                    local function v10(p9) -- line: 50
                        -- upvalues: GamePlayerUtil (copy)
                        return GamePlayerUtil.getGamePlayer(p9):isReady()
                    end

                    local v11 = true

                    for v12, player in Players2 do
                        local _ = v12 - 1

                        if not GamePlayerUtil.getGamePlayer(player):isReady() then
                            v11 = false
                            break
                        end
                    end

                    if not v11 then
                        return p8()
                    end

                    local Players3 = Players:GetPlayers()

                    local function v13(p10) -- line: 67
                        -- upvalues: GamePlayerUtil (copy)
                        return GamePlayerUtil.getGamePlayer(p10):isInGame()
                    end

                    local t1 = {}
                    local n2 = 0

                    for v14, player in Players3 do
                        local _ = v14 - 1

                        if GamePlayerUtil.getGamePlayer(player):isInGame() == true then
                            n2 += 1
                            t1[n2] = player
                        end
                    end

                    return p7(#t1)
                end)
            end, p6, 3.5)
        end

        local function v15(p11) -- line: 85
            -- upvalues: v3 (copy), RuntimeLib (copy), default (copy), Players (copy), GamePlayerUtil (copy)
            RuntimeLib.Promise.retryWithDelay(function() -- line: 46
                -- upvalues: RuntimeLib (copy), Players (copy), GamePlayerUtil (copy)
                return RuntimeLib.Promise.new(function(p12, p13) -- line: 47
                    -- upvalues: Players (copy), GamePlayerUtil (copy)
                    local Players2 = Players:GetPlayers()

                    local function v16(p14) -- line: 50
                        -- upvalues: GamePlayerUtil (copy)
                        return GamePlayerUtil.getGamePlayer(p14):isReady()
                    end

                    local v17 = true

                    for v18, player in Players2 do
                        local _ = v18 - 1

                        if not GamePlayerUtil.getGamePlayer(player):isReady() then
                            v17 = false
                            break
                        end
                    end

                    if not v17 then
                        return p13()
                    end

                    local Players3 = Players:GetPlayers()

                    local function v19(p15) -- line: 67
                        -- upvalues: GamePlayerUtil (copy)
                        return GamePlayerUtil.getGamePlayer(p15):isInGame()
                    end

                    local t2 = {}
                    local n3 = 0

                    for v20, player in Players3 do
                        local _ = v20 - 1

                        if GamePlayerUtil.getGamePlayer(player):isInGame() == true then
                            n3 += 1
                            t2[n3] = player
                        end
                    end

                    return p12(#t2)
                end)
            end, p11, 3.5):andThen(function(p16) -- line: 86
                -- upvalues: v3 (copy)
                v3(p16)
            end):catch(function(_) -- line: 88
                -- upvalues: default (copy)
                return default.Info("Failed to update player alive count")
            end)
        end

        v15(3)

        local v21

        task.spawn(function() -- line: 96
            -- upvalues: v15 (copy), v21 (ref), Players (copy), EntityDeathEventZap (copy)
            v21 = EntityDeathEventZap.On(function(p18) -- line: 97
                -- upvalues: v15 (copy), Players (copy)
                if Players:GetPlayerFromCharacter(p18.entityInstance) and p18.finalKill then
                    v15(1)
                end
            end)
        end)

        local connection = Players.PlayerAdded:Connect(function(_) -- line: 104
            -- upvalues: v15 (copy)
            v15(1)
        end)
        local connection2 = Players.PlayerRemoving:Connect(function() -- line: 107
            -- upvalues: v15 (copy)
            v15(1)
        end)

        return function() -- line: 110
            -- upvalues: v21 (ref), connection (copy), connection2 (copy)
            local v22 = v21

            if v22 ~= nil then
                v22()
            end

            connection:Disconnect()
            connection2:Disconnect()
        end
    end, {})

    local t3 = {
        LayoutOrder = p1.LayoutOrder
    }
    local t4 = {
        src.createElement("ImageLabel", {
            ScaleType = "Fit",
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Image = BedwarsImageId.USERS_SOLID,
            Size = UDim2.new(0, 16, 0, 16)
        })
    }
    local v23 = #t4
    local t5 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.new(0, 0, 1, 0),
        AutomaticSize = Enum.AutomaticSize.X
    }
    local t6 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 8)
        })
    }
    local v24 = #t6

    v4 = v4 and src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        TextSize = 16,
        Text = tostring(v2) .. " / " .. tostring((v5(v4))),
        AutomaticSize = Enum.AutomaticSize.X,
        FontFace = TopBarTheme.fontFace,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextColor3 = ColorUtil.WHITE
    })

    if v4 then
        t6[v24 + 1] = v4
    end

    t4[v23 + 1] = src.createElement("Frame", t5, t6)

    return src.createElement(TopBarCard, t3, t4)
end

local v27 = src2.new(src)(v1)

return {
    HudAlivePlayerCounts = src3.connect(function(p20, p21) -- line: 165
        local t8 = {}

        for v28, v29 in p21 do
            t8[v28] = v29
        end

        t8.QueueType = p20.Game.queueType

        return t8
    end)(v27)
}
