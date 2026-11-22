-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local RandomUtil, AudioManager, WatchCharacter = out.RandomUtil, out.AudioManager, out.WatchCharacter
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local MaterialService, Players, TweenService = services.MaterialService, services.Players, services.TweenService
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local ViewmodelMode = RuntimeLib.import(script, script.Parent.Parent.Parent, "global", "viewmodel", "viewmodel-mode").ViewmodelMode
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AbilityMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-meta").AbilityMeta
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local FireworkType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "firework", "firework-effect-type").FireworkType
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local HalloweenKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2025", "halloween-2025-kits").HalloweenKit
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local SceneKey = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "scene", "scene-key").SceneKey
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local HalloweenAbilityInitialSelectionApp = RuntimeLib.import(script, script.Parent, "ui", "halloween-ability-initial-selection-app").HalloweenAbilityInitialSelectionApp
local CLASS_SELECTION_HIDE_TRANSITION_TIME = RuntimeLib.import(script, script.Parent, "ui", "halloween-ability-selection-constants").CLASS_SELECTION_HIDE_TRANSITION_TIME
local HalloweenAbilityTreeApp = RuntimeLib.import(script, script.Parent, "ui", "halloween-ability-tree-app").HalloweenAbilityTreeApp
local playHalloweenXpEffect = RuntimeLib.import(script, script.Parent, "effects", "halloween-xp-effect").playHalloweenXpEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 33
        return "Halloween2025EventController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 39
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 43
    -- upvalues: GameKnitController (copy), GameType (copy)
    GameKnitController.constructor(p1, { GameType.HALLOWEEN_2025_EVENT_PVE })
    p1.Name = "Halloween2025EventController"
    p1.abilityMounted = false
    p1.selectionGeneration = 0
end

function self.KnitStart(p2) -- line: 49
    -- upvalues: GameKnitController (copy)
    GameKnitController.KnitStart(p2)
end

function self.onGameInit(p3) -- line: 52
    -- upvalues: RuntimeLib (copy), Flamework (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), MaterialService (copy), ClientSyncEvents (copy), ViewmodelMode (copy), AbilityId (copy), AbilityMeta (copy), FireworkType (copy), default (copy), SceneKey (copy), GameSound (copy), HalloweenAbilityInitialSelectionApp (copy), HalloweenAbilityTreeApp (copy), playHalloweenXpEffect (copy)
    default.Client:GetNamespace("Halloween2025Remotes"):Get("ExperienceGained"):Connect(function(p4) -- line: 54
        -- upvalues: playHalloweenXpEffect (copy)
        playHalloweenXpEffect(p4.position, p4.experience, p4.fromCrystal)
    end)
    p3:hideNametags()
    p3:enableFirstPersonMode()
    KnitClient.Controllers.ViewmodelController:setViewModelMode(ViewmodelMode.SHOW_ARMS)
    MaterialService:SetBaseMaterialOverride(Enum.Material.Ground, "")
    default.Client:Get("WinHalloweenEvent"):Connect(function(p5) -- line: 62
        -- upvalues: p3 (copy), RuntimeLib (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), FireworkType (copy), GameSound (copy)
        RuntimeLib.try(function() -- line: 63
            -- upvalues: KnitClient (copy)
            KnitClient.Controllers.Halloween2024Stage3SceneController:disableMusic()
        end, function(p6) -- line: 65
            warn(p6)
        end)
        AudioManager:playAudio(GameSound.HALLOWEEN_LTM_WIN)
        p3:disableFirstPersonMode()

        local n1 = 0
        local v3 = false

        while true do
            if v3 then
                n1 += 1
            else
                v3 = true
            end

            if n1 < 12 then
                local function v4(p7) -- line: 83
                    local Character = p7.Character

                    if Character ~= nil then
                        Character = Character.PrimaryPart

                        if Character ~= nil then
                            Character = Character.Position
                        end
                    end

                    return Character
                end

                local t4 = {}
                local n2 = 0

                for v5, v6 in p5 do
                    local _ = v5 - 1
                    local Character = v6.Character

                    if Character ~= nil then
                        Character = Character.PrimaryPart

                        if Character ~= nil then
                            Character = Character.Position
                        end
                    end

                    if Character ~= nil then
                        n2 += 1
                        t4[n2] = Character
                    end
                end

                for _, v7 in t4 do
                    task.spawn(function() -- line: 105
                        -- upvalues: v7 (copy), RandomUtil (copy), KnitClient (copy), FireworkType (copy)
                        local n3 = 0
                        local v8 = false

                        while true do
                            if v8 then
                                n3 += 1
                            else
                                v8 = true
                            end

                            if n3 < 3 then
                                KnitClient.Controllers.FireworkController:playFireworkEffect(v7 + Vector3.new((math.random() - 0.5) * 30, 30, (math.random() - 0.5) * 30), RandomUtil.fromList(FireworkType.NORMAL, FireworkType.SPARKS))
                                task.wait(0.2)
                                continue
                            end

                            break
                        end
                    end)
                end

                task.wait(2.5)
                continue
            end

            break
        end
    end)
    ClientSyncEvents.SceneLoadingScreenStart:connect(function() -- line: 130
        -- upvalues: p3 (copy), Flamework (copy)
        p3.selectionGeneration += 1
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("HalloweenAbilityInitialSelectionApp")
    end)
    ClientSyncEvents.SceneLoadingScreenEnd:connect(function(p8) -- line: 134
        -- upvalues: p3 (copy), Flamework (copy), AbilityId (copy), AbilityMeta (copy), SceneKey (copy), HalloweenAbilityInitialSelectionApp (copy), HalloweenAbilityTreeApp (copy)
        if not p3.abilityMounted then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.HALLOWEEN_VIEW_ABILITIES, AbilityMeta[AbilityId.HALLOWEEN_VIEW_ABILITIES].triggerConfig)
            p3.abilityMounted = true
        end

        if p8.sceneActivatedFrom ~= SceneKey.HALLOWEEN_2024_STAGE_1 then
            return
        end

        local selectionGeneration = p3.selectionGeneration

        task.delay(6, function() -- line: 143
            -- upvalues: selectionGeneration (copy), p3 (copy), Flamework (copy), HalloweenAbilityInitialSelectionApp (copy)
            if selectionGeneration ~= p3.selectionGeneration then
                return nil
            end

            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
                appId = "HalloweenAbilityInitialSelectionApp",
                app = HalloweenAbilityInitialSelectionApp
            }, {})
        end)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
            appId = "HalloweenAbilityTreeApp",
            app = HalloweenAbilityTreeApp
        }, {})
    end)
end

function self.hideScreensForClassSelection(_, p10) -- line: 159
    -- upvalues: Players (copy), TweenService (copy), CLASS_SELECTION_HIDE_TRANSITION_TIME (copy)
    local PlayerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")

    if not PlayerGui then
        return function() -- line: 162
        end
    end

    local t5 = {}
    local v12 = false

    local function v13(p11) -- line: 166
        -- upvalues: p10 (copy), t5 (copy), v12 (ref), TweenService (copy), CLASS_SELECTION_HIDE_TRANSITION_TIME (copy)
        if v12 or not p11:IsA("GuiObject") or not p11.Visible or t5[p11] ~= nil then
            return nil
        end

        local Parent = p11.Parent

        if not (if Parent == nil then Parent else Parent:IsA("ScreenGui")) or Parent == p10 or Parent.DisplayOrder >= 1000 then
            return nil
        end

        local Position = p11.Position
        local v14 = UDim2.new(0, 0, if Position.Y.Scale < 0.5 then -1.2 else 1.2, 0)
        local v15 = TweenService:Create(p11, TweenInfo.new(CLASS_SELECTION_HIDE_TRANSITION_TIME, Enum.EasingStyle.Quad), {
            Position = Position + v14
        })

        t5[p11] = {
            position = Position,
            tween = v15
        }
        v15:Play()
        task.delay(CLASS_SELECTION_HIDE_TRANSITION_TIME, function() -- line: 200
            -- upvalues: p11 (copy), v12 (ref)
            if not v12 and p11.Parent then
                p11.Visible = false
            end
        end)
    end

    local connection = PlayerGui.DescendantAdded:Connect(v13)

    for _, child in PlayerGui:GetChildren() do
        if child:IsA("ScreenGui") then
            for _, child in child:GetChildren() do
                v13(child)
            end
        end
    end

    return function() -- line: 214
        -- upvalues: PlayerGui (copy), t5 (copy), v12 (ref), connection (copy), TweenService (copy), CLASS_SELECTION_HIDE_TRANSITION_TIME (copy)
        if v12 then
            return nil
        end

        v12 = true
        connection:Disconnect()

        for v16, v17 in t5 do
            v17.tween:Cancel()

            if v16:IsDescendantOf(PlayerGui) then
                v16.Visible = true
                TweenService:Create(v16, TweenInfo.new(CLASS_SELECTION_HIDE_TRANSITION_TIME, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Position = v17.position
                }):Play()
            end
        end

        table.clear(t5)
    end
end

function self.observePlayerKits(_, p13) -- line: 233
    -- upvalues: Players (copy), HalloweenKit (copy)
    local function v18() -- line: 234
        -- upvalues: p13 (copy), Players (copy), HalloweenKit (copy)
        local t7 = {}

        for _, player in Players:GetPlayers() do
            local HalloweenKit2 = player:GetAttribute("HalloweenKit")

            if HalloweenKit2 ~= nil and HalloweenKit2 ~= HalloweenKit.NONE then
                local v19 = t7[HalloweenKit2] or {}

                table.insert(v19, player)
                t7[HalloweenKit2] = v19
            end
        end

        p13(t7)
    end

    local t8 = {}

    for v20, player in (Players:GetPlayers()) do
        local _ = v20 - 1

        t8[player] = player:GetAttributeChangedSignal("HalloweenKit"):Connect(v18)
    end

    local connection = Players.PlayerAdded:Connect(function(p14) -- line: 257
        -- upvalues: v18 (copy), t8 (copy)
        t8[p14] = p14:GetAttributeChangedSignal("HalloweenKit"):Connect(v18)
        v18()
    end)
    local connection2 = Players.PlayerRemoving:Connect(function(p15) -- line: 261
        -- upvalues: v18 (copy), t8 (copy)
        local v21 = t8[p15]

        if v21 ~= nil then
            v21:Disconnect()
        end

        t8[p15] = nil
        task.defer(v18)
    end)

    v18()

    return function() -- line: 273
        -- upvalues: t8 (copy), connection (copy), connection2 (copy)
        connection:Disconnect()
        connection2:Disconnect()

        local function v22(p16) -- line: 276
            return p16:Disconnect()
        end

        for _, v23 in t8 do
            v23:Disconnect()
        end

        table.clear(t8)
    end
end

function self.hideNametags(_) -- line: 285
    -- upvalues: WatchCharacter (copy), EntityUtil (copy)
    WatchCharacter(function(p18, _) -- line: 286
        -- upvalues: EntityUtil (copy)
        local v24 = EntityUtil:getEntity(p18)

        if v24 then
            v24:hideNametag()
        end
    end)
end

function self.enableFirstPersonMode(_) -- line: 293
    -- upvalues: KnitClient (copy), Players (copy), ViewmodelMode (copy)
    KnitClient.Controllers.MobileShiftLockController:blockShiftLock(true)
    KnitClient.Controllers.FootstepsController.footstepModifier:addModifier({
        localVolumeMultiplier = 5,
        localFootstepFrequency = 0.13513513513513511
    })
    KnitClient.Controllers.ScreenWobbleController:enableScreenWobble()
    KnitClient.Controllers.ViewmodelController:setViewModelMode(ViewmodelMode.SHOW_ARMS)
    Players.LocalPlayer.CameraMinZoomDistance = 0
    Players.LocalPlayer.CameraMaxZoomDistance = 0
end

function self.disableFirstPersonMode(_) -- line: 304
    -- upvalues: KnitClient (copy), Players (copy)
    KnitClient.Controllers.MobileShiftLockController:blockShiftLock(false)
    Players.LocalPlayer.CameraMaxZoomDistance = 14
    task.delay(5, function() -- line: 307
        -- upvalues: Players (copy)
        Players.LocalPlayer.CameraMinZoomDistance = 4
        task.delay(0.1, function() -- line: 309
            -- upvalues: Players (copy)
            Players.LocalPlayer.CameraMinZoomDistance = 0
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
