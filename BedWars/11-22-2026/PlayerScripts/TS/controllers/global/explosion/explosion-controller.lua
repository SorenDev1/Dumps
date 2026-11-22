-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, GameQueryUtil, AudioManager = out.AudioCategory, out.GameQueryUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Debris, Workspace = services.Debris, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local GetAsphaltAsset = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "asphalt-helpers").GetAsphaltAsset
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local getExplosionMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "explosion", "explosion-meta").getExplosionMeta
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 25
        return "ExplosionController"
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
    -- upvalues: make (copy), Workspace (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "ExplosionController"
    p1.explosionsFolder = make("Folder", {
        Name = "Explosions",
        Parent = Workspace
    })
end

function self.KnitStart(p2) -- line: 43
    -- upvalues: AudioCategory (copy), GameQueryUtil (copy), AudioManager (copy), make (copy), Debris (copy), ClientSyncEvents (copy), GetAsphaltAsset (copy), images (copy), getExplosionMeta (copy), default (copy), GameSound (copy)
    default.Client:WaitFor("ExplosionEffect"):andThen(function(p3) -- line: 45
        -- upvalues: p2 (copy), AudioCategory (copy), GameQueryUtil (copy), AudioManager (copy), make (copy), Debris (copy), ClientSyncEvents (copy), GetAsphaltAsset (copy), images (copy), getExplosionMeta (copy), GameSound (copy)
        p3:Connect(function(p4, p5, p6, p7, p8, p9, p10) -- line: 46
            -- upvalues: p2 (copy), AudioCategory (copy), GameQueryUtil (copy), AudioManager (copy), make (copy), Debris (copy), ClientSyncEvents (copy), GetAsphaltAsset (copy), images (copy), getExplosionMeta (copy), GameSound (copy)
            ClientSyncEvents.ExplosionEffect:fire(p4, p5, p9)

            local v3 = getExplosionMeta(p5)

            if not p7 then
                local explosionSound = v3.explosionSound

                if explosionSound == nil then
                    explosionSound = GameSound.TNT_EXPLODE_1
                end

                if p10 ~= "" then
                    explosionSound = p10 or explosionSound
                end

                AudioManager:playAudio(explosionSound, {
                    rollOffMaxDistance = 300,
                    position = p4,
                    category = AudioCategory.GAMEPLAY
                })
            end

            if p8 then
                return
            end

            local v4 = make("Part", {
                Size = Vector3.new(1, 1, 1),
                Anchored = true,
                CanCollide = false,
                Transparency = 1,
                CFrame = CFrame.new(p4),
                Parent = p2.explosionsFolder
            })

            GameQueryUtil:setQueryIgnored(v4, true)
            Debris:AddItem(v4, 3)

            local v5 = Random.new()
            local v6 = make("ParticleEmitter", {
                LightInfluence = 0.1,
                Acceleration = Vector3.new(0, 4, 0),
                Drag = 3.5,
                Rate = 0,
                Color = ColorSequence.new(v3.explosionParticleColor or Color3.new(0.92, 0.92, 0.92), v3.explosionParticleColor or Color3.new(1, 1, 1)),
                Size = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 2, 1),
                    NumberSequenceKeypoint.new(1, 0)
                }),
                Transparency = NumberSequence.new(0, 1),
                EmissionDirection = Enum.NormalId.Top,
                Lifetime = NumberRange.new(3, 5),
                Rotation = NumberRange.new(0, 360),
                RotSpeed = NumberRange.new(50, 100),
                Speed = NumberRange.new(17, 30),
                SpreadAngle = Vector2.new(100, 100),
                Parent = v4
            })
            local v7 = 25 * p6
            local n1 = 0
            local v8 = false

            while true do
                if v8 then
                    n1 += 1
                else
                    v8 = true
                end

                if n1 < v7 then
                    v6.Texture = GetAsphaltAsset("explosion_frame_" .. tostring(v5:NextInteger(1, 6)), images.effects.explosions)
                    v6:Emit(1)
                    continue
                end

                break
            end
        end)
    end)
end

function self.playExplodeEffect(p11, p12, p13, p14) -- line: 114
    -- upvalues: GameQueryUtil (copy), AudioManager (copy), Maid (copy), make (copy), Debris (copy), GetAsphaltAsset (copy), images (copy), GameSound (copy)
    local v9 = Maid.new()

    if not p14.disableSound then
        v9:GiveTask(AudioManager:playAudio(GameSound.TNT_EXPLODE_1, {
            rollOffMaxDistance = 220,
            position = p12
        }))
    end

    local v10 = make("Part", {
        Size = Vector3.new(1, 1, 1),
        Anchored = true,
        CanCollide = false,
        Transparency = 1,
        CFrame = CFrame.new(p12),
        Parent = p11.explosionsFolder
    })

    GameQueryUtil:setQueryIgnored(v10, true)
    Debris:AddItem(v10, 3)
    v9:GiveTask(v10)

    local v11 = Random.new()
    local v12 = NumberRange.new(17, 30)
    local v13 = NumberRange.new(v12.Min * p13, v12.Max * p13)
    local v14 = make("ParticleEmitter", {
        LightInfluence = 0.1,
        Acceleration = Vector3.new(0, 4, 0),
        Drag = 3.5,
        Rate = 0,
        Color = ColorSequence.new(Color3.new(0.92, 0.92, 0.92), Color3.new(1, 1, 1)),
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 2, 1),
            NumberSequenceKeypoint.new(1, 0)
        }),
        Transparency = NumberSequence.new(0, 1),
        EmissionDirection = Enum.NormalId.Top,
        Lifetime = NumberRange.new(3, 5),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(50, 100),
        Speed = v13,
        SpreadAngle = Vector2.new(100, 100),
        Parent = v10
    })

    v9:GiveTask(v14)

    local v15 = false
    local n2 = 0

    while true do
        if v15 then
            n2 += 1
        else
            v15 = true
        end

        if n2 < 25 then
            v14.Texture = GetAsphaltAsset("explosion_frame_" .. tostring(v11:NextInteger(1, 6)), images.effects.explosions)
            v14:Emit(1)
            continue
        end

        break
    end

    return v9
end

return {
    ExplosionController = KnitClient.CreateController(self.new())
}
