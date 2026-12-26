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

                    for v12, v13 in t4 do
                        local _ = v12 - 1

                        effects[v12] = v13:Clone()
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

        for v15, v16 in effects do
            local _ = v15 - 1

            v16:SetAttribute("FirstPersonVisible", false)
            v16.Attachment0 = v4
            v16.Attachment1 = v5
            v16.Parent = Character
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
    local v17 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

    if not v17 then
        default.Warn("Timed out waiting for " .. Players.LocalPlayer:GetFullName() .. ".PlayerGui")

        return nil
    end

    local v18 = v17:WaitForChild("StatusEffectHudScreen", 5)

    if not v18 then
        return nil
    end

    local v19 = v18:WaitForChild("StatusEffectHud", 5)

    if not v19 then
        return nil
    end

    src2.mount(src2.createElement(WindWalkerStatus), v19)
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

        local v21 = KnitClient2.Controllers.JumpHeightController:getJumpModifier():addModifier({
            airJumps = 2
        })

        p26.jumpMaid:GiveTask(v21)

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

                local v22 = p26:getKitSkinMeta(Players.LocalPlayer)

                if v22 ~= nil then
                    v22 = v22.sounds

                    if v22 ~= nil then
                        v22 = v22.doubleJump
                    end
                end

                if v22 == nil or #v22 < 1 then
                    return nil
                end

                AudioManager:playAudio(v22[math.random(0, #v22 - 1) + 1], {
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

    local v23 = Maid.new()
    local v24 = false

    v23:GiveTask(function() -- line: 247
        -- upvalues: v24 (ref)
        v24 = true
    end)

    local v25 = p31 == Players.LocalPlayer.Character
    local v26 = p30:getKitSkinMeta(Players.LocalPlayer)

    if v26 ~= nil then
        v26 = v26.sounds

        if v26 ~= nil then
            v26 = v26.orbSpawn
        end
    end

    if v26 == nil then
        v26 = GameSound.WIND_ORB_SPAWN
    end

    AudioManager:playAudio(v26, {
        position = if v25 then nil else p31:GetPivot().Position,
        category = AudioCategory.AMBIENCE
    })

    local v27 = ReplicatedStorage:WaitForChild("Assets", 10)

    if not v27 then
        return nil
    end

    local v28 = v27:WaitForChild("Misc", 3)

    if not v28 then
        return nil
    end

    local v29 = v28:WaitForChild("WindWalkerOrb", 3)

    if not v29 then
        return nil
    end

    local clone = v29:Clone()

    if not clone:WaitForChild("Spirit", 3) then
        return nil
    end

    clone:PivotTo(CFrame.new(p32))
    clone.Parent = Workspace
    v23:GiveTask(function() -- line: 302
        -- upvalues: clone (copy)
        if clone ~= nil then
            clone:Destroy()
        end
    end)

    local v30 = math.random() * 3.141592653589793 * 2
    local v33 = Vector3.new(math.cos(v30) * 3, 2, math.sin(v30) * 3)
    local v34 = default2(0.5, Linear, function(p33) -- line: 310
        -- upvalues: p32 (copy), clone (copy), v33 (copy)
        local v36 = p32:Lerp(p32 + v33, p33)

        clone:PivotTo(CFrame.new(v36))
    end)

    v23:GiveTask(function() -- line: 315
        -- upvalues: v34 (copy)
        return v34:Cancel()
    end)
    task.delay(0.5, function() -- line: 318
        -- upvalues: p30 (copy), p31 (copy), v23 (copy), v24 (ref), clone (copy), v25 (copy), AudioCategory (copy), AudioManager (copy), KnitClient (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
        if v24 then
            return nil
        end

        local elapsed = os.clock()
        local connection

        connection = RunService.Heartbeat:Connect(function(p34) -- line: 324
            -- upvalues: elapsed (copy), connection (ref), p30 (copy), p31 (copy), v23 (copy), clone (copy), v25 (copy), AudioCategory (copy), AudioManager (copy), KnitClient (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
            if not p31.PrimaryPart then
                v23:DoCleaning()

                return nil
            end

            local v37 = 30 + (os.clock() - elapsed) * 100
            local PrimaryPartPosition = p31.PrimaryPart.Position
            local v38 = PrimaryPartPosition - clone:GetPrimaryPartCFrame().Position
            local v39 = false
            local v40 = false
            local v41 = false
            local v42 = false

            if v38.Magnitude > v37 * p34 then
                v42 = true
            else
                v39 = true
            end

            if v39 then
                if v25 then
                    v40 = true
                else
                    v42 = false
                end
            end

            v39 = false

            local v43, AudioManager2, v44

            if v40 then
                v43 = p30:getKitSkinMeta(Players.LocalPlayer)
                AudioManager2 = AudioManager

                if v43 ~= nil then
                    v39 = true
                else
                    v44 = v43
                    v41 = true
                end
            end

            v40 = false

            local sounds

            if v39 then
                sounds = v43.sounds

                if sounds ~= nil then
                    v40 = true
                else
                    v44 = sounds
                    v41 = true
                end
            end

            v39 = false

            if v40 then
                v44 = sounds.orbGet
                v41 = true
            end

            v40 = false

            local v45

            if v41 then
                if v44 ~= nil then
                    v45 = v44
                    v39 = true
                else
                    v40 = true
                end
            end

            v41 = false

            if v40 then
                v45 = GameSound.WIND_ORB_GET
                v39 = true
            end

            v40 = false

            local t6

            if v39 then
                t6 = {}

                if v25 then
                    v41 = true
                else
                    v40 = true
                end
            end

            v39 = false

            local Position

            if v40 then
                Position = p31:GetPrimaryPartCFrame().Position
                v39 = true
            end

            v40 = false

            if v41 then
                Position = nil
                v39 = true
            end

            v41 = false

            if v39 then
                t6.position = Position

                if v25 then
                    v40 = true
                else
                    v41 = true
                end
            end

            v39 = false

            local PrimaryPart

            if v41 then
                PrimaryPart = p31.PrimaryPart
                v39 = true
            end

            if v40 then
                PrimaryPart = nil
                v39 = true
            end

            if v39 then
                t6.parent = PrimaryPart
                t6.category = AudioCategory.AMBIENCE
                AudioManager2:playAudio(v45, t6)
                v42 = false
                KnitClient.Controllers.ScreenShakeController:shake(clone:GetPivot().Position, v38.Unit, {
                    magnitude = 0.3,
                    cycles = 2
                })
            end

            if v42 then
                v38 = v38.Unit * (v37 * p34)
            else
                local v46 = p30:getKitSkinMeta(Players.LocalPlayer)

                if v46 ~= nil then
                    v46 = v46.effects

                    if v46 ~= nil then
                        v46 = v46.hitEffect

                        if v46 ~= nil then
                            v46 = v46:Clone()
                        end
                    end
                end

                if v46 == nil then
                    v46 = ReplicatedStorage.Assets.Effects.WindHitEffect:Clone()
                end

                v46.CFrame = CFrame.new(PrimaryPartPosition, PrimaryPartPosition + v38)
                v46.Parent = Workspace
                EffectUtil:playEffects({
                    v46
                }, nil, {
                    destroyAfterSec = 2
                })
                connection:Disconnect()
                clone:Destroy()
            end

            clone:PivotTo(clone:GetPivot() + v38)
        end)
        v23:GiveTask(connection)
    end)

    local v47 = make("Beam", {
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
    local clone2 = v47:Clone()

    clone2.FaceCamera = false
    clone2.Parent = clone
    RuntimeLib.Promise.defer(function() -- line: 412
        -- upvalues: v47 (copy), clone2 (copy), TweenService (copy)
        local n2 = 1

        while v47.Parent do
            local v48 = 0.4 + 0.2 * math.random()
            local v49 = TweenService:Create(v47, TweenInfo.new(v48), {
                CurveSize0 = n2 * -3,
                CurveSize1 = n2 * 3
            })

            TweenService:Create(clone2, TweenInfo.new(v48), {
                CurveSize0 = n2 * -3,
                CurveSize1 = n2 * 3
            }):Play()
            v49:Play()
            v49.Completed:Wait()
            n2 *= -1
        end
    end)
    RuntimeLib.Promise.delay(2.5):andThen(function() -- line: 433
        -- upvalues: v23 (copy)
        v23:DoCleaning()
    end)
end

function self.getKitSkinMeta(_, p36) -- line: 439
    -- upvalues: KnitClient (copy), BedwarsKitSkinMeta (copy)
    local v50 = KnitClient.Controllers.KitSkinController:getKitSkin(p36)

    if v50 == nil then
        return nil
    end

    local v51 = BedwarsKitSkinMeta[v50]

    return if v51 ~= nil then v51.windWalker else nil
end

KnitClient.CreateController(self.new())

return nil
