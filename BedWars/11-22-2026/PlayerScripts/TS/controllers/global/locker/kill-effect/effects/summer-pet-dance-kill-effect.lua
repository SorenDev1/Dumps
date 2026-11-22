-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, DeviceUtil, GameQueryUtil, RandomUtil = out.AudioCategory, out.DeviceUtil, out.GameQueryUtil, out.RandomUtil
local AudioManager = out.AudioManager
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local InCubic, OutCubic, OutExpo = v1.InCubic, v1.OutCubic, v1.OutExpo
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EventType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-metadata").EventType
local Summer2024EventConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "events", "summer-2024", "summer-event-2024-config").Summer2024EventConfig
local GlobalTeamKey = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "global-teams", "global-teams-types").GlobalTeamKey
local PetMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "pet", "pet-meta").PetMeta
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local ModelUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "model-util").ModelUtil
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 32
        return "SummerPetDanceKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 38
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 42
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, p2)
    KillEffect.setPlayDefaultKillEffect(p1, false)
end

function self.onKill(p3, _, p5, p6) -- line: 46
    -- upvalues: AudioCategory (copy), DeviceUtil (copy), GameQueryUtil (copy), RandomUtil (copy), AudioManager (copy), InCubic (copy), OutCubic (copy), OutExpo (copy), default (copy), Maid (copy), make (copy), Workspace (copy), default2 (copy), ClientStore (copy), AnimationType (copy), GameAnimationUtil (copy), EventType (copy), Summer2024EventConfig (copy), GlobalTeamKey (copy), PetMeta (copy), GameSound (copy), ModelUtil (copy), KillEffect (copy)
    local v4 = Maid.new()

    KillEffect.hideCharacter(p3, p5)

    local t4 = {
        GlobalTeamKey.SUMMER_2024_CRAB,
        GlobalTeamKey.SUMMER_2024_TURTLE
    }
    local v5

    if DeviceUtil.isHoarceKat() then
        v5 = GlobalTeamKey.SUMMER_2024_CRAB
    else
        v5 = ClientStore:getState().Event.profileData.events[EventType.SUMMER_2024]

        if v5 ~= nil then
            v5 = v5.globalTeamKey
        end

        if v5 == nil then
            v5 = RandomUtil.randomArraySelectN(t4, 1)[1]
        end
    end

    if v5 and table.find(t4, v5) ~= nil then
        local pet = Summer2024EventConfig.teamToPet[v5].pet
        local clone = PetMeta[pet].model:Clone()

        if clone ~= nil and clone.PrimaryPart ~= nil then
            local v6 = p6 * CFrame.Angles(0, -3.141592653589793, 0)

            clone:PivotTo(v6)

            local Character = p3.killerPlayer.Character

            if Character ~= nil then
                Character = Character:GetPivot().Position
            end

            local _CFrame = CFrame
            local v7 = p6.Position + Vector3.new(0, 3, 0)
            local v8 = if Character then Vector3.new(Character.X, p6.Y, Character.Z) else p6.Position + Vector3.new(0, 3, 0)
            local v9 = _CFrame.lookAt(v7, v8)

            if clone.PrimaryPart then
                clone.PrimaryPart.Anchored = true
            end

            clone:ScaleTo(1E-05)
            GameQueryUtil:setQueryIgnored(clone, true)
            clone.Parent = Workspace
            v4:GiveTask(clone)

            local AnimationController = clone:FindFirstChildWhichIsA("AnimationController")

            if AnimationController ~= nil then
                AnimationController = AnimationController:FindFirstChildWhichIsA("Animator")
            end

            local v10 = AnimationController or make("Animator", {
                Parent = clone:FindFirstChildWhichIsA("AnimationController")
            })

            if v10 ~= nil then
                v10 = v10:LoadAnimation(GameAnimationUtil:getAnimation(if v5 == GlobalTeamKey.SUMMER_2024_CRAB then AnimationType.CRAB_DANCE else AnimationType.TURTLE_DANCE))
            end

            if v10 then
                v10.Looped = true
                v10:Play()
                v4:GiveTask((AudioManager:playAudio(GameSound.LOBBY_MUSIC_SUMMER, {
                    volumeMultiplier = 2,
                    position = v6.Position,
                    category = AudioCategory.COSMETICS
                })))
                default2(1, OutCubic, function(p7) -- line: 140
                    -- upvalues: clone (copy)
                    local PrimaryPart = clone.PrimaryPart

                    if PrimaryPart then
                        PrimaryPart:PivotTo(p7)
                    end
                end, v6, v9)
                ModelUtil.tweenModelSizeScaleTo(clone, 0.7, InCubic, 1.5)
                task.delay(3, function() -- line: 148
                    -- upvalues: v4 (copy), clone (copy), OutExpo (copy), ModelUtil (copy)
                    ModelUtil.tweenModelSizeScaleTo(clone, 0.6, OutExpo, 1E-05):andThen(function() -- line: 150
                        -- upvalues: v4 (copy)
                        v4:DoCleaning()
                    end)
                end)
            end

            return v4
        end

        default.Warn("Error creating pet {petType}. model not found", pet)
    end

    return v4
end

return self
