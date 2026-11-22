-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedWarsAudioBuses = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "audio", "bedwars-audio-buses").BedWarsAudioBuses
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Countdown, Empty, AudioManager, WatchCollectionTag = out.Countdown, out.Empty, out.AudioManager, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Lighting, Players = services.Lighting, services.Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local FadeUtil = RuntimeLib.import(script, script.Parent.Parent.Parent, "global", "fade", "fade-util").FadeUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local MurderGameConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "murderer", "murderer-costants").MurderGameConstants
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local GamePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "player-util").GamePlayerUtil
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local MurdererMatchEndScreen = RuntimeLib.import(script, script.Parent, "ui", "match-end-screen", "murderer-match-end-screen").MurdererMatchEndScreen
local MurdererRoleReveal = RuntimeLib.import(script, script.Parent, "ui", "murderer-role-reveal").MurdererRoleReveal
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 34
        return "MurdererGameController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 40
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 44
    -- upvalues: GameKnitController (copy), GameType (copy)
    GameKnitController.constructor(p1, { GameType.MURDERER_GAME })
    p1.Name = "MurdererGameController"
end

function self.KnitStart(p2) -- line: 48
    -- upvalues: GameKnitController (copy)
    GameKnitController.KnitStart(p2)
end

function self.onGameInit(p3) -- line: 51
    -- upvalues: BedWarsAudioBuses (copy), Countdown (copy), Empty (copy), AudioManager (copy), WatchCollectionTag (copy), KnitClient (copy), src (copy), default (copy), Players (copy), ClientSyncEvents (copy), FadeUtil (copy), MurderGameConstants (copy), ItemType (copy), MatchState (copy), default2 (copy), GameSound (copy), MurdererMatchEndScreen (copy), MurdererRoleReveal (copy)
    p3:setupMurderLighting()
    KnitClient.Controllers.BlockPlacementController:disableBlockPlacer()
    ClientSyncEvents.MatchStateChange:connect(function(p4) -- line: 55
        -- upvalues: BedWarsAudioBuses (copy), AudioManager (copy), FadeUtil (copy), MatchState (copy), GameSound (copy)
        if p4.matchState ~= MatchState.RUNNING then
            return
        end

        FadeUtil:fade(0.3, 1, 0.3)
        AudioManager:playAudio(GameSound.WIND_AMBIENCE, {
            volumeMultiplier = 1.25,
            looped = true
        })
        AudioManager:playAudio(GameSound.GRAVEYARD_MUSIC_LOOP, {
            volumeMultiplier = 1.2,
            looped = true,
            bus = BedWarsAudioBuses.MATCH_MUSIC
        })
    end)
    default2.Client:Get("MurderRoleReveal"):Connect(function(p5) -- line: 70
        -- upvalues: p3 (copy), src (copy), default (copy), Players (copy), MurderGameConstants (copy), MurdererRoleReveal (copy)
        p3:handleNameTags()

        local v3 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

        if not v3 then
            default.Warn("Timed out waiting for " .. Players.LocalPlayer:GetFullName() .. ".PlayerGui")

            return nil
        end

        local v4 = src.mount(src.createElement(MurdererRoleReveal, {
            Role = p5.role
        }), v3)

        task.delay(MurderGameConstants.ROLE_REVEAL_DISPLAY_DURATION, function() -- line: 80
            -- upvalues: v4 (copy), src (copy)
            src.unmount(v4)
        end)
    end)
    default2.Client:Get("MakeMurderer"):Connect(function(p6) -- line: 84
        -- upvalues: p3 (copy)
        p3:initMurdererHighlight(p6.murderers)
    end)
    default2.Client:Get("MurderEndGameScreen"):Connect(function(p7) -- line: 87
        -- upvalues: src (copy), default (copy), Players (copy), MurdererMatchEndScreen (copy)
        local v5 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

        if not v5 then
            default.Warn("Timed out waiting for " .. Players.LocalPlayer:GetFullName() .. ".PlayerGui")

            return nil
        end

        src.mount(src.createElement(MurdererMatchEndScreen, {
            Roles = p7.roles,
            Eliminations = p7.eliminations
        }), v5)
    end)
    WatchCollectionTag("ItemDrop", function(p8) -- line: 99
        -- upvalues: Countdown (copy), Empty (copy), src (copy), ItemType (copy)
        if p8.Name ~= ItemType.SHERIFF_CROSSBOW then
            return nil
        end

        local PickupReadyTime = p8:GetAttribute("PickupReadyTime")

        if PickupReadyTime ~= 0 and PickupReadyTime == PickupReadyTime and PickupReadyTime then
            src.mount(src.createElement("BillboardGui", {
                StudsOffsetWorldSpace = Vector3.new(0, 4.5, 1.5),
                ResetOnSpawn = false,
                MaxDistance = 200,
                Adornee = p8,
                Size = UDim2.fromScale(6, 3)
            }, {
                src.createElement(Empty, {
                    Size = UDim2.fromScale(1, 1),
                    Position = UDim2.fromScale(0, 0)
                }, {
                    src.createElement(Countdown, {
                        EndTime = PickupReadyTime,
                        TextLabel = {
                            BackgroundTransparency = 1,
                            Size = UDim2.fromScale(1, 0.5),
                            TextColor3 = Color3.fromRGB(255, 255, 255),
                            Font = Enum.Font.RobotoMono
                        },
                        CountdownConfig = {
                            days = false,
                            hours = false,
                            minutes = false,
                            seconds = true
                        }
                    })
                })
            }), p8, "ItemDropPickupCountdown")
        end
    end)
end

function self.initMurdererHighlight(p9, p10) -- line: 138
    -- upvalues: Players (copy)
    for _, v6 in p10 do
        if v6 ~= Players.LocalPlayer then
            p9:createHighlight(v6)
        end
    end
end

function self.setupMurderLighting(_) -- line: 146
    -- upvalues: Lighting (copy)
    local Atmosphere = Lighting:FindFirstChild("Atmosphere")

    if Atmosphere ~= nil then
        Atmosphere:Destroy()
    end

    Lighting.FogColor = Color3.fromRGB(237, 237, 229)
    Lighting.FogStart = 50
    Lighting.FogEnd = 450
end

function self.createHighlight(_, p13) -- line: 155
    -- upvalues: make (copy)
    if not p13.Character then
        return nil
    end

    local t4 = {
        Name = "Highlight",
        Parent = p13.Character
    }
    local Character = p13.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.CFrame - Vector3.new(0, 3, 0)
        end
    end

    t4.CFrame = Character
    t4.Shape = Enum.PartType.Cylinder
    t4.Color = Color3.fromRGB(0, 255, 64)
    t4.Material = Enum.Material.Neon
    t4.CastShadow = false
    t4.Size = Vector3.new(0.5, 6, 6)
    t4.Orientation = Vector3.new(0, 0, 90)
    t4.Transparency = 0.75
    t4.Anchored = false
    t4.CanCollide = false
    t4.CanQuery = false
    t4.CanTouch = false
    t4.Massless = true

    local v7 = make("Part", t4)
    local t5 = {
        Part0 = v7
    }
    local Character2 = p13.Character

    t5.Part1 = if Character2 ~= nil then Character2.PrimaryPart else Character2
    t5.Parent = v7
    make("WeldConstraint", t5)
    make("Highlight", {
        Enabled = true,
        FillTransparency = 1,
        OutlineTransparency = 0,
        DepthMode = Enum.HighlightDepthMode.Occluded,
        FillColor = Color3.fromRGB(0, 255, 238),
        OutlineColor = Color3.fromRGB(255, 255, 255),
        Parent = p13.Character
    })
end

function self.handleNameTags(_) -- line: 208
    -- upvalues: Players (copy), EntityUtil (copy), GamePlayerUtil (copy), Theme (copy)
    local Players2 = Players:GetPlayers()

    local function v8(p15) -- line: 210
        -- upvalues: Players (copy), EntityUtil (copy), GamePlayerUtil (copy), Theme (copy)
        if p15 == Players.LocalPlayer then
            return nil
        end

        local v9 = EntityUtil:getEntity(p15)

        if v9 ~= nil then
            v9:disableLobbyNametagAlwaysOnTop()
        end

        if v9 ~= nil then
            v9:setNametagBorderColor(Theme.mcGreen)
        end

        if v9 ~= nil then
            v9:setNametag(GamePlayerUtil.getGamePlayer(p15):getDisplayName(), Color3.fromHex("55FF55"))
        end
    end

    for v10, player in Players2 do
        v8(player, v10 - 1, Players2)
    end
end

KnitClient.CreateController(self.new())

return nil
