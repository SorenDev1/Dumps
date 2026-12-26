-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local EmoteMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-meta").EmoteMeta
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local TournamentTeamUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "tournament", "tournament-team-util").TournamentTeamUtil

local function v1(p1, p2) -- line: 10
    -- upvalues: RuntimeLib (copy), ColorUtil (copy), KnitClient (copy), src (copy), EmoteMeta (copy), EmoteType (copy), TournamentTeamUtil (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(EmoteType.AGNI_ANGRY)
    local v4, v5 = useState("")

    useEffect(function() -- line: 15
        -- upvalues: p1 (copy), v3 (copy), v5 (copy), RuntimeLib (copy), KnitClient (copy), TournamentTeamUtil (copy)
        RuntimeLib.async(function() -- line: 16
            -- upvalues: p1 (copy), v3 (copy), v5 (copy), KnitClient (copy), TournamentTeamUtil (copy)
            local v6 = p1.tournamentMatch.opponentTeamIds[1]

            if v6 ~= "" and v6 then
                local t1 = { KnitClient.Controllers.TournamentTeamController:requestTournamentTeamData(v6):await() }

                if t1[1] and t1[2] then
                    v3(t1[2].icon)
                    v5(TournamentTeamUtil.convertNameToTag(t1[2].name))
                end

                return
            end

            return nil
        end)()
    end, {})

    local t2 = {
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 0.3),
        LayoutOrder = p1.LayoutOrder,
        BackgroundColor3 = ColorUtil.WHITE
    }
    local t3 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 2)
        })
    }
    local v7 = #t3
    local v8 = p1.WonMatch and src.createElement("UIGradient", {
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.2),
            NumberSequenceKeypoint.new(1, 0.2)
        }),
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromHex("#59B98B")),
            ColorSequenceKeypoint.new(0.5, Color3.fromHex("#5BA79C")),
            ColorSequenceKeypoint.new(1, Color3.fromHex("#5E95AD"))
        })
    })

    if v8 then
        t3[v7 + 1] = v8
    end

    local v9 = #t3
    local v10 = not p1.WonMatch and src.createElement("UIGradient", {
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.2),
            NumberSequenceKeypoint.new(1, 0.2)
        }),
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromHex("#A54F63")),
            ColorSequenceKeypoint.new(0.5, Color3.fromHex("#8B6282")),
            ColorSequenceKeypoint.new(1, Color3.fromHex("#7175A1"))
        })
    })

    if v10 then
        t3[v9 + 1] = v10
    end

    local _ = #t3

    t3.Team1 = src.createElement("Frame", {
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.5, 1),
        Position = UDim2.fromScale(0, 0)
    }, {
        Team1Icon = src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = 1,
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.fromScale(0.1, 0.5),
            Size = UDim2.fromScale(0.3, 0.7),
            Image = EmoteMeta[p1.team1Icon].image
        }),
        Team1Tag = src.createElement("TextLabel", {
            RichText = true,
            TextScaled = true,
            Font = "Roboto",
            TextTransparency = 0.3,
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.fromScale(0.4, 0.5),
            Size = UDim2.fromScale(0.25, 0.25),
            Text = "<b>" .. p1.team1Tag .. "</b>",
            TextColor3 = if p1.WonMatch then Color3.fromHex("#FFF48E") else Color3.fromRGB(255, 255, 255)
        })
    })
    t3.Team2 = src.createElement("Frame", {
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.5, 1),
        Position = UDim2.fromScale(0.5, 0)
    }, {
        Team2Icon = src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = 1,
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.fromScale(0.9, 0.5),
            Size = UDim2.fromScale(0.3, 0.7),
            Image = EmoteMeta[v2].image
        }),
        Team2Tag = src.createElement("TextLabel", {
            RichText = true,
            TextScaled = true,
            Font = "Roboto",
            TextTransparency = 0.3,
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.fromScale(0.6, 0.5),
            Size = UDim2.fromScale(0.25, 0.25),
            Text = "<b>" .. v4 .. "</b>",
            TextColor3 = if p1.WonMatch then Color3.fromRGB(255, 255, 255) else Color3.fromHex("#FFF48E")
        })
    })
    t3.Outcome = src.createElement("TextLabel", {
        RichText = true,
        TextScaled = true,
        Font = "Roboto",
        TextTransparency = 0.3,
        BackgroundTransparency = 1,
        LayoutOrder = 2,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.2),
        Size = UDim2.fromScale(0.25, 0.25),
        Text = p1.WonMatch and "<b>VICTORY</b>" or "<b>DEFEAT</b>",
        TextColor3 = if p1.WonMatch then Color3.fromHex("#3ADF7C") else Color3.fromHex("#E26583")
    })
    t3.VSTag = src.createElement("TextLabel", {
        RichText = true,
        TextScaled = true,
        Text = "<b>vs</b>",
        Font = "Roboto",
        TextTransparency = 0.3,
        BackgroundTransparency = 1,
        LayoutOrder = 2,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(0.1, 0.15),
        TextColor3 = ColorUtil.WHITE
    })

    return src.createFragment({
        MatchPanel = src.createElement("Frame", t2, t3)
    })
end

return {
    TournamentAppMatchPanel = src2.new(src)(v1)
}
