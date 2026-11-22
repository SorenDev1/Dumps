-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Button, ColorUtil, Countdown, DarkBackground = out.Button, out.ColorUtil, out.Countdown, out.DarkBackground
local DeviceUtil, Empty, SlideIn, AudioManager = out.DeviceUtil, out.Empty, out.SlideIn, out.AudioManager
local TimedProgressBar, UIUtil = out.TimedProgressBar, out.UIUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local PregameVotingUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "pregame", "pregame-voting-utils").PregameVotingUtils
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local PregameVotingCard = RuntimeLib.import(script, script.Parent, "pregame-voting-card").PregameVotingCard

local function v1(p1, p2) -- line: 23
    -- upvalues: Flamework (copy), Button (copy), ColorUtil (copy), Countdown (copy), DarkBackground (copy), DeviceUtil (copy), Empty (copy), SlideIn (copy), AudioManager (copy), TimedProgressBar (copy), UIUtil (copy), src (copy), TweenService (copy), BedwarsAppIds (copy), PregameVotingUtils (copy), GameSound (copy), PregameVotingCard (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(false)
    local v4, v5 = useState(nil)
    local v6, v7 = useState(false)
    local v8, v9 = useState(0)
    local v10, v11 = useState(nil)
    local v12 = src.createRef()
    local v13 = src.createRef()
    local v14 = src.createRef()
    local v15 = src.createRef()

    useEffect(function() -- line: 35
        -- upvalues: p1 (copy), v3 (copy), v7 (copy)
        if not (p1.winningVotingOption and p1.voteState) then
            return nil
        end

        v7(true)
        v3(false)
    end, { p1.winningVotingOption })
    useEffect(function() -- line: 42
        -- upvalues: p1 (copy), v9 (copy), v11 (copy), v12 (copy), v13 (copy), v14 (copy), v15 (copy), Flamework (copy), AudioManager (copy), UIUtil (copy), TweenService (copy), BedwarsAppIds (copy), PregameVotingUtils (copy), GameSound (copy)
        if not (p1.winningVotingOption and p1.voteState) then
            return nil
        end

        local v16 = v12:getValue()
        local v17 = v13:getValue()
        local v18 = v15:getValue()

        if not (v16 and v17 and v18) then
            return nil
        end

        task.spawn(function() -- line: 52
            -- upvalues: v16 (copy), v17 (copy), UIUtil (copy)
            local v19 = v16:WaitForChild("ProgressBarContainer", 3)

            if v19 ~= nil then
                v19:WaitForChild("ProgressBar", 3)
            end

            UIUtil:setContainerTransparency(v16, 1, {
                onSetTweenInfo = TweenInfo.new(0.3)
            })
            UIUtil:setContainerTransparency(v17, 1, {
                onSetTweenInfo = TweenInfo.new(0.3)
            })
        end)
        TweenService:Create(v18, TweenInfo.new(2, Enum.EasingStyle.Circular), {
            Position = UDim2.fromScale(0, 0.065)
        }):Play()

        local voteState = p1.voteState

        if voteState ~= nil then
            local function v20(p3) -- line: 74
                return #p3.voterUserIds
            end

            local v21 = table.create(#voteState)

            for v22, v23 in voteState do
                local _ = v22 - 1

                v21[v22] = #v23.voterUserIds
            end

            voteState = v21
        end

        if voteState == nil then
            voteState = { 0 }
        end

        local function v24(p4, p5) -- line: 89
            return p4 + p5
        end

        if #voteState == 0 then
            error("Attempted to call `ReadonlyArray.reduce()` on an empty array without an initialValue.")
        end

        local v25 = voteState[1]

        for i = 2, #voteState do
            local v26 = voteState[i]
            local _ = i - 1

            v25 += v26
        end

        local v27 = if v25 > 16 then 1
            elseif v25 > 12 then math.random(1, 2)
            elseif v25 > 8 then math.random(2, 4)
            elseif v25 > 4 then math.random(4, 6)
            elseif v25 > 2 then math.random(6, 8)
            else 12
        local n1 = -1

        for v28, v29 in p1.voteState do
            local _ = v28 - 1
            local mapName = v29.pregameVotingOption.mapName
            local winningVotingOption = p1.winningVotingOption

            if winningVotingOption ~= nil then
                winningVotingOption = winningVotingOption.mapName
            end

            if mapName == winningVotingOption == true then
                n1 = v28 - 1
                break
            end
        end

        local v30 = n1

        if n1 == -1 then
            v30 = math.round((math.random(0, PregameVotingUtils.POOL_SIZE - 1)))
        end

        local voteState2 = p1.voteState

        local function v32(p6) -- line: 127
            return #p6.voterUserIds
        end

        local v33 = table.create(#voteState2)

        for v34, v35 in voteState2 do
            local _ = v34 - 1

            v33[v34] = #v35.voterUserIds
        end

        local n2 = 0

        for i = 1, #v33 do
            local v37 = v33[i]

            if not (i - 1 >= v30) then
                n2 += v37
            end
        end

        local winningVoterIndex = p1.winningVoterIndex

        if winningVoterIndex == nil then
            winningVoterIndex = 0
        end

        local v38 = n2 + winningVoterIndex
        local v39 = v27 * v25 + v38
        local v40 = (PregameVotingUtils.ROULETTE_DURATION - 2) / v39

        task.spawn(function() -- line: 159
            -- upvalues: v25 (ref), v30 (ref), v38 (copy), v39 (copy), v40 (ref), v27 (copy), v9 (copy), v11 (copy), AudioManager (copy), GameSound (copy)
            local n3 = 0
            local v41 = false

            while true do
                if v41 then
                    n3 += 1
                else
                    v41 = true
                end

                if not (n3 <= v39) then
                    break
                end

                local v42 = n3 % v25

                v9(v42)

                if v27 * v25 + v38 - 10 < n3 then
                    v40 += 0.05
                end

                if v27 * v25 < n3 and v38 < v42 then
                    v9(v42)
                end

                AudioManager:playAudio(GameSound.ROULETTE_TICK)
                task.wait(v40)
            end

            AudioManager:playAudio(GameSound.PREGAME_VOTE_WINNER_CHOSEN)
            v11(v30)
            v9(v38)
        end)

        local v43 = v14:getValue()

        task.delay(PregameVotingUtils.ROULETTE_DURATION + PregameVotingUtils.ROULETTE_BREAK_DURATION + 0.5, function() -- line: 191
            -- upvalues: v43 (copy), Flamework (copy), UIUtil (copy), BedwarsAppIds (copy)
            if v43 then
                UIUtil:setContainerTransparency(v43, 1, {
                    onSetTweenInfo = TweenInfo.new(0.3)
                })
            end

            task.wait(1)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.PREGAME_VOTING)
        end)
    end, { v6 })

    local v44

    if v2 then
        v44 = src.createElement("ScreenGui", {
            ResetOnSpawn = false,
            DisplayOrder = 901,
            Enabled = not p1.winningVotingOption
        }, {
            src.createElement(Button, {
                Text = "<b>Show</b>",
                LayoutOrder = 2,
                Size = UDim2.fromScale(0.13, 0.05),
                Position = UDim2.fromScale(0.5, 0.95),
                AnchorPoint = Vector2.new(0.5, 1),
                OnClick = function() -- OnClick | line: 364
                    -- upvalues: v2 (copy), v3 (copy), AudioManager (copy), GameSound (copy)
                    v3(not v2)
                    AudioManager:playAudio(GameSound.UI_CLICK_2)
                end
            })
        })
    else
        local t3 = {
            Size = UDim2.fromScale(1, 1)
        }
        local t5 = {
            src.createElement(DarkBackground, {
                AppId = p1.AppId,
                ImageButtonProps = {
                    ZIndex = -99
                },
                OnClick = function() -- OnClick | line: 212
                    -- upvalues: v2 (copy), v3 (copy), v6 (copy)
                    if not v6 then
                        v3(not v2)
                    end

                    return false
                end
            })
        }
        local v45 = #t5
        local t6 = {}
        local v46 = #t6
        local t7 = {
            BackgroundTransparency = 1,
            Modal = true,
            Size = UDim2.fromScale(DeviceUtil.isSmallScreen() and 0.85 or 0.75, DeviceUtil.isSmallScreen() and 0.85 or 0.75),
            Position = UDim2.fromScale(0.5, DeviceUtil.isSmallScreen() and 0.02 or 0.1),
            AnchorPoint = Vector2.new(0.5, 0)
        }
        local t8 = {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1.6386036960985626
            }),
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical
            })
        }
        local _ = #t8
        local t9 = {
            BackgroundTransparency = 0.75,
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = ColorUtil.BLACK
        }
        local t10 = {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 10)
            }),
            src.createElement("TextLabel", {
                Text = "Map Vote!",
                TextColor3 = ColorUtil.WHITE,
                TextScaled = true,
                FontFace = Font.new(Font.fromEnum(Enum.Font.Roboto).Family, Enum.FontWeight.Bold, Enum.FontStyle.Normal),
                TextStrokeTransparency = 1,
                Size = UDim2.fromScale(1, 0.1),
                BackgroundTransparency = 1,
                [src.Ref] = v13
            }),
            src.createElement(Empty, {
                Size = UDim2.fromScale(1, 0.03),
                Position = UDim2.fromScale(0, 0.1),
                LayoutOrder = 1,
                [src.Ref] = v12
            }, {
                src.createElement(TimedProgressBar, {
                    LayoutOrder = 1,
                    Size = UDim2.fromScale(0.65, 0.7),
                    Position = UDim2.fromScale(0.5, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    StartTime = p1.VoteStartTime,
                    EndTime = p1.VoteEndTime,
                    ProgressBarConfig = {
                        Flip = true,
                        GradientRotation = 180,
                        BarGradient = ColorSequence.new(Color3.fromHex("33B6FF"), Color3.fromHex("C8EBFF"))
                    }
                }),
                src.createElement(Countdown, {
                    EndTime = p1.VoteEndTime,
                    TextLabel = {
                        LayoutOrder = 2,
                        Size = UDim2.fromScale(0.1, 1),
                        Position = UDim2.fromScale(0.8, 0.5),
                        AnchorPoint = Vector2.new(0, 0.5)
                    },
                    CountdownConfig = {
                        minutes = false,
                        hours = false,
                        days = false
                    }
                })
            })
        }
        local v47 = #t10
        local voteState = p1.voteState

        if voteState then
            local voteState2 = p1.voteState

            local function v48(_, p8) -- line: 298
                -- upvalues: p1 (copy), v4 (copy), v5 (copy), v6 (copy), v8 (copy), v10 (copy), src (copy), PregameVotingCard (copy)
                return src.createElement(PregameVotingCard, {
                    voteState = p1.voteState or {},
                    Selected = v4 == p8,
                    winHighlightIndex = v10,
                    votingOptionIndex = p8,
                    OnClick = function() -- OnClick | line: 304
                        -- upvalues: p8 (copy), v5 (copy)
                        v5(p8)
                    end,
                    rouletteMode = v6,
                    rouletteSelectedVoterIndex = v8,
                    WinningPregameVotingOption = p1.winningVotingOption
                })
            end

            voteState = table.create(#voteState2)

            for v49, v50 in voteState2 do
                voteState[v49] = v48(v50, v49 - 1, voteState2)
            end
        end

        local t12 = {
            Size = UDim2.fromScale(1, 0.9),
            Position = UDim2.fromScale(0, 0.13),
            [src.Ref] = v15
        }
        local t13 = {
            src.createElement("UIGridLayout", {
                FillDirectionMaxCells = 2,
                CellPadding = UDim2.fromScale(0.025, 0.05),
                CellSize = UDim2.fromScale(0.475, 0.45),
                SortOrder = Enum.SortOrder.LayoutOrder,
                FillDirection = Enum.FillDirection.Horizontal,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                HorizontalAlignment = Enum.HorizontalAlignment.Center
            }),
            src.createElement("UIPadding", {
                PaddingTop = UDim.new(0, 10),
                PaddingBottom = UDim.new(0, 10),
                PaddingLeft = UDim.new(0, 10),
                PaddingRight = UDim.new(0, 10)
            })
        }
        local v51 = #t13

        if voteState then
            for v52, v53 in voteState do
                t13[v51 + v52] = v53
            end
        end

        t10[v47 + 1] = src.createElement(Empty, t12, t13)
        t8.PregameCore = src.createElement("Frame", t9, t10)
        t6[v46 + 1] = src.createElement("ImageButton", t7, t8)
        t5[v45 + 1] = src.createElement(SlideIn, {}, t6)
        v44 = src.createElement(Empty, t3, t5)
    end

    local t14 = {
        DisplayOrder = 20,
        IgnoreGuiInset = DeviceUtil.isSmallScreen(),
        [src.Ref] = v14
    }
    local t15 = {}

    t15[#t15 + 1] = v44

    return src.createElement("ScreenGui", t14, t15)
end

local v54 = src2.new(src)(v1)

return {
    PregameVotingApp = src3.connect(function(p9, p10) -- line: 383
        local t16 = {
            store = p9
        }
        local pregameVote = p9.Bedwars.pregameVote

        t16.voteState = if pregameVote ~= nil then pregameVote.voteState else pregameVote

        local pregameVote2 = p9.Bedwars.pregameVote

        t16.winningVotingOption = if pregameVote2 ~= nil then pregameVote2.winningVotingOption else pregameVote2

        local pregameVote3 = p9.Bedwars.pregameVote

        t16.winningVoterIndex = if pregameVote3 ~= nil then pregameVote3.winningVoterIndex else pregameVote3

        for v55, v56 in p10 do
            t16[v55] = v56
        end

        return t16
    end)(v54)
}
