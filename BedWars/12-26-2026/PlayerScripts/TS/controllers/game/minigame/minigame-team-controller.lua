-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioManager, ColorUtil, WatchPlayerCharacter = out.AudioManager, out.ColorUtil, out.WatchPlayerCharacter
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BedWarsAudioBuses = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "audio", "bedwars-audio-buses").BedWarsAudioBuses
local getMinigameMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "minigame", "minigame-meta").getMinigameMeta
local MinigameUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "minigame", "minigame-util").MinigameUtil
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 25
        return "MinigameTeamController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 31
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 35
    -- upvalues: Maid (copy), src (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "MinigameTeamController"
    p1.teams = {}
    p1.minigameMaid = Maid.new()
    p1.teamHighlightMaid = Maid.new()
    p1.showTeamHighlights = false
    p1.actionBarTextLabel = src.createRef()
end

function self.KnitStart(p2) -- line: 44
    -- upvalues: AudioManager (copy), KnitClient (copy), Linear (copy), Players (copy), default (copy), KnitController (copy), BedWarsAudioBuses (copy), getMinigameMeta (copy), default2 (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    default2.Client:WaitFor("MinigameEnded"):expect():Connect(function(p3) -- line: 46
        -- upvalues: p2 (copy), AudioManager (copy), KnitClient (copy), Players (copy), GameSound (copy)
        task.delay(2, function() -- line: 49
            -- upvalues: KnitClient (copy), Players (copy)
            if Players.LocalPlayer:GetAttribute("Spectator") ~= true or KnitClient.Controllers.SpectateController:isSpectating() then
                return nil
            end

            KnitClient.Controllers.SpectateController:switchSpectateTargets("next")
        end)

        if p3.eliminateNonWinningTeams then
            local v3 = p2:getLocalPlayerTeam()

            if v3 ~= nil then
                v3 = v3.teamId
            end

            if v3 == "" or not v3 then
                return nil
            end

            local v4 = false

            for v5, v6 in p3.winningTeams do
                local _ = v5 - 1

                if v6.teamId == v3 then
                    v4 = true
                    break
                end
            end

            if v4 then
                AudioManager:playAudio(GameSound.WINTER_MINIGAME_VICTORY)
                p2:hideActionBar()
            else
                AudioManager:playAudio(GameSound.WINTER_MINIGAME_DEFEAT)
                KnitClient.Controllers.SpectateUIController:setLobbyButtonsVisiblity(true)
                KnitClient.Controllers.MinigameTeamController:updateActionBar("Your team is eliminated", Color3.fromRGB(255, 51, 51))
            end
        end

        p2.showTeamHighlights = false
        p2.teamHighlightMaid:DoCleaning()
        p2.minigameMaid:DoCleaning()
    end)
    default2.Client:Get("MinigameStarted"):Connect(function(p4) -- line: 94
        -- upvalues: p2 (copy), AudioManager (copy), KnitClient (copy), Linear (copy), Players (copy), default (copy), BedWarsAudioBuses (copy), getMinigameMeta (copy), GameSound (copy)
        p2.showTeamHighlights = true
        p2:updateTeamHighlights()

        local musicOverride = getMinigameMeta(p4.minigame.type).musicOverride

        if musicOverride == nil then
            musicOverride = GameSound.WINTER_EVENT_MINIGAME_MUSIC
        end

        local v7 = AudioManager:playAudio(musicOverride, {
            looped = true,
            fadeInTime = 1.5,
            bus = BedWarsAudioBuses.MATCH_MUSIC
        })

        default(1.5, Linear, function(p5) -- line: 109
            -- upvalues: KnitClient (copy)
            return KnitClient.Controllers.WinterEventController:setClimbAudioVolume(0.35 * (1 - p5) + p5 * 0.05)
        end)
        p2.minigameMaid:GiveTask(function() -- line: 112
            -- upvalues: v7 (copy), AudioManager (copy), KnitClient (copy), Linear (copy), default (copy)
            default(1.5, Linear, function(p6) -- line: 113
                -- upvalues: KnitClient (copy)
                return KnitClient.Controllers.WinterEventController:setClimbAudioVolume(0.35 * p6 + (1 - p6) * 0.05)
            end)

            if v7 then
                AudioManager:tweenAudioVolume(v7, 0, 1.5)
                task.delay(1.5, function() -- line: 118
                    -- upvalues: v7 (copy)
                    v7:Stop()
                    v7:Destroy()
                end)
            end
        end)
        p2.minigameMaid:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal("Spectator"):Connect(function() -- line: 125
            -- upvalues: p2 (copy), KnitClient (copy), Players (copy)
            if not KnitClient.Controllers.MinigameController:isMinigameActive() then
                return nil
            end

            local Spectator = Players.LocalPlayer:GetAttribute("Spectator")
            local v8 = KnitClient.Controllers.MinigameController:isEliminated()

            if Spectator and not v8 then
                p2:updateActionBar("Your team is not yet eliminated", Color3.fromRGB(59, 255, 74))
            end
        end))
    end)
    default2.Client:WaitFor("MinigameTeamUpdate"):andThen(function(p7) -- line: 137
        -- upvalues: p2 (copy)
        p7:Connect(function(p8) -- line: 138
            -- upvalues: p2 (copy)
            p2.teams = p8
            p2:updateTeamHighlights()
        end)
    end)
end

function self.updateTeamHighlights(p9) -- line: 145
    -- upvalues: WatchPlayerCharacter (copy), make (copy), Players (copy)
    p9.teamHighlightMaid:DoCleaning()

    if not p9.showTeamHighlights then
        return nil
    end

    local v9 = p9:getLocalPlayerTeam()

    if not v9 then
        return nil
    end

    for v10, v11 in v9.players do
        local _ = v10 - 1

        if v11 ~= Players.LocalPlayer then
            p9.teamHighlightMaid:GiveTask(WatchPlayerCharacter(v11, function(p10) -- line: 159
                -- upvalues: p9 (copy), make (copy)
                p9.teamHighlightMaid:GiveTask(make("Highlight", {
                    Enabled = true,
                    FillTransparency = 1,
                    OutlineTransparency = 0,
                    DepthMode = Enum.HighlightDepthMode.Occluded,
                    OutlineColor = Color3.fromRGB(59, 255, 74),
                    Parent = p10
                }))
            end))
        end
    end
end

function self.getTeam(p11, p12) -- line: 174
    for v12, v13 in p11.teams do
        local _ = v12 - 1

        if v13.teamId == p12 == true then
            return v13
        end
    end

    return nil
end

function self.getTeams(p13) -- line: 190
    return p13.teams
end

function self.getLocalPlayerTeam(p14) -- line: 193
    -- upvalues: Players (copy)
    return p14:getPlayerTeam(Players.LocalPlayer)
end

function self.getPlayerTeam(p15, p16) -- line: 196
    -- upvalues: MinigameUtil (copy)
    local v14 = MinigameUtil:getMinigameTeamIdByPlayer(p16)

    if v14 ~= "" and v14 then
        return p15:getTeam(v14)
    end
end

function self.getPlayerTeamId(_, p18) -- line: 202
    -- upvalues: MinigameUtil (copy)
    return MinigameUtil:getMinigameTeamIdByPlayer(p18)
end

function self.updateActionBar(p19, p20, p21) -- line: 205
    -- upvalues: Flamework (copy), ColorUtil (copy), src (copy)
    if not p19.actionBarMaid then
        p19.actionBarMaid = Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            TextColor3 = p21 or ColorUtil.WHITE,
            Text = "",
            [src.Ref] = p19.actionBarTextLabel,
            Size = UDim2.fromScale(1, 0.04),
            TextScaled = true,
            Font = "GothamBold"
        }))
    end

    local v16 = p19.actionBarTextLabel:getValue()

    if not (v16 and (if v16 == nil then v16 else v16.Text) ~= p20) then
        return
    end

    v16.Text = p20
    v16.TextColor3 = p21 or ColorUtil.WHITE
end

function self.hideActionBar(p22) -- line: 231
    local actionBarMaid = p22.actionBarMaid

    if actionBarMaid ~= nil then
        actionBarMaid:DoCleaning()
    end

    p22.actionBarMaid = nil
end

KnitClient.CreateController(self.new())

return nil
