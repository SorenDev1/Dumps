-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, TweenService = services.Players, services.ReplicatedStorage, services.RunService, services.TweenService
local Workspace = services.Workspace
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local default3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local WindWalkerStatus = RuntimeLib.import(script, script.Parent, "ui", "wind-walker-status").WindWalkerStatus
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 34
        return "WindWalkerController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 40
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 44
    -- upvalues: Maid (copy), BedwarsKit (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.WIND_WALKER)
    p1.Name = "WindWalkerController"
    p1.hudMounted = false
    p1.jumpMaid = Maid.new()
    p1.doubleJumpActive = false
    p1.doubleJumpSoundLastPlay = 0
end

function self.onKitLocalActivated(p2, p3) -- line: 52
    -- upvalues: ClientSyncEvents (copy), default3 (copy)
    default3.Client:OnEvent("WindWalkerSpawned", function() -- line: 53
        -- upvalues: p2 (copy)
        if not p2.hudMounted then
            p2.hudMounted = true
            p2:mountHud()
        end
    end):andThen(function(p4) -- line: 58
        -- upvalues: p3 (copy)
        p3:GiveTask(p4)
    end)
    default3.Client:OnEvent("WindWalkerSpeedUpdate", function(p5) -- line: 61
        -- upvalues: p2 (copy), ClientSyncEvents (copy)
        ClientSyncEvents.WindWalkerOrbUpdate:fire(p5.orbCount)
        p2:updateSpeed(p5.multiplier)
        p2:updateJump(p5.orbCount)
    end):andThen(function(p6) -- line: 65
        -- upvalues: p3 (copy)
        p3:GiveTask(p6)
    end)
end

function self.onKitLocalDeactivated(_) -- line: 69
end

function self.onKitReplicationActivated(p8, p9) -- line: 71
    -- upvalues: make (copy), default3 (copy)
    default3.Client:OnEvent("WindWalkerEffect", function(p10) -- line: 72
        -- upvalues: p8 (copy), make (copy)
        local Character = p10.player.Character

        if not Character then
            return
        end

        local v3 = Character:WaitForChild("UpperTorso", 5)

        if not v3 then
            return nil
        end

        local v4 = v3:WaitForChild("BodyFrontAttachment", 3)

        if not v4 then
            return nil
        end

        local v5 = v3:WaitForChild("BodyBackAttachment", 3)

        if not v5 then
            return nil
        end

        local v6 = p8:getKitSkinMeta(p10.player)
        local effects

        if v6 ~= nil then
            effects = v6.effects

            if effects ~= nil then
                effects = effects.trail

                if effects ~= nil then
                    local Children = effects:GetChildren()

                    local function v7(p11) -- line: 95
                        return p11:IsA("Trail")
                    end

                    local t4 = {}
                    local n1 = 0

                    for v8, v9 in Children do
                        local _ = v8 - 1

                        if v9:IsA("Trail") == true then
                            n1 += 1
                            t4[n1] = v9
                        end
                    end

                    local function v10(p12) -- line: 108
                        return p12:Clone()
                    end

                    effects = table.create(#t4)

                    for v11, v12 in t4 do
                        local _ = v11 - 1

                        effects[v11] = v12:Clone()
                    end
                end
            end
        else
            effects = v6
        end

        if effects == nil then
            effects = {}
        end

        if v6 ~= nil then
            v6 = v6.effects

            if v6 ~= nil then
                v6 = v6.trail
            end
        end

        if not v6 then
            table.insert(effects, (make("Trail", {
                LightEmission = 0.5,
                Lifetime = 0.33,
                MaxLength = 50,
                Transparency = NumberSequence.new(0.75)
            })))
        end

        for v14, v15 in effects do
            local _ = v14 - 1

            v15:SetAttribute("FirstPersonVisible", false)
            v15.Attachment0 = v4
            v15.Attachment1 = v5
            v15.Parent = Character
        end
    end):andThen(function(p13) -- line: 152
        -- upvalues: p9 (copy)
        p9:GiveTask(p13)
    end)
    default3.Client:OnEvent("SpawnWindWalkerOrb", function(p14) -- line: 155
        -- upvalues: p8 (copy)
        p8:spawnOrb(p14.entity, p14.position)
    end):andThen(function(p15) -- line: 157
        -- upvalues: p9 (copy)
        p9:GiveTask(p15)
    end)
end

function self.onKitReplicationDeactivated(_) -- line: 161
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 163
end

function self.onAbilityUsed(_, _, _) -- line: 165
end

function self.mountHud(_) -- line: 167
    -- upvalues: src2 (copy), default (copy), Players (copy), WindWalkerStatus (copy)
    local v16 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

    if not v16 then
        default.Warn("Timed out waiting for " .. Players.LocalPlayer:GetFullName() .. ".PlayerGui")

        return nil
    end

    local v17 = v16:WaitForChild("StatusEffectHudScreen", 5)

    if not v17 then
        return nil
    end

    local v18 = v17:WaitForChild("StatusEffectHud", 5)

    if not v18 then
        return nil
    end

    src2.mount(src2.createElement(WindWalkerStatus), v18)
end

function self.updateSpeed(p24, p25) -- line: 184
    -- upvalues: KnitClient (copy)
    if p24.currentSpeedModifier then
        p24.currentSpeedModifier:Destroy()
    end

    if p25 == 1 then
        return nil
    end

    p24.currentSpeedModifier = KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
        moveSpeedMultiplier = p25
    })
end

function self.updateJump(p26, p27) -- line: 195
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient2 (copy), Players (copy), Workspace (copy)
    if not (p27 >= 5) or p26.doubleJumpActive then
        if p27 < 5 and p26.doubleJumpActive then
            p26.doubleJumpActive = false
            p26.jumpMaid:DoCleaning()
        end
    else
        p26.doubleJumpActive = true

        local v20 = KnitClient2.Controllers.JumpHeightController:getJumpModifier():addModifier({
            airJumps = 2
        })

        p26.jumpMaid:GiveTask(v20)

        local Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character = Character:FindFirstChildOfClass("Humanoid")
        end

        if Character then
            p26.jumpMaid:GiveTask(Character.StateChanged:Connect(function(p28, p29) -- line: 208
                -- upvalues: p26 (copy), AudioCategory (copy), AudioManager (copy), Players (copy), Workspace (copy)
                if p28 ~= Enum.HumanoidStateType.Freefall or p29 ~= Enum.HumanoidStateType.Jumping then
                    return nil
                end

                local ServerTimeNow = Workspace:GetServerTimeNow()

                if ServerTimeNow - p26.doubleJumpSoundLastPlay < 0.2 then
                    return nil
                end

                p26.doubleJumpSoundLastPlay = ServerTimeNow

                local v21 = p26:getKitSkinMeta(Players.LocalPlayer)

                if v21 ~= nil then
                    v21 = v21.sounds

                    if v21 ~= nil then
                        v21 = v21.doubleJump
                    end
                end

                if v21 == nil or #v21 < 1 then
                    return nil
                end

                AudioManager:playAudio(v21[math.random(0, #v21 - 1) + 1], {
                    category = AudioCategory.EFFECTS
                })
            end))
        end
    end
end

function self.spawnOrb(p30, p31, p32) -- line: 238
    -- upvalues: RuntimeLib (copy), AudioCategory (copy), AudioManager (copy), KnitClient (copy), Linear (copy), Maid (copy), make (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), TweenService (copy), Workspace (copy), default2 (copy), GameSound (copy), EffectUtil (copy)
    local UpperTorso = p31:FindFirstChild("UpperTorso")

    if UpperTorso ~= nil then
        UpperTorso = UpperTorso:FindFirstChild("BodyFrontAttachment")
    end

    if not UpperTorso then
        return
    end

    local v22 = Maid.new()
    local v23 = false

    v22:GiveTask(function() -- line: 247
        -- upvalues: v23 (ref)
        v23 = true
    end)

    local v24 = p31 == Players.LocalPlayer.Character
    local v25 = p30:getKitSkinMeta(Players.LocalPlayer)

    if v25 ~= nil then
        v25 = v25.sounds

        if v25 ~= nil then
            v25 = v25.orbSpawn
        end
    end

    if v25 == nil then
        v25 = GameSound.WIND_ORB_SPAWN
    end

    AudioManager:playAudio(v25, {
        position = if v24 then nil else p31:GetPivot().Position,
        category = AudioCategory.AMBIENCE
    })

    local v26 = ReplicatedStorage:WaitForChild("Assets", 10)

    if not v26 then
        return nil
    end

    local v27 = v26:WaitForChild("Misc", 3)

    if not v27 then
        return nil
    end

    local v28 = v27:WaitForChild("WindWalkerOrb", 3)

    if not v28 then
        return nil
    end

    local clone = v28:Clone()

    if not clone:WaitForChild("Spirit", 3) then
        return nil
    end

    clone:PivotTo(CFrame.new(p32))
    clone.Parent = Workspace
    v22:GiveTask(function() -- line: 302
        -- upvalues: clone (copy)
        if clone ~= nil then
            clone:Destroy()
        end
    end)

    local v29 = math.random() * 3.141592653589793 * 2
    local v32 = Vector3.new(math.cos(v29) * 3, 2, math.sin(v29) * 3)
    local v33 = default2(0.5, Linear, function(p33) -- line: 310
        -- upvalues: p32 (copy), clone (copy), v32 (copy)
        local v35 = p32:Lerp(p32 + v32, p33)

        clone:PivotTo(CFrame.new(v35))
    end)

    v22:GiveTask(function() -- line: 315
        -- upvalues: v33 (copy)
        return v33:Cancel()
    end)
    task.delay(0.5, function() -- line: 318
        -- upvalues: p30 (copy), p31 (copy), v22 (copy), v23 (ref), clone (copy), v24 (copy), AudioCategory (copy), AudioManager (copy), KnitClient (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
        if v23 then
            return nil
        end

        local elapsed = os.clock()
        local connection

        connection = RunService.Heartbeat:Connect(function(p34) -- line: 324
            -- upvalues: elapsed (copy), connection (ref), p30 (copy), p31 (copy), v22 (copy), clone (copy), v24 (copy), AudioCategory (copy), AudioManager (copy), KnitClient (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
            if not p31.PrimaryPart then
                v22:DoCleaning()

                return nil
            end

            local v36 = 30 + (os.clock() - elapsed) * 100
            local PrimaryPartPosition = p31.PrimaryPart.Position
            local v37 = PrimaryPartPosition - clone:GetPrimaryPartCFrame().Position
            local v38 = false
            local v39 = false
            local v40 = false
            local v41 = false

            if v37.Magnitude > v36 * p34 then
                v41 = true
            else
                v38 = true
            end

            if v38 then
                if v24 then
                    v39 = true
                else
                    v41 = false
                end
            end

            v38 = false

            local v42, AudioManager2, v43

            if v39 then
                v42 = p30:getKitSkinMeta(Players.LocalPlayer)
                AudioManager2 = AudioManager

                if v42 ~= nil then
                    v38 = true
                else
                    v43 = v42
                    v40 = true
                end
            end

            v39 = false

            local sounds

            if v38 then
                sounds = v42.sounds

                if sounds ~= nil then
                    v39 = true
                else
                    v43 = sounds
                    v40 = true
                end
            end

            v38 = false

            if v39 then
                v43 = sounds.orbGet
                v40 = true
            end

            v39 = false

            local v44

            if v40 then
                if v43 ~= nil then
                    v44 = v43
                    v38 = true
                else
                    v39 = true
                end
            end

            v40 = false

            if v39 then
                v44 = GameSound.WIND_ORB_GET
                v38 = true
            end

            v39 = false

            local t6

            if v38 then
                t6 = {}

                if v24 then
                    v40 = true
                else
                    v39 = true
                end
            end

            v38 = false

            local Position

            if v39 then
                Position = p31:GetPrimaryPartCFrame().Position
                v38 = true
            end

            v39 = false

            if v40 then
                Position = nil
                v38 = true
            end

            v40 = false

            if v38 then
                t6.position = Position

                if v24 then
                    v39 = true
                else
                    v40 = true
                end
            end

            v38 = false

            local PrimaryPart

            if v40 then
                PrimaryPart = p31.PrimaryPart
                v38 = true
            end

            if v39 then
                PrimaryPart = nil
                v38 = true
            end

            if v38 then
                t6.parent = PrimaryPart
                t6.category = AudioCategory.AMBIENCE
                AudioManager2:playAudio(v44, t6)
                v41 = false
                KnitClient.Controllers.ScreenShakeController:shake(clone:GetPivot().Position, v37.Unit, {
                    magnitude = 0.3,
                    cycles = 2
                })
            end

            if v41 then
                v37 = v37.Unit * (v36 * p34)
            else
                local v45 = p30:getKitSkinMeta(Players.LocalPlayer)

                if v45 ~= nil then
                    v45 = v45.effects

                    if v45 ~= nil then
                        v45 = v45.hitEffect

                        if v45 ~= nil then
                            v45 = v45:Clone()
                        end
                    end
                end

                if v45 == nil then
                    v45 = ReplicatedStorage.Assets.Effects.WindHitEffect:Clone()
                end

                v45.CFrame = CFrame.new(PrimaryPartPosition, PrimaryPartPosition + v37)
                v45.Parent = Workspace
                EffectUtil:playEffects({
                    v45
                }, nil, {
                    destroyAfterSec = 2
                })
                connection:Disconnect()
                clone:Destroy()
            end

            clone:PivotTo(clone:GetPivot() + v37)
        end)
        v22:GiveTask(connection)
    end)

    local v46 = make("Beam", {
        LightEmission = 0.6,
        LightInfluence = 1,
        Width0 = 0.4,
        Width1 = 0.2,
        CurveSize0 = 3,
        CurveSize1 = -3,
        FaceCamera = true,
        Attachment0 = clone:FindFirstChild("Spirit"):FindFirstChild("Attachment"),
        Attachment1 = UpperTorso,
        Transparency = NumberSequence.new(0.8),
        Parent = clone
    })
    local clone2 = v46:Clone()

    clone2.FaceCamera = false
    clone2.Parent = clone
    RuntimeLib.Promise.defer(function() -- line: 412
        -- upvalues: v46 (copy), clone2 (copy), TweenService (copy)
        local n2 = 1

        while v46.Parent do
            local v47 = 0.4 + 0.2 * math.random()
            local v48 = TweenService:Create(v46, TweenInfo.new(v47), {
                CurveSize0 = n2 * -3,
                CurveSize1 = n2 * 3
            })

            TweenService:Create(clone2, TweenInfo.new(v47), {
                CurveSize0 = n2 * -3,
                CurveSize1 = n2 * 3
            }):Play()
            v48:Play()
            v48.Completed:Wait()
            n2 *= -1
        end
    end)
    RuntimeLib.Promise.delay(2.5):andThen(function() -- line: 433
        -- upvalues: v22 (copy)
        v22:DoCleaning()
    end)
end

function self.getKitSkinMeta(_, p36) -- line: 439
    -- upvalues: KnitClient (copy), BedwarsKitSkinMeta (copy)
    local v49 = KnitClient.Controllers.KitSkinController:getKitSkin(p36)

    if v49 == nil then
        return nil
    end

    local v50 = BedwarsKitSkinMeta[v49]

    return if v50 ~= nil then v50.windWalker else nil
end

KnitClient.CreateController(self.new())

return nil
