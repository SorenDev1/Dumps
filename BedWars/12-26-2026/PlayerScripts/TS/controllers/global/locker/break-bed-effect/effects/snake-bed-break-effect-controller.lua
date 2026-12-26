-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local MapUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "data-structure", "out").MapUtil
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, ColorUtil, RandomUtil, AudioManager = out.AnimationUtil, out.ColorUtil, out.RandomUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, RunService, TweenService, Workspace = services.ReplicatedStorage, services.RunService, services.TweenService, services.Workspace
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "string-utils")
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local TeamColorHex = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "team", "team-color-hex").TeamColorHex
local BedBreakEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "bed-break-effect", "bed-break-effect-type").BedBreakEffectType
local LoggerProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "log", "logger-provider").LoggerProvider
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local ModelUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "model-util").ModelUtil
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local BreakBedEffectController = RuntimeLib.import(script, script.Parent.Parent, "break-bed-effect-controller").BreakBedEffectController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 40
        return "SnakeBedBreakEffectController"
    end,
    __index = BreakBedEffectController
})

self.__index = self

function self.new(...) -- line: 46
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 50
    -- upvalues: BedBreakEffectType (copy), LoggerProvider (copy), BreakBedEffectController (copy)
    BreakBedEffectController.constructor(p1, BedBreakEffectType.SNAKE)
    p1.Name = "SnakeBedBreakEffectController"
    p1.snakePool = {}
    p1.logger = LoggerProvider.getLogger("SnakeBedBreakEffectController")
    p1.teamEffectState = {}
end

function self.KnitStart(p2) -- line: 57
    -- upvalues: BreakBedEffectController (copy)
    BreakBedEffectController.KnitStart(p2)
end

function self.onBedBreak(p3, _, p5, p6, _) -- line: 60
    task.defer(function() -- line: 61
        -- upvalues: p3 (copy), p5 (copy), p6 (copy)
        return p3:playEffect(p5, p6)
    end)
end

function self.playEffect(p8, p9, p10) -- line: 65
    -- upvalues: MapUtil (copy), AnimationUtil (copy), RandomUtil (copy), AudioManager (copy), Maid (copy), ReplicatedStorage (copy), RunService (copy), TweenService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), ModelUtil (copy)
    local v4 = Maid.new()

    p8.maid:GiveTask(v4)
    p8.maid:GiveTask(function() -- line: 68
        -- upvalues: p8 (copy), p10 (copy)
        local snakePool = p8.snakePool

        local function v5(p11) -- line: 70
            p11.model:Destroy()
            p11.pickupPart:Destroy()
        end

        for v6, v7 in snakePool do
            local _ = v6 - 1

            v7.model:Destroy()
            v7.pickupPart:Destroy()
        end

        table.clear(p8.snakePool)
        p8.teamEffectState[p10] = "Smoke"
    end)
    v4:GiveTask(AudioManager:playAudio(GameSound.SNAKE_BED_BREAK, {
        volumeMultiplier = 0.3,
        position = p9.Position
    }))

    local v8 = p8:getBedClone(p10)

    if not v8 then
        return nil
    end

    v8.Name = "BedBreakEffectBedClone"
    v8.Parent = Workspace
    v8:PivotTo(p9)

    local Descendants = v8:GetDescendants()

    local function v9(p12) -- line: 95
        if not (p12:IsA("BasePart") or p12:IsA("MeshPart")) then
            return
        end

        p12.CanCollide = false
        p12.CanQuery = false
        p12.CanTouch = false
    end

    for v10, v11 in Descendants do
        local _ = v10 - 1

        if v11:IsA("BasePart") or v11:IsA("MeshPart") then
            v11.CanCollide = false
            v11.CanQuery = false
            v11.CanTouch = false
        end
    end

    v4:GiveTask(v8)

    local Children = v8.Pivot.Align:GetChildren()

    local function v12(p13) -- line: 107
        return if p13:IsA("MeshPart") then p13 else nil
    end

    local t4 = {}
    local n1 = 0

    for v13, v14 in Children do
        local _ = v13 - 1
        local v15 = if v14:IsA("MeshPart") then v14 else nil

        if v15 ~= nil then
            n1 += 1
            t4[n1] = v15
        end
    end

    if t4 == nil then
        t4 = {}
    end

    local v16 = RandomUtil.shuffleArray(t4)

    local function v17(_, p15) -- line: 127
        return p15 < 20
    end

    local t5 = {}
    local n2 = 0

    for v18, v19 in v16 do
        if v18 - 1 < 20 == true then
            n2 += 1
            t5[n2] = v19
        end
    end

    v4:GiveTask(task.delay(0, function() -- line: 141
        -- upvalues: t4 (ref), t5 (copy), TweenService (copy)
        local t6 = {}
        local n3 = 0

        for v20, v21 in t4 do
            local _ = v20 - 1

            if table.find(t5, v21) == nil == true then
                n3 += 1
                t6[n3] = v21
            end
        end

        local function v22(p16) -- line: 156
            -- upvalues: TweenService (copy)
            TweenService:Create(p16, TweenInfo.new(0.5), {
                Transparency = 1
            }):Play()
        end

        for v23, v24 in t6 do
            local _ = v23 - 1

            TweenService:Create(v24, TweenInfo.new(0.5), {
                Transparency = 1
            }):Play()
        end
    end))

    local function v25(p17, p18) -- line: 165
        -- upvalues: p8 (copy), p9 (copy), v4 (copy), AnimationUtil (copy), ReplicatedStorage (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy)
        local clone = ReplicatedStorage.Assets.Pets.GoldenSnake:Clone()

        clone.Name = "bedbreak-snake-" .. tostring(p18)
        clone:ScaleTo(0.3)
        v4:GiveTask(p17)

        local v26 = p9.Position + p8:getRandomizedEqualMagnitudeVector3(2)

        clone.Parent = Workspace

        local Descendants = clone:GetDescendants()

        local function v27(p19) -- line: 176
            if not (p19:IsA("BasePart") or p19:IsA("MeshPart")) then
                return
            end

            p19.CanCollide = false
            p19.CanQuery = false
            p19.CanTouch = false
        end

        for v28, v29 in Descendants do
            local _ = v28 - 1

            if v29:IsA("BasePart") or v29:IsA("MeshPart") then
                v29.CanCollide = false
                v29.CanQuery = false
                v29.CanTouch = false
            end
        end

        local PrimaryPart = clone.PrimaryPart

        if PrimaryPart then
            PrimaryPart.Anchored = true
        end

        local Children = clone:GetChildren()

        local function v30(p20) -- line: 192
            return p20:IsA("MeshPart")
        end

        local v31

        for v32, v33 in Children do
            local _ = v32 - 1

            if v33:IsA("MeshPart") == true then
                v31 = v33
                break
            end

            v31 = nil
        end

        if v31 then
            v31.Transparency = 1
        end

        local v34 = clone:FindFirstChildWhichIsA("Animator", true)

        if v34 then
            local v35 = AnimationUtil:playAnimation(v34, GameAnimationUtil:getAssetId(AnimationType.GOLDEN_SNAKE_WALK), {
                looped = true
            })

            if v35 ~= nil then
                v35:Stop()
            end

            p8.maid:GiveTask(task.delay(0.5 + math.random(), function() -- line: 219
                -- upvalues: v35 (copy)
                local v36 = v35

                if v35 ~= nil then
                    v36 = v35:Play()
                end

                return v36
            end))
        end

        local v37 = p8:getRandomizedEqualMagnitudeVector3(20)

        clone:PivotTo(CFrame.new(v26) * CFrame.lookAlong(Vector3.new(0, 0, 0), v37.Unit))
        v4:GiveTask(clone)
        table.insert(p8.snakePool, {
            model = clone,
            pickupPart = p17,
            runawayLocationDelta = v37
        })
    end

    for v38, v39 in t5 do
        v25(v39, v38 - 1, t5)
    end

    local n4 = 0
    local v40 = p8:getSmokeParticleOnBed(p9.Position)

    v40:Emit(100)
    v4:GiveTask(v40)
    v4:GiveTask(RunService.Heartbeat:Connect(function(p21) -- line: 250
        -- upvalues: p8 (copy), p10 (copy), n4 (ref), MapUtil (copy), TweenService (copy)
        n4 += p21

        local Smoke = MapUtil.getOrCreate(p8.teamEffectState, p10, "Smoke")

        if Smoke == "Smoke" then
            if n4 >= 0.5 then
                p8.teamEffectState[p10] = "RunAway"

                local snakePool = p8.snakePool

                local function v41(p22) -- line: 262
                    -- upvalues: TweenService (copy)
                    local Children = p22.model:GetChildren()

                    local function v42(p23) -- line: 264
                        return p23:IsA("MeshPart")
                    end

                    local v43

                    for v44, v45 in Children do
                        local _ = v44 - 1

                        if v45:IsA("MeshPart") == true then
                            v43 = v45
                            break
                        end

                        v43 = nil
                    end

                    if v43 then
                        TweenService:Create(v43, TweenInfo.new(2, Enum.EasingStyle.Exponential), {
                            Transparency = 0
                        }):Play()
                    end

                    p22.model:PivotTo(CFrame.new(p22.pickupPart.Position) * CFrame.lookAlong(Vector3.new(0, 0, 0), p22.runawayLocationDelta.Unit))
                end

                for v46, v47 in snakePool do
                    v41(v47, v46 - 1, snakePool)
                end
            end
        elseif Smoke == "RunAway" then
            for v48, v49 in p8.snakePool do
                local _ = v48 - 1
                local v50 = v49.runawayLocationDelta * (p21 / 3.5)

                v49.model:PivotTo(v49.model:GetPivot() + v50)
                v49.pickupPart:PivotTo(v49.model:GetPivot() + Vector3.new(0, 0.5, 0))
            end
        end
    end))
    p8.maid:GiveTask(task.delay(3.5, function() -- line: 312
        -- upvalues: p8 (copy), TweenService (copy), ModelUtil (copy)
        local snakePool = p8.snakePool

        local function v51(p24) -- line: 314
            -- upvalues: TweenService (copy), ModelUtil (copy)
            ModelUtil.tweenModelTransparency(p24.model, 1, 0.5)
            TweenService:Create(p24.pickupPart, TweenInfo.new(0.5), {
                Transparency = 1
            }):Play()
        end

        for v52, v53 in snakePool do
            v51(v53, v52 - 1, snakePool)
        end
    end))
    p8.maid:GiveTask(task.delay(4, function() -- line: 325
        -- upvalues: v4 (copy)
        v4:DoCleaning()
    end))
end

function self.getRandomizedEqualMagnitudeVector3(_, p26) -- line: 329
    local v54 = math.random(-p26, p26)

    return (Vector3.new(v54, 0, math.sqrt(p26 * p26 - v54 * v54) * (if math.random() > 0.5 then 1 else -1)))
end

function self.getBedClone(_, p28) -- line: 336
    -- upvalues: ColorUtil (copy), KnitClient2 (copy), ReplicatedStorage (copy), v1 (copy), TeamColorHex (copy), PlaceUtil (copy)
    local clone = ReplicatedStorage.Assets.Misc.SlicedBed:Clone()
    local v57

    if PlaceUtil.isLobbyServer() then
        v57 = ColorUtil.hexColor(TeamColorHex.red)
    else
        v57 = KnitClient2.Controllers.TeamController:getTeamById(p28)

        if v57 ~= nil then
            v57 = v57.color
        end
    end

    if v57 then
        local Children = clone.Pivot.Align:GetChildren()
        local v58 = v57

        local function v59(p29) -- line: 353
            -- upvalues: v58 (copy), ColorUtil (copy), v1 (copy)
            if not p29:IsA("MeshPart") then
                return nil
            end

            if v1.includes(string.lower(p29.Name), "blanket") then
                p29.Color = ColorUtil.brighten(v58, 0.2)

                return nil
            end

            if v1.includes(string.lower(p29.Name), "mattress") then
                p29.Color = v58
            end
        end

        for v60, v61 in Children do
            v59(v61, v60 - 1, Children)
        end
    end

    return clone
end

function self.getSmokeParticleOnBed(_, p31) -- line: 369
    -- upvalues: make (copy), Workspace (copy)
    local v62 = make("Part", {
        Size = Vector3.new(4, 4, 4),
        Transparency = 1,
        Anchored = true,
        CanCollide = false,
        Shape = Enum.PartType.Ball,
        Position = p31,
        Parent = Workspace
    })

    return make("ParticleEmitter", {
        LightEmission = 0.2,
        Texture = "rbxasset://textures/particles/sparkles_main.dds",
        Enabled = false,
        ShapePartial = 0,
        Acceleration = Vector3.new(-5, -1, -15),
        Drag = 3,
        Color = ColorSequence.new(Color3.new(0.76, 0.07, 0.07)),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.5),
            NumberSequenceKeypoint.new(0.3, 0.8),
            NumberSequenceKeypoint.new(0.5, 0.9),
            NumberSequenceKeypoint.new(1, 1)
        }),
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 3),
            NumberSequenceKeypoint.new(1, 0.3)
        }),
        Squash = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(1, -1.7, 0.4)
        }),
        Lifetime = NumberRange.new(2, 4),
        SpreadAngle = Vector2.new(180, 180),
        Shape = Enum.ParticleEmitterShape.Sphere,
        Speed = NumberRange.new(15, 20),
        Parent = v62
    })
end

KnitClient.CreateController(self.new())

return nil
