-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, AudioManager, WatchPlayerCharacter = out.ColorUtil, out.AudioManager, out.WatchPlayerCharacter
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local getMinigameMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "minigame", "minigame-meta").getMinigameMeta
local MinigameUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "minigame", "minigame-util").MinigameUtil
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local BedWarsAudioBuses = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "audio", "bedwars-audio-buses").BedWarsAudioBuses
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
    p1.actionBarTextLabel = src.createRef()
end

function self.KnitStart(p2) -- line: 42
    -- upvalues: AudioManager (copy), WatchPlayerCharacter (copy), KnitClient (copy), Linear (copy), make (copy), Players (copy), default (copy), KnitController (copy), getMinigameMeta (copy), default2 (copy), BedWarsAudioBuses (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    default2.Client:WaitFor("MinigameEnded"):expect():Connect(function(p3) -- line: 44
        -- upvalues: p2 (copy), AudioManager (copy), KnitClient (copy), Players (copy), GameSound (copy)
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

        local Players2 = Players:GetPlayers()

        local function v7(p4) -- line: 79
            local Highlight = p4:FindFirstAncestorWhichIsA("Highlight")

            if Highlight ~= nil then
                Highlight:Destroy()
            end
        end

        for v8, player in Players2 do
            local _ = v8 - 1
            local Highlight = player:FindFirstAncestorWhichIsA("Highlight")

            if Highlight ~= nil then
                Highlight:Destroy()
            end
        end

        p2.minigameMaid:DoCleaning()
    end)
    default2.Client:Get("MinigameStarted"):Connect(function(p5) -- line: 90
        -- upvalues: p2 (copy), AudioManager (copy), KnitClient (copy), Linear (copy), Players (copy), default (copy), getMinigameMeta (copy), BedWarsAudioBuses (copy), GameSound (copy)
        local musicOverride = getMinigameMeta(p5.minigame.type).musicOverride

        if musicOverride == nil then
            musicOverride = GameSound.WINTER_EVENT_MINIGAME_MUSIC
        end

        local v9 = AudioManager:playAudio(musicOverride, {
            looped = true,
            fadeInTime = 1.5,
            bus = BedWarsAudioBuses.MATCH_MUSIC
        })

        default(1.5, Linear, function(p6) -- line: 103
            -- upvalues: KnitClient (copy)
            return KnitClient.Controllers.WinterEventController:setClimbAudioVolume(0.35 * (1 - p6) + p6 * 0.05)
        end)
        p2.minigameMaid:GiveTask(function() -- line: 106
            -- upvalues: v9 (copy), AudioManager (copy), KnitClient (copy), Linear (copy), default (copy)
            default(1.5, Linear, function(p7) -- line: 107
                -- upvalues: KnitClient (copy)
                return KnitClient.Controllers.WinterEventController:setClimbAudioVolume(0.35 * p7 + (1 - p7) * 0.05)
            end)

            if v9 then
                AudioManager:tweenAudioVolume(v9, 0, 1.5)
                task.delay(1.5, function() -- line: 112
                    -- upvalues: v9 (copy)
                    v9:Stop()
                    v9:Destroy()
                end)
            end
        end)
        p2.minigameMaid:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal("Spectator"):Connect(function() -- line: 119
            -- upvalues: p2 (copy), KnitClient (copy), Players (copy)
            if not KnitClient.Controllers.MinigameController:isMinigameActive() then
                return nil
            end

            local Spectator = Players.LocalPlayer:GetAttribute("Spectator")
            local v10 = KnitClient.Controllers.MinigameController:isEliminated()

            if Spectator and not v10 then
                p2:updateActionBar("Your team is not yet eliminated", Color3.fromRGB(59, 255, 74))
            end
        end))
    end)
    default2.Client:WaitFor("MinigameTeamUpdate"):andThen(function(p8) -- line: 131
        -- upvalues: p2 (copy), WatchPlayerCharacter (copy), make (copy), Players (copy)
        p8:Connect(function(p9) -- line: 132
            -- upvalues: p2 (copy), WatchPlayerCharacter (copy), make (copy), Players (copy)
            p2.teams = p9

            local v11 = p2:getLocalPlayerTeam()

            if v11 then
                for v12, v13 in v11.players do
                    local _ = v12 - 1

                    if v13 ~= Players.LocalPlayer then
                        p2.minigameMaid:GiveTask(WatchPlayerCharacter(v13, function(p10, _) -- line: 141
                            -- upvalues: p2 (copy), make (copy)
                            p2.minigameMaid:GiveTask(make("Highlight", {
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
        end)
    end)
end

function self.getTeam(p12, p13) -- line: 160
    for v14, v15 in p12.teams do
        local _ = v14 - 1

        if v15.teamId == p13 == true then
            return v15
        end
    end

    return nil
end

function self.getTeams(p14) -- line: 176
    return p14.teams
end

function self.getLocalPlayerTeam(p15) -- line: 179
    -- upvalues: Players (copy)
    return p15:getPlayerTeam(Players.LocalPlayer)
end

function self.getPlayerTeam(p16, p17) -- line: 182
    -- upvalues: MinigameUtil (copy)
    local v16 = MinigameUtil:getMinigameTeamIdByPlayer(p17)

    if v16 ~= "" and v16 then
        return p16:getTeam(v16)
    end
end

function self.getPlayerTeamId(_, p19) -- line: 188
    -- upvalues: MinigameUtil (copy)
    return MinigameUtil:getMinigameTeamIdByPlayer(p19)
end

function self.updateActionBar(p20, p21, p22) -- line: 191
    -- upvalues: Flamework (copy), ColorUtil (copy), src (copy)
    if not p20.actionBarMaid then
        p20.actionBarMaid = Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            TextColor3 = p22 or ColorUtil.WHITE,
            Text = "",
            [src.Ref] = p20.actionBarTextLabel,
            Size = UDim2.fromScale(1, 0.04),
            TextScaled = true,
            Font = "GothamBold"
        }))
    end

    local v18 = p20.actionBarTextLabel:getValue()

    if not (v18 and (if v18 == nil then v18 else v18.Text) ~= p21) then
        return
    end

    v18.Text = p21
    v18.TextColor3 = p22 or ColorUtil.WHITE
end

function self.hideActionBar(p23) -- line: 217
    local actionBarMaid = p23.actionBarMaid

    if actionBarMaid ~= nil then
        actionBarMaid:DoCleaning()
    end

    p23.actionBarMaid = nil
end

KnitClient.CreateController(self.new())

return nil
