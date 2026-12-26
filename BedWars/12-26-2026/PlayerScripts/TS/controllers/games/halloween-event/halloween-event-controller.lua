-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local RandomUtil, AudioManager, WatchCharacter = out.RandomUtil, out.AudioManager, out.WatchCharacter
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local ViewmodelMode = RuntimeLib.import(script, script.Parent.Parent.Parent, "global", "viewmodel", "viewmodel-mode").ViewmodelMode
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local FireworkType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "firework", "firework-effect-type").FireworkType
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 21
        return "HalloweenEventController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 27
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 31
    -- upvalues: GameKnitController (copy), GameType (copy)
    GameKnitController.constructor(p1, { GameType.HALLOWEEN_EVENT })
    p1.Name = "HalloweenEventController"
end

function self.KnitStart(p2) -- line: 35
    -- upvalues: GameKnitController (copy)
    GameKnitController.KnitStart(p2)
end

function self.onGameInit(p3) -- line: 38
    -- upvalues: RuntimeLib (copy), Flamework (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), FireworkType (copy), default (copy), GameSound (copy)
    default.Client:Get("WinHalloweenEvent"):Connect(function(p4) -- line: 40
        -- upvalues: p3 (copy), RuntimeLib (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), FireworkType (copy), GameSound (copy)
        RuntimeLib.try(function() -- line: 41
            -- upvalues: KnitClient (copy)
            KnitClient.Controllers.SkeletonBossSceneController:disableMusic()
        end, function(p5) -- line: 43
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
                local function v4(p6) -- line: 61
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
                    task.spawn(function() -- line: 83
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
    p3:hideNametags()
    p3:enableFirstPersonMode()
    KnitClient.Controllers.ConsumableController:setDisplayBoostList(false)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("ConsumableBoostList")
end

function self.hideNametags(_) -- line: 113
    -- upvalues: WatchCharacter (copy), EntityUtil (copy)
    WatchCharacter(function(p8, _) -- line: 114
        -- upvalues: EntityUtil (copy)
        local v12 = EntityUtil:getEntity(p8)

        if v12 then
            v12:hideNametag()
        end
    end)
end

function self.enableFirstPersonMode(_) -- line: 121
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

function self.disableFirstPersonMode(_) -- line: 132
    -- upvalues: KnitClient (copy), Players (copy)
    KnitClient.Controllers.MobileShiftLockController:blockShiftLock(false)
    Players.LocalPlayer.CameraMaxZoomDistance = 14
    task.delay(5, function() -- line: 135
        -- upvalues: Players (copy)
        Players.LocalPlayer.CameraMinZoomDistance = 4
        task.delay(0.1, function() -- line: 137
            -- upvalues: Players (copy)
            Players.LocalPlayer.CameraMinZoomDistance = 0
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
