-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local RandomUtil, AudioManager, WatchCharacter = out.RandomUtil, out.AudioManager, out.WatchCharacter
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local MaterialService, Players = services.MaterialService, services.Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local ViewmodelMode = RuntimeLib.import(script, script.Parent.Parent.Parent, "global", "viewmodel", "viewmodel-mode").ViewmodelMode
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AbilityMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-meta").AbilityMeta
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local FireworkType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "firework", "firework-effect-type").FireworkType
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local SceneKey = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "scene", "scene-key").SceneKey
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local HalloweenAbilityInitialSelectionApp = RuntimeLib.import(script, script.Parent, "ui", "halloween-ability-initial-selection-app").HalloweenAbilityInitialSelectionApp
local HalloweenAbilityTreeApp = RuntimeLib.import(script, script.Parent, "ui", "halloween-ability-tree-app").HalloweenAbilityTreeApp
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 31
        return "Halloween2024EventController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 37
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 41
    -- upvalues: GameKnitController (copy), GameType (copy)
    GameKnitController.constructor(p1, { GameType.HALLOWEEN_2024_EVENT })
    p1.Name = "Halloween2024EventController"
end

function self.KnitStart(p2) -- line: 45
    -- upvalues: GameKnitController (copy)
    GameKnitController.KnitStart(p2)
end

function self.onGameInit(p3) -- line: 48
    -- upvalues: RuntimeLib (copy), Flamework (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), KnitClient2 (copy), MaterialService (copy), ClientSyncEvents (copy), ViewmodelMode (copy), AbilityId (copy), AbilityMeta (copy), FireworkType (copy), default (copy), SceneKey (copy), GameSound (copy), HalloweenAbilityInitialSelectionApp (copy), HalloweenAbilityTreeApp (copy)
    p3:hideNametags()
    KnitClient2.Controllers.ViewmodelController:setViewModelMode(ViewmodelMode.SHOW_ARMS)
    MaterialService:SetBaseMaterialOverride(Enum.Material.Ground, "")
    default.Client:Get("WinHalloweenEvent"):Connect(function(p4) -- line: 54
        -- upvalues: p3 (copy), RuntimeLib (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), FireworkType (copy), GameSound (copy)
        RuntimeLib.try(function() -- line: 55
            -- upvalues: KnitClient (copy)
            KnitClient.Controllers.Halloween2024Stage3SceneController:disableMusic()
        end, function(p5) -- line: 57
            warn(p5)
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
                local function v4(p6) -- line: 75
                    local Character = p6.Character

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

                for v5, v6 in p4 do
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
                    task.spawn(function() -- line: 97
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
    ClientSyncEvents.SceneLoadingScreenEnd:connect(function(p7) -- line: 122
        -- upvalues: Flamework (copy), AbilityId (copy), AbilityMeta (copy), SceneKey (copy), HalloweenAbilityInitialSelectionApp (copy), HalloweenAbilityTreeApp (copy)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.HALLOWEEN_VIEW_ABILITIES, AbilityMeta[AbilityId.HALLOWEEN_VIEW_ABILITIES].triggerConfig)

        if p7.sceneActivatedFrom == SceneKey.HALLOWEEN_2024_STAGE_1 then
            task.delay(6, function() -- line: 127
                -- upvalues: Flamework (copy), HalloweenAbilityInitialSelectionApp (copy)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
                    appId = "HalloweenAbilityInitialSelectionApp",
                    app = HalloweenAbilityInitialSelectionApp
                }, {})
            end)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
                appId = "HalloweenAbilityTreeApp",
                app = HalloweenAbilityTreeApp
            }, {})
        end
    end)
end

function self.hideNametags(_) -- line: 140
    -- upvalues: WatchCharacter (copy), EntityUtil (copy)
    WatchCharacter(function(p9, _) -- line: 141
        -- upvalues: EntityUtil (copy)
        local v12 = EntityUtil:getEntity(p9)

        if v12 then
            v12:hideNametag()
        end
    end)
end

function self.enableFirstPersonMode(_) -- line: 148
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

function self.disableFirstPersonMode(_) -- line: 159
    -- upvalues: KnitClient (copy), Players (copy)
    KnitClient.Controllers.MobileShiftLockController:blockShiftLock(false)
    Players.LocalPlayer.CameraMaxZoomDistance = 14
    task.delay(5, function() -- line: 162
        -- upvalues: Players (copy)
        Players.LocalPlayer.CameraMinZoomDistance = 4
        task.delay(0.1, function() -- line: 164
            -- upvalues: Players (copy)
            Players.LocalPlayer.CameraMinZoomDistance = 0
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
