-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, GameQueryUtil, AudioManager, WatchCollectionTag = out.AnimationUtil, out.GameQueryUtil, out.AudioManager, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local InQuad, Linear, OutBack = v1.InQuad, v1.Linear, v1.OutBack
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Lighting, ReplicatedStorage, TweenService, Workspace = services.Lighting, services.ReplicatedStorage, services.TweenService, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local v2 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "viewport-portal-magic", "viewport-portal-magic")
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local VoidInvasionBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "void-invasion-balance", "void-invasion-balance").VoidInvasionBalance
local snapBlockRotation = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-util").snapBlockRotation
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 34
        return "VoidCreaturesController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 40
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 44
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "VoidCreaturesController"
end

function self.KnitStart(p2) -- line: 48
    -- upvalues: AnimationUtil (copy), AudioManager (copy), WatchCollectionTag (copy), KnitClient (copy), InQuad (copy), make (copy), Lighting (copy), default (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy), VoidInvasionBalance (copy), default2 (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    WatchCollectionTag("void-creature-portal", function(_) -- line: 50
    end)
    default2.Client:Get("VoidPortalSpawnMonster"):Connect(function(p4) -- line: 51
        -- upvalues: p2 (copy)
        p2:portalEffect(p4.part.CFrame, p4.part.Position, p4.part)
    end)
    WatchCollectionTag("VoidHound", function(p5) -- line: 54
        -- upvalues: AnimationUtil (copy), AnimationType (copy), GameAnimationUtil (copy)
        local v5 = p5:WaitForChild("Humanoid", 3)
        local v6 = if v5 == nil then v5 else v5:WaitForChild("Animator", 3)

        if v6 and v5 then
            local v7 = AnimationUtil:playAnimation(v6, GameAnimationUtil:getAssetId(AnimationType.VOID_HOUND_WALK), {
                looped = true
            })

            v5.Running:Connect(function(p6) -- line: 85
                -- upvalues: v6 (copy), v7 (ref), AnimationUtil (copy), AnimationType (copy), GameAnimationUtil (copy)
                local v8 = p6 > 0

                if v8 then
                    local v9 = v7

                    if v9 ~= nil then
                        v9 = v9.Animation

                        if v9 ~= nil then
                            v9 = v9.AnimationId
                        end
                    end

                    v8 = v9 ~= GameAnimationUtil:getAssetId(AnimationType.VOID_HOUND_WALK)
                end

                if v8 then
                    v7 = AnimationUtil:playAnimation(v6, GameAnimationUtil:getAssetId(AnimationType.VOID_HOUND_WALK), {
                        looped = true
                    })
                end

                local v10 = p6 == 0

                if v10 then
                    local v11 = v7

                    if v11 ~= nil then
                        v11 = v11.Animation

                        if v11 ~= nil then
                            v11 = v11.AnimationId
                        end
                    end

                    v10 = v11 ~= GameAnimationUtil:getAssetId(AnimationType.VOID_HOUND_IDLE)
                end

                if v10 then
                    v7 = AnimationUtil:playAnimation(v6, GameAnimationUtil:getAssetId(AnimationType.VOID_HOUND_IDLE), {
                        looped = true
                    })
                end
            end)
        end
    end)
    default2.Client:Get("VoidPortalSchedule"):Connect(function(p7) -- line: 122
        -- upvalues: p2 (copy), AudioManager (copy), KnitClient (copy), InQuad (copy), make (copy), Lighting (copy), default (copy), VoidInvasionBalance (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.VOID_INVASION_FORCAST)

        local v12 = KnitClient.Controllers.VoidWorldMusicController:playVoidWorldMusic()
        local v13 = make("ColorCorrectionEffect", {
            Parent = Lighting
        })
        local v14 = Lighting:FindFirstChildWhichIsA("Atmosphere") or make("Atmosphere", {
            Parent = Lighting
        })

        default(10, InQuad, function(p8) -- line: 132
            -- upvalues: v13 (copy), v14 (copy)
            v13.Brightness = -0.05 * p8
            v13.Contrast = 0.05 * p8
            v13.TintColor = Color3.fromRGB(255, 255, 255):Lerp(Color3.fromRGB(222, 186, 255), p8)
            v14.Color = Color3.fromRGB(255, 255, 255):Lerp(Color3.fromRGB(25, 0, 54), p8)
            v14.Decay = Color3.fromRGB(255, 255, 255):Lerp(Color3.fromRGB(37, 12, 50), p8)
            v14.Glare = p8
            v14.Haze = 4.5 * p8
        end, 0, 1)
        task.delay(15, function() -- line: 143
            -- upvalues: v12 (copy), v13 (copy), v14 (copy), InQuad (copy), default (copy)
            default(4, InQuad, function(p9) -- line: 144
                -- upvalues: v13 (copy), v14 (copy)
                v13.Brightness = -0.05 * p9
                v13.Contrast = 0.05 * p9
                v13.TintColor = Color3.fromRGB(255, 255, 255):Lerp(Color3.fromRGB(255, 255, 255), p9)
                v14.Color = Color3.fromRGB(255, 255, 255):Lerp(Color3.fromRGB(25, 0, 54), p9)
                v14.Decay = Color3.fromRGB(255, 255, 255):Lerp(Color3.fromRGB(37, 12, 50), p9)
                v14.Glare = 1 * p9
                v14.Haze = 4.5 * p9
            end, 1, 0)
            v12:Stop()
            v12:Destroy()
        end)
        task.spawn(function() -- line: 158
            -- upvalues: p7 (copy), p2 (copy)
            for v15, v16 in p7.positions do
                local _ = v15 - 1

                p2:createTornado(v16)
                task.wait(1)
            end
        end)
        task.delay(VoidInvasionBalance.portalSpawnDelay, function() -- line: 168
            -- upvalues: AudioManager (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.VOID_INVASION_START)
        end)
    end)
end

function self.createTornado(_, p11) -- line: 173
    -- upvalues: ReplicatedStorage (copy), TweenService (copy), Workspace (copy), VoidInvasionBalance (copy)
    local v18 = p11 + Vector3.new(0, math.random(200, 300), 0)
    local clone = ReplicatedStorage.Assets.Effects.VoidTornado:Clone()

    clone:PivotTo(CFrame.new(v18))
    clone.Parent = Workspace

    local v19 = clone:WaitForChild("Part", 1)

    if v19 then
        task.delay(VoidInvasionBalance.portalSpawnDelay, function() -- line: 182
            -- upvalues: p11 (copy), v19 (copy), TweenService (copy)
            TweenService:Create(v19, TweenInfo.new(1), {
                CFrame = CFrame.new(p11)
            }):Play()
        end)
    end

    task.delay(90, function() -- line: 190
        -- upvalues: clone (copy)
        clone:Destroy()
    end)
end

function self.portalEffect(_, p13, p14, p15) -- line: 194
    -- upvalues: GameQueryUtil (copy), AudioManager (copy), Linear (copy), OutBack (copy), Maid (copy), make (copy), ReplicatedStorage (copy), default (copy), v2 (copy), snapBlockRotation (copy), GameSound (copy), EffectUtil (copy)
    local v21 = Maid.new()
    local v22 = make("Part", {
        Size = Vector3.new(1E-04, 7, 7),
        Rotation = Vector3.new(0, -90, -90),
        CanCollide = false,
        Anchored = true,
        Transparency = 1,
        Shape = Enum.PartType.Cylinder,
        Position = p14,
        Parent = p15
    })

    GameQueryUtil:setQueryIgnored(v22, true)
    v21:GiveTask(v22)

    local Size = v22.Size

    v2.createFaces(v22, nil, { Enum.NormalId.Left })

    local t4 = { p13:ToOrientation() }
    local _ = CFrame.new(p13.Position) * CFrame.Angles(0, math.rad((snapBlockRotation((math.deg(t4[2]))))), 0)
    local clone = ReplicatedStorage.Assets.Effects.VoidPortal:Clone()

    v21:GiveTask(clone)
    clone:PivotTo(CFrame.new(v22:GetPivot().Position) * CFrame.Angles(0, 0, 0))
    clone.Parent = v22
    AudioManager:playAudio(GameSound.VOID_PORTAL_SPAWN, {
        position = v22:GetPivot().Position
    })

    local v25 = AudioManager:playAudio(GameSound.VOID_PORTAL_LOOP, {
        rollOffMaxDistance = 100,
        looped = true,
        position = v22:GetPivot().Position
    })

    v21:GiveTask(function() -- line: 237
        -- upvalues: v25 (copy)
        if v25 ~= nil then
            v25:Stop()
        end

        if v25 ~= nil then
            v25:Destroy()
        end
    end)
    default(0.7, OutBack, function(p16) -- line: 248
        -- upvalues: v22 (copy), Size (copy)
        local v26 = math.noise(os.clock() * 15) * 1.5

        v22.Size = Vector3.new((Size.X + v26) * p16, (Size.Y + v26) * p16, Size.Z)
    end, 0, 1):Wait()
    EffectUtil:playEffects({
        clone.OnOpen
    }, nil)
    EffectUtil:playEffects({
        clone.OnOpened
    }, nil)
    task.spawn(function() -- line: 255
        -- upvalues: clone (copy), Linear (copy), default (copy)
        task.wait(3)
        task.delay(5, function() -- line: 257
            -- upvalues: clone (copy)
            clone:Destroy()
        end)

        local v29

        v29 = default(1, Linear, function(p17) -- line: 262
            -- upvalues: v29 (ref), clone (copy)
            if not clone.OnOpened then
                v29:Cancel()

                return nil
            end

            local Descendants = clone.OnOpened:GetDescendants()

            local function v30(p18) -- line: 268
                -- upvalues: p17 (copy)
                if not (p18:IsA("ParticleEmitter") or p18:IsA("Beam")) then
                    if p18:IsA("ImageLabel") and p18.ImageTransparency < p17 then
                        p18.ImageTransparency = p17
                    end
                else
                    local n1 = 1

                    for v31, v32 in p18.Transparency.Keypoints do
                        local _ = v31 - 1

                        if v32.Value < n1 then
                            n1 = v32.Value
                        end
                    end

                    if p17 > n1 then
                        p18.Transparency = NumberSequence.new(p17)
                    end
                end
            end

            for v33, v34 in Descendants do
                v30(v34, v33 - 1, Descendants)
            end

            local v35 = clone:WaitForChild("Ring", 3)

            if v35 == nil then
                return
            end

            local Descendants2 = v35:GetDescendants()

            local function v36(p19) -- line: 295
                -- upvalues: p17 (copy)
                if not (p19:IsA("ParticleEmitter") or p19:IsA("Beam")) then
                    if p19:IsA("ImageLabel") and p19.ImageTransparency < p17 then
                        p19.ImageTransparency = p17
                    end
                else
                    local n2 = 1

                    for v37, v38 in p19.Transparency.Keypoints do
                        local _ = v37 - 1

                        if v38.Value < n2 then
                            n2 = v38.Value
                        end
                    end

                    if p17 > n2 then
                        p19.Transparency = NumberSequence.new(p17)
                    end
                end
            end

            for v39, v40 in Descendants2 do
                v36(v40, v39 - 1, Descendants2)
            end
        end)
    end)

    return v21
end

KnitClient.CreateController(self.new())

return nil
