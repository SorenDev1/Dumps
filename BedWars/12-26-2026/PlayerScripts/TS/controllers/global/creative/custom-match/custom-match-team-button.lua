-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Button, ColorUtil, Empty, AudioManager = out.Button, out.ColorUtil, out.Empty, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound

local function v1(p1, p2) -- line: 14
    -- upvalues: Button (copy), ColorUtil (copy), Empty (copy), AudioManager (copy), src (copy), Players (copy), default (copy), GameSound (copy)
    local _ = p2.useState
    local v2

    if p1.Team ~= nil then
        for v3, v4 in p1.QueueMeta.teams do
            local _ = v3 - 1

            if v4.id == p1.Team.id == true then
                v2 = v4
                break
            end

            v2 = nil
        end
    end

    local v5 = if v2 == nil then v2 else v2.maxPlayers

    if v5 == nil then
        v5 = 20
    end

    local Team = p1.Team

    if Team then
        local MyTeam = p1.MyTeam

        if MyTeam ~= nil then
            MyTeam = MyTeam.id
        end

        local Team2 = p1.Team

        if Team2 ~= nil then
            Team2 = Team2.id
        end

        Team = MyTeam == Team2
    end

    local v6 = not not (Team or p1.Team == nil and p1.MyTeam == nil)
    local v7, v8

    if v2 then
        v7 = ColorUtil.hexColor(v2.colorHex)
        v8 = v2.displayName
    else
        v8 = "Spectate"
    end

    local v9

    if p1.Team then
        v9 = 0

        for _ in p1.Team.members do
            v9 += 1
        end
    else
        local Players2 = Players:GetPlayers()

        local function v10(p3) -- line: 79
            if p3.Team == nil then
                return true
            end

            return p3.Team.Name == "Spectators"
        end

        local t1 = {}
        local n1 = 0

        for v11, player in Players2 do
            local _ = v11 - 1

            if (player.Team == nil or player.Team.Name == "Spectators") == true then
                n1 += 1
                t1[n1] = player
            end
        end

        v9 = #t1
    end

    local t2 = {
        Size = UDim2.fromScale(1, 1),
        LayoutOrder = p1.LayoutOrder
    }
    local t4 = {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 3,
            DominantAxis = "Height"
        }),
        src.createElement(Button, {
            Text = "<b><font color=\"" .. ColorUtil.richTextColor(v7 or Color3.fromRGB(255, 255, 255)) .. "\">" .. v8 .. "</font>" .. (if v2 then "  (" .. tostring(v9) .. "/" .. tostring(v5) .. ")" else "") .. "</b>",
            Size = UDim2.fromScale(1, 1),
            OnClick = function() -- OnClick | line: 106
                -- upvalues: p1 (copy), AudioManager (copy), default (copy), GameSound (copy)
                AudioManager:playAudio(GameSound.UI_CLICK)

                local SelectTeam = default.Client:GetNamespace("CustomMatches"):Get("SelectTeam")
                local Team = p1.Team

                if Team ~= nil then
                    Team = Team.name
                end

                if Team == nil then
                    Team = "spectators"
                end

                SelectTeam:CallServerAsync(Team):andThen(function(_) -- line: 118
                end)
            end
        })
    }
    local v13 = #t4
    local v14 = v6 and src.createElement("Frame", {
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0.05, 0),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        Position = UDim2.fromScale(0.5, -0.05),
        AnchorPoint = Vector2.new(0.5, 1)
    })

    if v14 then
        t4[v13 + 1] = v14
    end

    return src.createElement(Empty, t2, t4)
end

local v15 = src2.new(src)(v1)

return {
    CustomMatchTeamButton = src3.connect(function(p5, p6) -- line: 137
        local t5 = {}

        for v16, v17 in p6 do
            t5[v16] = v17
        end

        t5.MyTeam = p5.Game.myTeam

        return t5
    end)(v15)
}
