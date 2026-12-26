-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, TweenService = services.Players, services.ReplicatedStorage, services.RunService, services.TweenService
local Workspace = services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BalanceFile = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "balance-file").BalanceFile
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 22
        return "TntWarsBalloonController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 28
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 32
    -- upvalues: make (copy), Workspace (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "TntWarsBalloonController"
    p1.TNTBalloonModelFolder = make("Folder", {
        Name = "TNTBalloons",
        Parent = Workspace
    })
end

function self.KnitStart(_) -- line: 40
    -- upvalues: AudioManager (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), TweenService (copy), Workspace (copy), BalanceFile (copy), default (copy), GameSound (copy), EffectUtil (copy)
    default.Client:OnEvent("CreatedTNTWarsBalloon", function(p3) -- line: 41
        -- upvalues: Maid (copy), ReplicatedStorage (copy), RunService (copy), TweenService (copy), Workspace (copy), BalanceFile (copy)
        local v3 = Maid.new()
        local clone = ReplicatedStorage.Assets.Misc.TNTWarsBalloon:Clone()

        clone.Parent = Workspace

        local hitbox, originVector3, targetVector3 = p3.hitbox, p3.originVector3, p3.targetVector3

        clone:PivotTo(CFrame.new(originVector3))

        for _, descendant in clone:GetDescendants() do
            task.spawn(function() -- line: 50
                -- upvalues: descendant (copy), TweenService (copy)
                if not descendant:IsA("BasePart") then
                    return
                end

                descendant.Transparency = 1
                TweenService:Create(descendant, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                    Transparency = 0
                }):Play()
            end)
        end

        local n1 = 0
        local TNT_WARS_BALLOON_TRAVEL_TIME = BalanceFile.TNT_WARS_BALLOON_TRAVEL_TIME

        v3:GiveTask(function() -- line: 61
            -- upvalues: clone (copy)
            if clone then
                clone:Destroy()
            end
        end)
        v3:GiveTask(RunService.Heartbeat:Connect(function(p4) -- line: 66
            -- upvalues: v3 (copy), clone (copy), originVector3 (copy), targetVector3 (copy), n1 (ref), TNT_WARS_BALLOON_TRAVEL_TIME (copy), BalanceFile (copy)
            if clone.Parent == nil or clone.PrimaryPart == nil then
                v3:DoCleaning()

                return nil
            end

            n1 += p4

            local v5 = math.clamp(n1 / TNT_WARS_BALLOON_TRAVEL_TIME, 0, 1)
            local v6 = originVector3:Lerp(targetVector3, v5)
            local v7 = CFrame.Angles(0, 6.283185307179586 * BalanceFile.TNT_WARS_BALLOON_NUMBER_ROTATIONS * v5, 0)

            clone:PivotTo(CFrame.new(v6) * v7)

            if n1 >= TNT_WARS_BALLOON_TRAVEL_TIME then
                v3:DoCleaning()

                return nil
            end
        end))
        hitbox.AncestryChanged:Connect(function() -- line: 86
            -- upvalues: v3 (copy)
            v3:DoCleaning()

            return nil
        end)
    end)
    default.Client:OnEvent("PoppedTNTWarsBalloon", function(p5) -- line: 91
        -- upvalues: AudioManager (copy), Players (copy), ReplicatedStorage (copy), GameSound (copy), EffectUtil (copy)
        local poppedVector3 = p5.poppedVector3

        if p5.shooter.Character == Players.LocalPlayer.Character then
            AudioManager:playAudio(GameSound.ARROW_HIT, {
                volumeMultiplier = 0.7,
                position = poppedVector3
            })
        end

        AudioManager:playAudio(GameSound.BALLOON_POP, {
            position = nil,
            volumeMultiplier = 3,
            playbackSpeedMultiplier = 0.9
        })

        local v9 = poppedVector3 + Vector3.new(0, 10, 0)
        local clone = ReplicatedStorage.Assets.Effects.PopEffectRed:Clone()

        clone:PivotTo(CFrame.new(v9))
        EffectUtil:playEffects({
            clone
        }, nil, {
            particleMultiplier = 2
        })
        task.delay(2, function() -- line: 111
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
