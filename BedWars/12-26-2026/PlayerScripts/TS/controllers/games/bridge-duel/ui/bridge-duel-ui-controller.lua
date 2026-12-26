-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, AudioManager = out.ColorUtil, out.DeviceUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, TweenService, Workspace = services.Players, services.TweenService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local TeamController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "team", "team-controller").TeamController
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local TeamColorHex = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "team", "team-color-hex").TeamColorHex
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local BridgeDuelRoundCountdownGui = RuntimeLib.import(script, script.Parent, "bridge-duel-countdown-ui").BridgeDuelRoundCountdownGui
local BridgeDuelScoresGui = RuntimeLib.import(script, script.Parent, "bridge-duel-scores-ui").BridgeDuelScoresGui
local BridgeDuelTouchdownBillboardUI = RuntimeLib.import(script, script.Parent, "bridge-duel-touchdown-billboard-ui").BridgeDuelTouchdownBillboardUI
local BridgeDuelTouchdownPopupGui = RuntimeLib.import(script, script.Parent, "bridge-duel-touchdown-popup-ui").BridgeDuelTouchdownPopupGui
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 33
        return "BridgeDuelUiController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 39
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 43
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "BridgeDuelUiController"
end

function self.KnitStart(p2) -- line: 47
    -- upvalues: AudioManager (copy), KnitClient2 (copy), src2 (copy), default (copy), Players (copy), Workspace (copy), ClientSyncEvents (copy), TeamController (copy), KnitController (copy), QueueType (copy), MatchState (copy), default2 (copy), GameSound (copy), BridgeDuelTouchdownBillboardUI (copy)
    KnitController.KnitStart(p2)
    default2.Client:Get("BridgeDuelStartNewRoundCountdown"):Connect(function(p3) -- line: 50
        -- upvalues: p2 (copy), AudioManager (copy), Workspace (copy), GameSound (copy)
        local v3 = p3.endTime - Workspace:GetServerTimeNow()
        local v4 = os.time() + v3

        if v4 < os.time() then
            return nil
        end

        local roundNumber = p3.roundNumber

        if roundNumber == 1 then
            p2:showCountdownUI(v4, "MATCH WILL START IN")
        elseif roundNumber == 9 then
            p2:showCountdownUI(v4, "FINAL ROUND")
        elseif p3.matchPoint then
            p2:showCountdownUI(v4, "MATCH POINT")
        else
            p2:showCountdownUI(v4)
        end

        while os.time() < v4 do
            task.wait(0.1)
        end

        p2:hideCountdownUI()
        AudioManager:playAudio(GameSound.BRIDGE_DUEL_WHISTLE)
    end)
    default2.Client:Get("BridgeDuelOnTouchdownSpawn"):Connect(function(p4) -- line: 85
        -- upvalues: src2 (copy), default (copy), Players (copy), TeamController (copy), BridgeDuelTouchdownBillboardUI (copy)
        local TouchdownZoneTeamID = p4.touchdownZone:GetAttribute("TouchdownZoneTeamID")

        if TouchdownZoneTeamID ~= "" and TouchdownZoneTeamID then
            local v5 = TeamController:getTeamById(TouchdownZoneTeamID)

            if v5 then
                local v6 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

                if v6 then
                    src2.mount(src2.createElement("BillboardGui", {
                        StudsOffsetWorldSpace = Vector3.new(0, 24, 0),
                        ResetOnSpawn = false,
                        MaxDistance = 200,
                        Adornee = p4.touchdownZone,
                        Size = UDim2.fromScale(7, 3.5)
                    }, {
                        src2.createElement(BridgeDuelTouchdownBillboardUI, {
                            team = v5
                        })
                    }), v6, "BridgeDuelTouchdownBillboard")

                    return
                end

                default.Warn("Timed out waiting for " .. Players.LocalPlayer:GetFullName() .. ".PlayerGui")
            end
        end

        return nil
    end)
    default2.Client:Get("BridgeDuelTouchdownEffects"):Connect(function(p5) -- line: 112
        -- upvalues: p2 (copy)
        p2:showTouchdownPopup(p5.player, p5.color, p5.scores)
        task.delay(5, function() -- line: 114
            -- upvalues: p2 (copy)
            p2:hideTouchdownPopup()
        end)
    end)
    ClientSyncEvents.MatchStateChange:connect(function(p6) -- line: 119
        -- upvalues: p2 (copy), KnitClient2 (copy), QueueType (copy), MatchState (copy)
        local v7 = KnitClient2.Controllers.MatchController:getQueueType()

        if p6.matchState ~= MatchState.RUNNING or v7 ~= QueueType.BRIDGE_DUEL then
            p2:hideTouchdownPopup()
            p2:hideScoreHud()
        else
            p2:showScoreHud()
        end
    end)
end

function self.showScoreHud(_) -- line: 129
    -- upvalues: Flamework (copy), DeviceUtil (copy), BridgeDuelScoresGui (copy)
    if DeviceUtil.isMobileControls() then
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
            appId = "BridgeDuelScoresGui",
            app = BridgeDuelScoresGui
        }, {})
    end
end

function self.hideScoreHud(_) -- line: 138
    -- upvalues: Flamework (copy)
    if Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):isAppOpen("BridgeDuelScoresGui") then
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("BridgeDuelScoresGui")
    end
end

function self.showCountdownUI(_, p10, p11) -- line: 143
    -- upvalues: Flamework (copy), BridgeDuelRoundCountdownGui (copy)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
        appId = "BridgeDuelRoundCountdownGui",
        app = BridgeDuelRoundCountdownGui
    }, {
        DisableSounds = false,
        EndTime = p10,
        FrameProps = {},
        AnnouncementText = p11
    })
end

function self.hideCountdownUI(_) -- line: 154
    -- upvalues: Flamework (copy)
    if Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):isAppOpen("BridgeDuelRoundCountdownGui") then
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("BridgeDuelRoundCountdownGui")
    end
end

function self.showTouchdownPopup(_, p14, p15, p16) -- line: 159
    -- upvalues: Flamework (copy), ColorUtil (copy), KnitClient (copy), Players (copy), TweenService (copy), TeamColorHex (copy), BridgeDuelTouchdownPopupGui (copy)
    local v8 = KnitClient.Controllers.TeamController:getPlayerTeam(p14)

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
        appId = "BridgeDuelTouchdownPopupGui",
        app = BridgeDuelTouchdownPopupGui
    }, {
        scoringPlayer = p14,
        teamColor = p15,
        scores = p16,
        scoringTeam = v8
    })

    local PlayerGui = Players.LocalPlayer:FindFirstChild("PlayerGui")
    local BridgeDuelTouchdownPopupGui2

    if PlayerGui ~= nil then
        BridgeDuelTouchdownPopupGui2 = PlayerGui:FindFirstChild("BridgeDuelTouchdownPopupGui")

        if BridgeDuelTouchdownPopupGui2 ~= nil then
            BridgeDuelTouchdownPopupGui2 = BridgeDuelTouchdownPopupGui2:FindFirstChild("BridgeDuelTouchdownPopup")

            if BridgeDuelTouchdownPopupGui2 ~= nil then
                BridgeDuelTouchdownPopupGui2 = BridgeDuelTouchdownPopupGui2:FindFirstChild("TouchdownPlayerText")
            end
        end
    else
        BridgeDuelTouchdownPopupGui2 = PlayerGui
    end

    local BridgeDuelTouchdownPopupGui3

    if PlayerGui ~= nil then
        BridgeDuelTouchdownPopupGui3 = PlayerGui:FindFirstChild("BridgeDuelTouchdownPopupGui")

        if BridgeDuelTouchdownPopupGui3 ~= nil then
            BridgeDuelTouchdownPopupGui3 = BridgeDuelTouchdownPopupGui3:FindFirstChild("BridgeDuelTouchdownScoresPopup")

            if BridgeDuelTouchdownPopupGui3 ~= nil then
                BridgeDuelTouchdownPopupGui3 = BridgeDuelTouchdownPopupGui3:FindFirstChild("TouchdownScoresTextOne")
            end
        end
    else
        BridgeDuelTouchdownPopupGui3 = PlayerGui
    end

    local BridgeDuelTouchdownPopupGui4

    if PlayerGui ~= nil then
        BridgeDuelTouchdownPopupGui4 = PlayerGui:FindFirstChild("BridgeDuelTouchdownPopupGui")

        if BridgeDuelTouchdownPopupGui4 ~= nil then
            BridgeDuelTouchdownPopupGui4 = BridgeDuelTouchdownPopupGui4:FindFirstChild("BridgeDuelTouchdownScoresPopup")

            if BridgeDuelTouchdownPopupGui4 ~= nil then
                BridgeDuelTouchdownPopupGui4 = BridgeDuelTouchdownPopupGui4:FindFirstChild("TouchdownScoresTextDash")
            end
        end
    else
        BridgeDuelTouchdownPopupGui4 = PlayerGui
    end

    if PlayerGui ~= nil then
        PlayerGui = PlayerGui:FindFirstChild("BridgeDuelTouchdownPopupGui")

        if PlayerGui ~= nil then
            PlayerGui = PlayerGui:FindFirstChild("BridgeDuelTouchdownScoresPopup")

            if PlayerGui ~= nil then
                PlayerGui = PlayerGui:FindFirstChild("TouchdownScoresTextTwo")
            end
        end
    end

    local t4 = {
        BridgeDuelTouchdownPopupGui3,
        BridgeDuelTouchdownPopupGui4,
        PlayerGui
    }

    TweenService:Create(BridgeDuelTouchdownPopupGui2, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
        TextStrokeTransparency = 0,
        TextTransparency = 0
    }):Play()

    local function v9(p17) -- line: 221
        -- upvalues: TweenService (copy)
        TweenService:Create(p17, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
            TextStrokeTransparency = 0,
            TextTransparency = 0
        }):Play()
    end

    for v10, v11 in t4 do
        v9(v11, v10 - 1, t4)
    end

    local lightBlue, orange = TeamColorHex.lightBlue, TeamColorHex.orange

    if v8.id == "1" then
        local delay = task.delay
        local BridgeDuelTouchdownPopupGui = BridgeDuelTouchdownPopupGui3

        delay(1.5, function() -- line: 234
            -- upvalues: p16 (copy), lightBlue (copy), BridgeDuelTouchdownPopupGui (copy), ColorUtil (copy), TweenService (copy)
            local v12 = TweenService:Create(BridgeDuelTouchdownPopupGui, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                TextStrokeTransparency = 1,
                TextTransparency = 1
            })

            v12.Completed:Connect(function() -- line: 239
                -- upvalues: p16 (copy), lightBlue (copy), BridgeDuelTouchdownPopupGui (copy), ColorUtil (copy)
                BridgeDuelTouchdownPopupGui.Text = "<font color=\"" .. ColorUtil.richTextColor(ColorUtil.hexColor(lightBlue)) .. "\">" .. tostring(p16[1]) .. "</font>"
            end)
            v12:Play()
        end)
        task.delay(2, function() -- line: 244
            -- upvalues: BridgeDuelTouchdownPopupGui (copy), TweenService (copy)
            TweenService:Create(BridgeDuelTouchdownPopupGui, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                TextStrokeTransparency = 0,
                TextTransparency = 0
            }):Play()
        end)
    else
        local delay = task.delay
        local PlayerGui2 = PlayerGui

        delay(1.5, function() -- line: 252
            -- upvalues: p16 (copy), orange (copy), PlayerGui2 (copy), ColorUtil (copy), TweenService (copy)
            local v15 = TweenService:Create(PlayerGui2, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                TextStrokeTransparency = 1,
                TextTransparency = 1
            })

            v15.Completed:Connect(function() -- line: 257
                -- upvalues: p16 (copy), orange (copy), PlayerGui2 (copy), ColorUtil (copy)
                PlayerGui2.Text = "<font color=\"" .. ColorUtil.richTextColor(ColorUtil.hexColor(orange)) .. "\">" .. tostring(p16[2]) .. "</font>"
            end)
            v15:Play()
        end)
        task.delay(2, function() -- line: 262
            -- upvalues: PlayerGui2 (copy), TweenService (copy)
            TweenService:Create(PlayerGui2, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                TextStrokeTransparency = 0,
                TextTransparency = 0
            }):Play()
        end)
    end

    task.delay(4, function() -- line: 270
        -- upvalues: BridgeDuelTouchdownPopupGui2 (ref), t4 (copy), TweenService (copy)
        local v18 = TweenService:Create(BridgeDuelTouchdownPopupGui2, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
            TextStrokeTransparency = 1,
            TextTransparency = 1
        })

        local function v19(p18) -- line: 275
            -- upvalues: TweenService (copy)
            TweenService:Create(p18, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                TextStrokeTransparency = 1,
                TextTransparency = 1
            }):Play()
        end

        for v20, v21 in t4 do
            v19(v21, v20 - 1, t4)
        end

        v18:Play()
    end)
end

function self.hideTouchdownPopup(_) -- line: 288
    -- upvalues: Flamework (copy)
    if Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):isAppOpen("BridgeDuelTouchdownPopupGui") then
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("BridgeDuelTouchdownPopupGui")
    end
end

KnitClient.CreateController(self.new())

return nil
