-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty = out.ColorUtil, out.Empty
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local getMatchDraftSettings = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "draft", "match-draft-config").getMatchDraftSettings
local MatchDraftPhase = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "draft", "match-draft-phase").MatchDraftPhase
local MatchDraftSelectorOption = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "draft", "match-draft-selector-options").MatchDraftSelectorOption
local MatchDraftBanBox = RuntimeLib.import(script, script.Parent, "match-draft-ban-box").MatchDraftBanBox
local MatchDraftTeamPlayerIcon = RuntimeLib.import(script, script.Parent, "match-draft-team-player-icon").MatchDraftTeamPlayerIcon

local function v2(p1, p2) -- line: 16
    -- upvalues: ColorUtil (copy), Empty (copy), v1 (copy), src (copy), getQueueMeta (copy), QueueType (copy), getMatchDraftSettings (copy), MatchDraftPhase (copy), MatchDraftSelectorOption (copy), MatchDraftBanBox (copy), MatchDraftTeamPlayerIcon (copy)
    local _ = p2.useState
    local sharedData = p1.store.Draft.sharedData

    if sharedData ~= nil then
        sharedData = sharedData.kitBans[p1.Team.id]
    end

    if sharedData == nil then
        sharedData = {}
    end

    local v3 = #sharedData
    local v4 = false

    while true do
        if v4 then
            v3 += 1
        else
            v4 = true
        end

        if v3 < getMatchDraftSettings(p1.store.Game.queueType).banningRounds then
            table.insert(sharedData, false)
            continue
        end

        break
    end

    local t1 = {}

    for v5, v6 in p1 do
        t1[v5] = v6
    end

    t1.store = nil
    t1.Team = nil
    t1.IsTeamLockedIn = nil

    local t2 = {}

    for v7, v8 in t1 do
        t2[v7] = v8
    end

    t2.BackgroundColor3 = ColorUtil.WHITE
    t2.ClipsDescendants = false
    t2.BorderSizePixel = 0

    local t4 = {
        src.createElement("UIGradient", {
            Rotation = 0,
            Color = ColorSequence.new(if p1.IsTeamLockedIn then {
                ColorSequenceKeypoint.new(0, p1.Team.color or Color3.fromRGB(62, 174, 255)),
                ColorSequenceKeypoint.new(1, if p1.Team.color then ColorUtil.darken(p1.Team.color, 0.6) else Color3.fromRGB(42, 113, 165))
            } else {
                ColorSequenceKeypoint.new(0, if p1.Team.color then ColorUtil.darken(p1.Team.color, 0.3) else Color3.fromRGB(42, 113, 165)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(15, 15, 15))
            })
        }),
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 2
        })
    }
    local v9 = #t4

    local function v10(p3) -- line: 69
        -- upvalues: p1 (copy), src (copy), MatchDraftBanBox (copy)
        return src.createFragment({
            TeamKitBanBox = src.createElement(MatchDraftBanBox, {
                Size = UDim2.fromScale(0.9, 0.9),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                TeamColor = p1.Team.color,
                BanData = {
                    LockedIn = true,
                    Kit = p3 or nil
                }
            })
        })
    end

    local v12 = table.create(#sharedData)

    for v13, v14 in sharedData do
        v12[v13] = v10(v14, v13 - 1, sharedData)
    end

    local t5 = {
        Size = UDim2.fromScale(1, 0.8)
    }
    local t6 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0.02, 0),
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    local v15 = #t6

    for v16, v17 in v12 do
        t6[v15 + v16] = v17
    end

    t4[v9 + 1] = src.createElement(Empty, t5, t6)

    local t7 = {
        BackgroundTransparency = 0.3,
        BorderSizePixel = 0,
        ZIndex = 2,
        Size = UDim2.fromScale(1, 0.2),
        Position = UDim2.fromScale(0, 1),
        AnchorPoint = Vector2.new(0, 1),
        BackgroundColor3 = ColorUtil.BLACK
    }
    local t8 = {}
    local _ = #t8
    local t9 = {
        Size = UDim2.fromScale(0.48, 1),
        Position = UDim2.fromScale(0.02, 0),
        Text = "Team " .. p1.Team.name
    }
    local id = p1.Team.id
    local myTeam = p1.store.Game.myTeam

    if myTeam ~= nil then
        myTeam = myTeam.id
    end

    t9.TextColor3 = if id == myTeam then Color3.fromRGB(255, 204, 92) else Color3.fromRGB(255, 255, 255)
    t9.TextXAlignment = Enum.TextXAlignment.Left
    t9.TextScaled = true
    t9.Font = Enum.Font.SourceSansBold
    t9.AutoLocalize = false
    t9.BorderSizePixel = 0
    t9.BackgroundTransparency = 1
    t9.ZIndex = 2
    t8.TeamName = src.createElement("TextLabel", t9, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = 18
        })
    })
    t4.TextBackgroundBar = src.createElement("Frame", t7, t8)

    local v18 = v1.values(p1.Team.members)

    local function v19(p4, p5) -- line: 142
        -- upvalues: p1 (copy), src (copy), getQueueMeta (copy), QueueType (copy), MatchDraftPhase (copy), MatchDraftSelectorOption (copy), MatchDraftTeamPlayerIcon (copy)
        local myTeam = p1.store.Game.myTeam

        if myTeam ~= nil then
            myTeam = myTeam.id
        end

        local v20 = myTeam == p1.Team.id
        local v21

        for v22, v23 in getQueueMeta(p1.store.Game.queueType or QueueType.BEDWARS_TO4).teams do
            local _ = v22 - 1

            if v23.id ~= p1.Team.id == true then
                v21 = v23
                break
            end

            v21 = nil
        end

        if v21 ~= nil then
            v21 = v21.maxPlayers
        end

        if v21 == nil then
            v21 = 4
        end

        local v24

        if v20 then
            local sharedData = p1.store.Draft.sharedData

            if sharedData ~= nil then
                sharedData = sharedData.matchDraftPhase
            end

            if sharedData == MatchDraftPhase.BANNING then
                local v25 = p1.store.Draft.teamData.votedKitBans[tostring(p5.userId)]

                if v25 ~= nil then
                    v25 = v25.selectorOption
                end

                v24 = v25 == MatchDraftSelectorOption.SELECT
            else
                local sharedData = p1.store.Draft.sharedData

                if sharedData ~= nil then
                    sharedData = sharedData.matchDraftPhase
                end

                if sharedData == MatchDraftPhase.KIT_SELECT then
                    local v26 = p1.store.Draft.teamData.kitSelection[tostring(p5.userId)]

                    if v26 ~= nil then
                        v26 = v26.selectorOption
                    end

                    v24 = v26 == MatchDraftSelectorOption.SELECT
                else
                    local sharedData = p1.store.Draft.sharedData

                    if sharedData ~= nil then
                        sharedData = sharedData.matchDraftPhase
                    end

                    v24 = sharedData == MatchDraftPhase.BANNING_TRANSITION
                end
            end
        else
            local sharedData = p1.store.Draft.sharedData

            if sharedData ~= nil then
                sharedData = sharedData.matchDraftPhase
            end

            if sharedData == MatchDraftPhase.BANNING then
                local v27 = p1.store.Draft.enemyTeamData[p1.Team.id]

                if v27 ~= nil then
                    v27 = v27.playersVoted
                end

                v24 = v27[tostring(p5.userId)] ~= nil

                if v24 == nil then
                    v24 = false
                end
            else
                local sharedData = p1.store.Draft.sharedData

                if sharedData ~= nil then
                    sharedData = sharedData.matchDraftPhase
                end

                if sharedData == MatchDraftPhase.KIT_SELECT then
                    local v28 = p1.store.Draft.enemyTeamData[p1.Team.id]

                    if v28 ~= nil then
                        v28 = v28.kitSelection
                    end

                    v24 = v28[tostring(p5.userId)] ~= nil

                    if v24 == nil then
                        v24 = false
                    end
                else
                    local sharedData = p1.store.Draft.sharedData

                    if sharedData ~= nil then
                        sharedData = sharedData.matchDraftPhase
                    end

                    v24 = sharedData == MatchDraftPhase.BANNING_TRANSITION
                end
            end
        end

        table.insert(p4, (src.createElement(MatchDraftTeamPlayerIcon, {
            Player = p5,
            DidPlayerVote = v24,
            TeamSize = v21
        })))

        return p4
    end

    local v30 = {}

    for i = 1, #v18 do
        v30 = v19(v30, v18[i], i - 1, v18)
    end

    local t10 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(0, 35, 1, 0),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(1, 0.5),
        BackgroundColor3 = ColorUtil.BLACK
    }
    local t11 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            Padding = UDim.new(0.02, 0),
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    local v31 = #t11

    for v32, v33 in v30 do
        t11[v31 + v32] = v33
    end

    t4[v9 + 2] = src.createElement("Frame", t10, t11)

    return src.createElement("Frame", t2, t4)
end

return {
    MatchDraftTeamCard = src2.new(src)(v2)
}
