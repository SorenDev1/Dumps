-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, ConfettiGroup, DeviceUtil, Empty = out.ColorUtil, out.ConfettiGroup, out.DeviceUtil, out.Empty
local OfflinePlayerUtil, PlayerRender, AudioManager = out.OfflinePlayerUtil, out.PlayerRender, out.AudioManager
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local values = v1.values
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, TweenService = services.Players, services.TweenService
local Thanksgiving2026WinFoodCard = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "thanksgiving-2026", "ui", "thanksgiving-2026-win-food-card").Thanksgiving2026WinFoodCard
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local TeamColorHex = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "team", "team-color-hex").TeamColorHex
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local MatchEndScreensMeta = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "match-end-screen-meta").MatchEndScreensMeta

local function v2(p1, p2) -- line: 26
    -- upvalues: Flamework (copy), ColorUtil (copy), ConfettiGroup (copy), DeviceUtil (copy), Empty (copy), OfflinePlayerUtil (copy), PlayerRender (copy), AudioManager (copy), v1 (copy), values (copy), src (copy), Players (copy), TweenService (copy), Thanksgiving2026WinFoodCard (copy), ClientStore (copy), GameType (copy), TeamColorHex (copy), GameSound (copy), MatchEndScreensMeta (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v3 = src.createRef()
    local v4 = src.createRef()
    local v5 = src.createRef()
    local v6 = src.createRef()
    local v7 = src.createRef()
    local t1 = {}
    local t2 = {}
    local t3 = {}
    local queueType = p1.store.Game.queueType
    local v8 = if queueType and Flamework.resolveDependency("@easy-games/lobby:client/controllers/lobby-client-controller@LobbyClientController"):getQueueMeta(queueType).game == GameType.SURVIVAL then "Penguins Win!" else "Tie Game!"
    local v9 = {}
    local t4 = {
        id = "4",
        name = "Blue",
        members = {
            [OfflinePlayerUtil.Dummy.Bryan3838.userId] = OfflinePlayerUtil.Dummy.Bryan3838,
            [OfflinePlayerUtil.Dummy.oiogy.userId] = OfflinePlayerUtil.Dummy.oiogy,
            [OfflinePlayerUtil.Dummy.Rascal.userId] = OfflinePlayerUtil.Dummy.Rascal
        },
        color = ColorUtil.hexColor(TeamColorHex.lightBlue)
    }
    local v10

    if DeviceUtil.isHoarceKat() then
        v10 = t4
    else
        for v11, v12 in ClientStore:getState().Game.teams do
            local _ = v11 - 1

            if v12.id == p1.WinningTeamId == true then
                v10 = v12
                break
            end

            v10 = nil
        end
    end

    if v10 then
        v8 = v10.name .. " Team Wins"

        local Players2 = Players:GetPlayers()

        v9 = {}

        local n1 = 0

        for v13, player in Players2 do
            local _ = v13 - 1
            local UserId = if v10.members[player.UserId] == nil then nil else player.UserId

            if UserId ~= nil then
                n1 += 1
                v9[n1] = UserId
            end
        end

        if DeviceUtil.isHoarceKat() then
            v9 = v1.keys(t4.members)
        end
    end

    local v14 = if v10 == nil then v10 else v10.color

    if v14 == nil then
        v14 = ColorUtil.WHITE
    end

    local v15 = v8

    if queueType and Flamework.resolveDependency("@easy-games/lobby:client/controllers/lobby-client-controller@LobbyClientController"):getQueueMeta(queueType).game == GameType.GUN_GAME then
        local v16 = if v10 == nil then v10 else v10.members

        if v16 then
            local v17 = values(v16)[1]

            if v17 then
                v15 = v17.name .. " Wins!"
            end
        end
    end

    local CustomTitleMessage = p1.CustomTitleMessage

    if CustomTitleMessage ~= "" and CustomTitleMessage then
        v15 = p1.CustomTitleMessage
    end

    local myTeam = ClientStore:getState().Game.myTeam

    if myTeam and myTeam.id == p1.WinningTeamId then
    end

    useEffect(function() -- line: 142
        -- upvalues: v4 (copy), v5 (copy), v6 (copy), v7 (copy), t1 (copy), t2 (copy), t3 (copy), DeviceUtil (copy), AudioManager (copy), TweenService (copy), GameSound (copy), MatchEndScreensMeta (copy)
        AudioManager:playAudio(GameSound.END_GAME)

        local v18 = v4:getValue()
        local v19 = v5:getValue()
        local v20 = v6:getValue()
        local v21 = v7:getValue()

        local function v22(p3) -- line: 148
            return p3:getValue()
        end

        local t5 = {}
        local n2 = 0

        for v23, v24 in t1 do
            local _ = v23 - 1
            local v25 = v24:getValue()

            if v25 ~= nil then
                n2 += 1
                t5[n2] = v25
            end
        end

        local function v26(p4) -- line: 163
            return p4:getValue()
        end

        local t6 = {}
        local n3 = 0

        for v27, v28 in t2 do
            local _ = v27 - 1
            local v29 = v28:getValue()

            if v29 ~= nil then
                n3 += 1
                t6[n3] = v29
            end
        end

        local function v30(p5) -- line: 178
            return p5:getValue()
        end

        local t7 = {}
        local n4 = 0

        for v31, v32 in t3 do
            local _ = v31 - 1
            local v33 = v32:getValue()

            if v33 ~= nil then
                n4 += 1
                t7[n4] = v33
            end
        end

        task.spawn(function() -- line: 194
            -- upvalues: v18 (copy), v19 (copy), v20 (copy), t5 (copy), t6 (copy), t7 (copy), DeviceUtil (copy), TweenService (copy)
            if DeviceUtil.isHoarceKat() then
                task.wait(0.5)
            end

            TweenService:Create(v18, TweenInfo.new(0.5, Enum.EasingStyle.Cubic), {
                Size = UDim2.fromScale(1, 1)
            }):Play()
            TweenService:Create(v19, TweenInfo.new(0.5, Enum.EasingStyle.Cubic), {
                Size = UDim2.fromScale(1, 1)
            }):Play()
            TweenService:Create(v20, TweenInfo.new(0.6, Enum.EasingStyle.Back), {
                TextTransparency = 0,
                Size = UDim2.fromScale(1, 1)
            }):Play()
            task.spawn(function() -- line: 211
                -- upvalues: t5 (copy), TweenService (copy)
                local function v34(p6) -- line: 212
                    -- upvalues: TweenService (copy)
                    TweenService:Create(p6, TweenInfo.new(0.2, Enum.EasingStyle.Exponential), {
                        ImageTransparency = 0,
                        BackgroundTransparency = 0.7,
                        Position = UDim2.fromScale(0, 0)
                    }):Play()
                    task.wait(0.05)
                end

                for v35, v36 in t5 do
                    v34(v36, v35 - 1, t5)
                end
            end)
            task.spawn(function() -- line: 224
                -- upvalues: t6 (copy), TweenService (copy)
                local function v37(p7) -- line: 225
                    -- upvalues: TweenService (copy)
                    TweenService:Create(p7, TweenInfo.new(0.2, Enum.EasingStyle.Exponential), {
                        Size = UDim2.fromOffset(0, 14)
                    }):Play()
                    task.wait(0.05)
                end

                for v38, v39 in t6 do
                    v37(v39, v38 - 1, t6)
                end
            end)
            task.spawn(function() -- line: 235
                -- upvalues: t7 (copy), TweenService (copy)
                local function v40(p8) -- line: 236
                    -- upvalues: TweenService (copy)
                    TweenService:Create(p8, TweenInfo.new(0.2, Enum.EasingStyle.Exponential), {
                        Thickness = 1
                    }):Play()
                    task.wait(0.05)
                end

                for v41, v42 in t7 do
                    v40(v42, v41 - 1, t7)
                end
            end)
        end)

        local displaySecs = MatchEndScreensMeta[1].displaySecs

        if displaySecs == nil then
            displaySecs = 1
        end

        local v43 = displaySecs - 0.5

        task.delay(v43, function() -- line: 253
            -- upvalues: v18 (copy), v19 (copy), v20 (copy), v21 (copy), t5 (copy), t6 (copy), t7 (copy), TweenService (copy)
            TweenService:Create(v18, TweenInfo.new(0.5, Enum.EasingStyle.Cubic), {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(0, 1)
            }):Play()
            TweenService:Create(v19, TweenInfo.new(0.5, Enum.EasingStyle.Cubic), {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(0, 1)
            }):Play()
            TweenService:Create(v20, TweenInfo.new(0.5, Enum.EasingStyle.Cubic), {
                TextTransparency = 1
            }):Play()
            TweenService:Create(v21, TweenInfo.new(0.5, Enum.EasingStyle.Cubic), {
                Transparency = 1,
                Thickness = 0
            }):Play()
            task.spawn(function() -- line: 272
                -- upvalues: t5 (copy), t6 (copy), t7 (copy), TweenService (copy)
                local function v44(p9) -- line: 273
                    -- upvalues: TweenService (copy)
                    TweenService:Create(p9, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {
                        ImageTransparency = 1,
                        BackgroundTransparency = 1
                    }):Play()
                end

                for v45, v46 in t5 do
                    v44(v46, v45 - 1, t5)
                end

                local function v47(p10) -- line: 282
                    -- upvalues: TweenService (copy)
                    TweenService:Create(p10, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {
                        Size = UDim2.fromOffset(0, 0)
                    }):Play()
                end

                for v48, v49 in t6 do
                    v47(v49, v48 - 1, t6)
                end

                local function v50(p11) -- line: 290
                    -- upvalues: TweenService (copy)
                    TweenService:Create(p11, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {
                        Thickness = 0
                    }):Play()
                end

                for v51, v52 in t7 do
                    v50(v52, v51 - 1, t7)
                end
            end)
        end)
    end, {})

    local t8 = {
        (src.createElement(ConfettiGroup, {
            Lifetime = 10
        }))
    }
    local _ = #t8
    local t9 = {
        [src.Ref] = v3
    }

    for v53, v54 in p1.FrameProps do
        t9[v53] = v54
    end

    local DisplayPlayers = p1.DisplayPlayers

    if DisplayPlayers then
        local function v55(p12) -- line: 316
            -- upvalues: t1 (copy), t2 (copy), t3 (copy), t4 (copy), ColorUtil (copy), DeviceUtil (copy), PlayerRender (copy), src (copy), Players (copy)
            local v56 = src.createRef()
            local v57 = src.createRef()
            local v58 = src.createRef()

            table.insert(t1, v56)
            table.insert(t2, v57)
            table.insert(t3, v58)

            local v59

            if DeviceUtil.isHoarceKat() then
                v59 = t4.members[p12]

                if v59 ~= nil then
                    v59 = v59.displayName
                end
            else
                v59 = Players:GetPlayerByUserId(p12)

                if v59 ~= nil then
                    v59 = v59.DisplayName
                end
            end

            return src.createFragment({
                PlayerRenderWrapper = src.createElement("Frame", {
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(0, 1),
                    AutomaticSize = Enum.AutomaticSize.X
                }, {
                    src.createElement("UIListLayout", {
                        FillDirection = Enum.FillDirection.Vertical,
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        Padding = UDim.new(0, 7)
                    }),
                    PlayerRender = src.createElement(PlayerRender, {
                        Size = UDim2.fromScale(1, 1),
                        Position = UDim2.fromScale(0, -0.5),
                        SizeConstraint = Enum.SizeConstraint.RelativeYY,
                        BorderSizePixel = 0,
                        BackgroundColor3 = ColorUtil.WHITE,
                        ImageTransparency = 1,
                        BackgroundTransparency = 1,
                        PlayerUserId = p12,
                        [src.Ref] = v56,
                        LayoutOrder = 0
                    }, {
                        src.createElement("UICorner", {
                            CornerRadius = UDim.new(1, 0)
                        })
                    }),
                    src.createElement("TextLabel", {
                        Size = UDim2.fromOffset(0, 0),
                        AutomaticSize = Enum.AutomaticSize.X,
                        Text = v59,
                        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                        TextColor3 = ColorUtil.WHITE,
                        BackgroundTransparency = 1,
                        LayoutOrder = 1,
                        TextScaled = true,
                        [src.Ref] = v57
                    }, {
                        src.createElement("UIStroke", {
                            Color = ColorUtil.BLACK,
                            Thickness = 0,
                            [src.Ref] = v58
                        })
                    })
                })
            })
        end

        local v62 = table.create(#v9)

        for v63, v64 in v9 do
            v62[v63] = v55(v64, v63 - 1, v9)
        end

        local t15 = {
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0.3),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0)
        }
        local t16 = {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                Padding = UDim.new(0.02, 0)
            })
        }
        local v65 = #t16

        for v66, v67 in v62 do
            t16[v65 + v66] = v67
        end

        DisplayPlayers = src.createFragment({
            PlayerRenderList = src.createElement(Empty, t15, t16)
        })
    end

    local t17 = {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 3.5889830508474576,
            DominantAxis = "Height"
        }),
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 20)
        }),
        WinningTeamWrapper = src.createElement("Frame", {
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            LayoutOrder = 0,
            Size = UDim2.fromScale(1, 0.55)
        }, {
            WinningTeamPrimaryBanner = src.createElement("Frame", {
                BackgroundColor3 = ColorUtil.WHITE,
                Size = UDim2.fromScale(0, 1),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                BorderSizePixel = 0,
                ZIndex = 1,
                [src.Ref] = v4
            }, {
                TopWhiteBorder = src.createElement("Frame", {
                    BorderSizePixel = 0,
                    Size = UDim2.fromScale(1, 0.025),
                    BackgroundColor3 = ColorUtil.WHITE
                }, {
                    src.createElement("UIGradient", {
                        Rotation = 0,
                        Transparency = NumberSequence.new({
                            NumberSequenceKeypoint.new(0, 1),
                            NumberSequenceKeypoint.new(0.1, 0.5),
                            NumberSequenceKeypoint.new(0.5, 0.5),
                            NumberSequenceKeypoint.new(0.9, 0.5),
                            NumberSequenceKeypoint.new(1, 1)
                        })
                    })
                }),
                BottomWhiteBorder = src.createElement("Frame", {
                    BorderSizePixel = 0,
                    Size = UDim2.fromScale(1, 0.025),
                    AnchorPoint = Vector2.new(0, 1),
                    Position = UDim2.fromScale(0, 1),
                    BackgroundColor3 = ColorUtil.WHITE
                }, {
                    src.createElement("UIGradient", {
                        Rotation = 0,
                        Transparency = NumberSequence.new({
                            NumberSequenceKeypoint.new(0, 1),
                            NumberSequenceKeypoint.new(0.1, 0.5),
                            NumberSequenceKeypoint.new(0.5, 0.5),
                            NumberSequenceKeypoint.new(0.9, 0.5),
                            NumberSequenceKeypoint.new(1, 1)
                        })
                    })
                }),
                src.createElement("UIGradient", {
                    Rotation = 0,
                    Color = ColorSequence.new({
                        ColorSequenceKeypoint.new(0, v14),
                        ColorSequenceKeypoint.new(1, v14)
                    }),
                    Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 1),
                        NumberSequenceKeypoint.new(0.2, 0.6),
                        NumberSequenceKeypoint.new(0.5, 0.6),
                        NumberSequenceKeypoint.new(0.8, 0.6),
                        NumberSequenceKeypoint.new(1, 1)
                    })
                })
            }),
            WinningTeamSecondaryBannerWrapper = src.createElement("Frame", {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(0.9, 0.8),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5)
            }, {
                WinningTeamSecondaryBanner = src.createElement("Frame", {
                    BackgroundColor3 = ColorUtil.WHITE,
                    Size = UDim2.fromScale(0, 1),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    [src.Ref] = v5
                }, {
                    src.createElement("UIGradient", {
                        Rotation = 0,
                        Color = ColorSequence.new({
                            ColorSequenceKeypoint.new(0, v14),
                            ColorSequenceKeypoint.new(1, v14)
                        }),
                        Transparency = NumberSequence.new({
                            NumberSequenceKeypoint.new(0, 1),
                            NumberSequenceKeypoint.new(0.1, 0.5),
                            NumberSequenceKeypoint.new(0.5, 0.5),
                            NumberSequenceKeypoint.new(0.9, 0.5),
                            NumberSequenceKeypoint.new(1, 1)
                        })
                    })
                })
            }),
            WinningTeamTitleWrapper = src.createElement("Frame", {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(0.8, 0.45),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.55)
            }, {
                WinningTeamTitle = src.createElement("TextLabel", {
                    Text = v15,
                    Size = UDim2.fromScale(0, 0),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    BackgroundTransparency = 1,
                    TextTransparency = 1,
                    BorderSizePixel = 0,
                    RichText = true,
                    TextScaled = true,
                    Font = Enum.Font.LuckiestGuy,
                    TextColor3 = Color3.fromRGB(255, 255, 255),
                    ZIndex = 3,
                    [src.Ref] = v6
                }, {
                    src.createElement("UIStroke", {
                        Color = ColorUtil.darken(v14, 0.8),
                        Thickness = 3,
                        [src.Ref] = v7
                    })
                })
            })
        })
    }
    local v68 = #t17

    if DisplayPlayers then
        t17[v68 + 1] = DisplayPlayers
    end

    t17[#t17 + 1] = src.createElement(Thanksgiving2026WinFoodCard, {
        LayoutOrder = 2
    })
    t8.VictorySection = src.createFragment({
        VictorySection = src.createElement(Empty, t9, t17)
    })

    return src.createFragment(t8)
end

return {
    VictorySection = src2.new(src)(v2)
}
