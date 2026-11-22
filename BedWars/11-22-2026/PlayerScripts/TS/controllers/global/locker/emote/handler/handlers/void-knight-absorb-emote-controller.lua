-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedWarsAudioBuses = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "audio", "bedwars-audio-buses").BedWarsAudioBuses
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local scalePart = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "scale-model", "out").scalePart
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, TweenService, Workspace = services.ReplicatedStorage, services.TweenService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local ItemUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-util").ItemUtil
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local EmoteHandler = RuntimeLib.import(script, script.Parent.Parent, "emote-handler").EmoteHandler
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 25
        return "VoidKnightDevourEmoteController"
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
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "VoidKnightDevourEmoteController"
end

function self.KnitStart(p2) -- line: 39
    -- upvalues: BedWarsAudioBuses (copy), default (copy), AudioManager (copy), KnitClient (copy), scalePart (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), KnitController (copy), AnimationType (copy), ItemType (copy), ItemUtil (copy), EmoteType (copy), GameSound (copy), EffectUtil (copy), WeldUtil (copy), EmoteHandler (copy)
    KnitController.KnitStart(p2)

    local EmoteHandlerController = KnitClient.Controllers.EmoteHandlerController
    local VOID_HUNTER_ABSORB = EmoteType.VOID_HUNTER_ABSORB
    local self = setmetatable({}, {
        __tostring = function() -- __tostring | line: 47
            return "Anonymous"
        end,
        __index = EmoteHandler
    })

    self.__index = self

    function self.new(...) -- line: 53
        -- upvalues: self (copy)
        local self2 = setmetatable({}, self)

        return self2:constructor(...) or self2
    end

    function self.constructor(p3, ...) -- line: 57
        -- upvalues: EmoteHandler (copy)
        EmoteHandler.constructor(p3, ...)
    end

    function self.onEnable(p4, p5, p6, _, p8) -- line: 60
        -- upvalues: BedWarsAudioBuses (copy), default (copy), AudioManager (copy), scalePart (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), AnimationType (copy), ItemType (copy), ItemUtil (copy), GameSound (copy), EffectUtil (copy), WeldUtil (copy)
        local v5 = ItemUtil.createItemInstance(ItemType.NOCTIUM_BLADE_4, 1)
        local Descendants = v5:GetDescendants()

        local function v6(p9) -- line: 63
            if p9:IsA("MeshPart") then
                p9.Transparency = 1
            end

            if p9:IsA("Beam") then
                p9.Enabled = false
            end
        end

        for v7, v8 in Descendants do
            local _ = v7 - 1

            if v8:IsA("MeshPart") then
                v8.Transparency = 1
            end

            if v8:IsA("Beam") then
                v8.Enabled = false
            end
        end

        v5.Parent = p6
        WeldUtil:weldAccessory(p6, v5)
        p8:GiveTask(v5)
        task.delay(4, function() -- line: 77
            -- upvalues: p8 (copy)
            p8:DoCleaning()
        end)
        p8:GiveTask(p4:watchEmoteAnimation(p5, p6, AnimationType.WINTER_BOSS_RAISE_AXE, function(p10) -- line: 82
            -- upvalues: p6 (copy), p8 (copy), v5 (copy), BedWarsAudioBuses (copy), default (copy), AudioManager (copy), scalePart (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), ItemType (copy), GameSound (copy), EffectUtil (copy)
            p8:GiveTask(task.spawn(function() -- line: 83
                -- upvalues: p10 (copy), p6 (copy), p8 (copy), v5 (copy), BedWarsAudioBuses (copy), default (copy), AudioManager (copy), scalePart (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), ItemType (copy), GameSound (copy), EffectUtil (copy)
                local v9 = v5:WaitForChild("Handle", 3)

                if v9 then
                    v9.CanCollide = false

                    local n1 = 0

                    task.wait(0.6)

                    while true do
                        if n1 < 10 then
                            local v11 = p6.PrimaryPart.Position + Vector3.new(math.random(-20, 20), -6, math.random(-20, 20))
                            local v12 = if n1 % 2 == 0 then ItemType.EMERALD else ItemType.IRON
                            local v13 = ReplicatedStorage:WaitForChild("Items", 10)

                            if not v13 then
                                break
                            end

                            local v14 = v13:FindFirstChild(v12)

                            if v14 ~= nil then
                                v14 = v14:WaitForChild("Handle", 1)

                                if v14 ~= nil then
                                    v14 = v14:Clone()
                                end
                            end

                            if v14 then
                                scalePart(v14, 0.5)
                                v14.Anchored = true
                                v14.Parent = Workspace
                                v14.CanCollide = false
                                p8:GiveTask(v14)
                                v14:PivotTo(CFrame.new(v11))

                                local v15 = TweenService:Create(v14, TweenInfo.new(0.6), {
                                    Position = v9.Position
                                })

                                v15:Play()

                                local Completed = v15.Completed
                                local v16 = v14

                                Completed:Connect(function() -- line: 121
                                    -- upvalues: v9 (copy), n1 (ref), v16 (copy), BedWarsAudioBuses (copy), AudioManager (copy), GameSound (copy)
                                    v16:Destroy()
                                    v9.Transparency = math.max(v9.Transparency - 0.05, 0)
                                    v9.Transparency = 0

                                    for v18, descendant in (v9:GetDescendants()) do
                                        local _ = v18 - 1

                                        if descendant:IsA("MeshPart") then
                                            descendant.Transparency = math.max(v9.Transparency - 0.1, 0)

                                            if n1 == 9 then
                                                descendant.Transparency = 0
                                            end
                                        end

                                        if n1 == 9 and descendant:IsA("Beam") then
                                            descendant.Enabled = true
                                        end
                                    end

                                    if n1 % 3 == 0 and n1 < 9 then
                                        AudioManager:playAudio(GameSound.VOID_KNIGHT_CONSUME, {
                                            position = v9.Position,
                                            bus = BedWarsAudioBuses.EMOTE_MUSIC
                                        })
                                    end
                                end)
                            end

                            if n1 == 9 then
                                local clone = ReplicatedStorage.Assets.Effects.VoidKnightLevelUpEffect:Clone()

                                clone.Position = v9.Position
                                clone.Parent = Workspace
                                p10:AdjustSpeed(0)
                                task.delay(0.5, function() -- line: 155
                                    -- upvalues: p10 (copy)
                                    p10:AdjustSpeed(1)
                                end)
                                AudioManager:playAudio(GameSound.VOID_KNIGHT_LEVEL_UP_4, {
                                    position = v9.Position,
                                    bus = BedWarsAudioBuses.EMOTE_MUSIC
                                })
                                EffectUtil:playEffects({
                                    clone
                                }, nil, {
                                    particleMultiplier = 0.5,
                                    sizeMultiplier = 0.5
                                })
                                task.delay(3, function() -- line: 166
                                    -- upvalues: clone (copy)
                                    clone:Destroy()
                                end)
                            end

                            n1 += 1
                            task.wait(0.1)
                            continue
                        end

                        return
                    end

                    default.Warn("[VoidKnightDevourEmoteController] Missing ReplicatedStorage.Items")
                end

                return nil
            end))
        end))
    end

    function self.onDisable(_, _, _, _) -- line: 176
    end

    EmoteHandlerController:registerHandler(VOID_HUNTER_ABSORB, self)
end

KnitClient.CreateController(self.new())

return nil
