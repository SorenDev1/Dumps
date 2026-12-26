-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, GameQueryUtil, AudioManager = out.ColorUtil, out.GameQueryUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, TweenService, Workspace = services.Players, services.ReplicatedStorage, services.TweenService, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 23
        return "CurseCirclesController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 29
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 33
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "CurseCirclesController"
end

function self.KnitStart(p2) -- line: 37
    -- upvalues: ColorUtil (copy), AudioManager (copy), Linear (copy), make (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), KnitController (copy), default2 (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    default2.Client:GetNamespace("WarlockBoss"):Get("WarlockMagicCircle"):Connect(function(p3) -- line: 39
        -- upvalues: p2 (copy), ColorUtil (copy), AudioManager (copy), Linear (copy), make (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), GameSound (copy)
        local position, _, radius, explodeAt = p3.position, p3.fromPosition, p3.radius, p3.explodeAt

        AudioManager:playAudio(GameSound.MAGIC_CIRCLE_SPAWN, {
            rollOffMaxDistance = 180,
            volumeMultiplier = 3,
            position = position
        })

        local v5 = make("Part", {
            CFrame = CFrame.new(position) * CFrame.Angles(0, 0, 1.5707963267948966),
            Anchored = true,
            CanCollide = false,
            CanQuery = false,
            Shape = Enum.PartType.Cylinder,
            Size = Vector3.new(0.5, radius * 2, radius * 2),
            Material = Enum.Material.ForceField,
            Transparency = 0.2,
            Color = Color3.fromRGB(255, 64, 64),
            Parent = Workspace
        })
        local v7 = math.max(explodeAt - Workspace:GetServerTimeNow(), 0.1)
        local clone = ReplicatedStorage.Assets.Effects.Warlock.MagicCircle:Clone()
        local Descendants = clone:GetDescendants()

        local function v8(p4) -- line: 67
            if p4:IsA("BasePart") then
                p4.CanCollide = false
                p4.CanQuery = false
            end
        end

        for v9, v10 in Descendants do
            local _ = v9 - 1

            if v10:IsA("BasePart") then
                v10.CanCollide = false
                v10.CanQuery = false
            end
        end

        clone:PivotTo(CFrame.new(position) * CFrame.Angles(1.5707963267948966, 0, 0))

        local Descendants2 = clone:GetDescendants()

        local function v11(p5) -- line: 81
            -- upvalues: ColorUtil (copy)
            if p5:IsA("UIGradient") then
                p5.Color = ColorSequence.new(ColorUtil.brighten(Color3.fromRGB(89, 255, 97), 0.1), Color3.fromRGB(89, 255, 97))
            end
        end

        for v12, v13 in Descendants2 do
            v11(v13, v12 - 1, Descendants2)
        end

        clone.Parent = Workspace
        default(v7, Linear, function(p6) -- line: 90
            -- upvalues: radius (copy), clone (copy)
            clone.Size = Vector3.new(p6 * (radius * 2), p6 * (radius * 2), 1)
            clone.Rotation = Vector3.new(clone.Rotation.X, clone.Rotation.Y, p6 * 360 * 2)
        end)
        task.delay(v7, function() -- line: 94
            -- upvalues: position (copy), radius (copy), v5 (copy), clone (copy), p2 (copy)
            v5:Destroy()
            p2:eruptFlamePillar(position, radius, 0.8)
            task.delay(0.8, function() -- line: 98
                -- upvalues: clone (copy)
                clone:Destroy()
            end)
        end)
    end)
end

function self.eruptFlamePillar(_, p8, p9, p10) -- line: 104
    -- upvalues: GameQueryUtil (copy), AudioManager (copy), KnitClient (copy), Linear (copy), Players (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), default (copy), GameSound (copy)
    local clone = ReplicatedStorage.Assets.Effects.Warlock.FlamePillar:Clone()
    local Descendants = clone:GetDescendants()

    local function v17(p11) -- line: 107
        -- upvalues: GameQueryUtil (copy)
        GameQueryUtil:setQueryIgnored(p11, true)

        if not p11:IsA("BasePart") then
            return
        end

        p11.CanCollide = false
        p11.CanQuery = false
        p11.CanTouch = false
    end

    for v18, v19 in Descendants do
        local _ = v18 - 1

        GameQueryUtil:setQueryIgnored(v19, true)

        if v19:IsA("BasePart") then
            v19.CanCollide = false
            v19.CanQuery = false
            v19.CanTouch = false
        end
    end

    if not clone then
        return nil
    end

    clone.CFrame = CFrame.new(p8)
    clone.Size = Vector3.new(0, 0, 0)
    clone.Orientation = Vector3.new(0, 0, -90)
    clone.Parent = Workspace
    AudioManager:playAudio(GameSound.MAGIC_CIRCLE_FLAME_ERUPT, {
        rollOffMaxDistance = 180,
        volumeMultiplier = 4.5,
        position = p8
    })

    local v20 = AudioManager:playAudio(GameSound.GHOST_PILLAR_LOOP, {
        rollOffMaxDistance = 150,
        volumeMultiplier = 3.5,
        looped = true,
        position = p8
    })
    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character:GetPivot().Position
    end

    if Character ~= nil then
        Character = (Character - clone:GetPivot().Position).Magnitude
    end

    local v21 = if Character == 0 then Character elseif Character == Character then Character and Character < 35 else Character

    if v21 ~= 0 and v21 == v21 and v21 then
        KnitClient.Controllers.ScreenShakeController:shake(Vector3.new(0, 0, 0), Vector3.new(0, -1, 0), {
            magnitude = 0.4 * Character / 200
        })
    end

    local v22 = TweenInfo.new(1.2, Enum.EasingStyle.Exponential)
    local t5 = {
        Size = Vector3.new(35, p9 * 2, p9 * 2)
    }

    t5.Position = clone.Position + Vector3.new(0, 17.5, 0)
    TweenService:Create(clone, v22, t5):Play()
    task.delay(p10, function() -- line: 170
        -- upvalues: clone (copy), v20 (copy), Linear (copy), default (copy)
        default(0.65, Linear, function(p12) -- line: 173
            -- upvalues: clone (copy)
            clone.Base.PointLight.Brightness = p12
        end, clone.Base.PointLight.Brightness, 0)

        local Descendants = clone:GetDescendants()

        local function v25(p13) -- line: 178
            -- upvalues: Linear (copy), default (copy)
            if p13:IsA("ParticleEmitter") or p13:IsA("Beam") then
                default(0.65, Linear, function(p14) -- line: 180
                    -- upvalues: p13 (copy)
                    p13.Transparency = p14
                end, p13.Transparency, NumberSequence.new(1))
            end
        end

        for v26, v27 in Descendants do
            v25(v27, v26 - 1, Descendants)
        end

        task.delay(0.75, function() -- line: 188
            -- upvalues: clone (copy), v20 (copy)
            if v20 ~= nil then
                v20:Destroy()
            end

            clone:Destroy()
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
