-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, TweenService, Workspace = services.Players, services.ReplicatedStorage, services.TweenService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "StaticController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 24
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 28
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "StaticController"
end

function self.KnitStart(p2) -- line: 32
    -- upvalues: AudioManager (copy), Players (copy), ReplicatedStorage (copy), TweenService (copy), KnitController (copy), default (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    default.Client:OnEvent("StaticHit", function(p3, p4) -- line: 34
        -- upvalues: p2 (copy), AudioManager (copy), Players (copy), ReplicatedStorage (copy), TweenService (copy), GameSound (copy)
        local t4 = {}

        for _, v3 in p3 do
            t4[v3] = {}
        end

        for _, v4 in p3 do
            local UpperTorso = v4:FindFirstChild("UpperTorso")

            if UpperTorso ~= nil then
                UpperTorso = UpperTorso:FindFirstChild("BodyFrontAttachment")
            end

            if UpperTorso then
                p2:playHitSpark(v4)

                local v5 = Players.LocalPlayer.Character == p4
                local STATIC_HIT = GameSound.STATIC_HIT
                local PrimaryPart

                if not v5 then
                    PrimaryPart = v4.PrimaryPart

                    if PrimaryPart ~= nil then
                        PrimaryPart = PrimaryPart.Position
                    end
                end

                local t5 = {
                    position = PrimaryPart
                }

                t5.rollOffMaxDistance = 80
                AudioManager:playAudio(STATIC_HIT, t5)

                for _, v6 in p3 do
                    if v6 ~= v4 and t4[v4][v6] == nil and t4[v6][v4] == nil then
                        t4[v4][v6] = true

                        local UpperTorso2 = v6:FindFirstChild("UpperTorso")

                        if UpperTorso2 ~= nil then
                            UpperTorso2 = UpperTorso2:FindFirstChild("BodyFrontAttachment")
                        end

                        if UpperTorso2 then
                            local StaticConnection = ReplicatedStorage.Assets.Effects.StaticConnection
                            local clone = StaticConnection.Beam1:Clone()
                            local clone2 = StaticConnection.Beam2:Clone()
                            local clone3 = StaticConnection.PointLight:Clone()

                            clone.Parent = UpperTorso
                            clone.Attachment0 = UpperTorso
                            clone.Attachment1 = UpperTorso2
                            clone2.Parent = UpperTorso
                            clone2.Attachment0 = UpperTorso
                            clone2.Attachment1 = UpperTorso2
                            clone3.Parent = UpperTorso
                            task.delay(0.24, function() -- line: 110
                                -- upvalues: clone (copy), clone2 (copy), clone3 (copy), TweenService (copy)
                                TweenService:Create(clone, TweenInfo.new(0.12), {
                                    Width0 = 0,
                                    Width1 = 0
                                }):Play()
                                TweenService:Create(clone2, TweenInfo.new(0.12), {
                                    Width0 = 0,
                                    Width1 = 0
                                }):Play()
                                task.wait(0.12)
                                clone:Destroy()
                                clone2:Destroy()
                                clone3:Destroy()
                            end)
                        end
                    end
                end
            end
        end
    end)
end

function self.playHitSpark(_, p6) -- line: 128
    -- upvalues: ReplicatedStorage (copy), Workspace (copy), EffectUtil (copy)
    local UpperTorso = p6:FindFirstChild("UpperTorso")

    if not UpperTorso then
        return nil
    end

    local clone = ReplicatedStorage.Assets.Effects.StaticHit:Clone()

    clone.Parent = Workspace
    clone.Anchored = false
    clone.CFrame = UpperTorso.CFrame
    clone.Lightning.Anchored = false
    clone.Lightning.CFrame = UpperTorso.CFrame
    EffectUtil:playEffects(clone:GetChildren(), p6)
    task.delay(0.2, function() -- line: 140
        -- upvalues: clone (copy)
        clone.Attachment.PointLight.Enabled = false
    end)
    task.delay(5, function() -- line: 143
        -- upvalues: clone (copy)
        clone:Destroy()
    end)
end

KnitClient.CreateController(self.new())

return nil
