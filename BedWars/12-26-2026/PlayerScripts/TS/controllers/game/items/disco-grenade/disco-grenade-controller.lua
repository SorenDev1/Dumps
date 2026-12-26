-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, RunService, TweenService, Workspace = services.ReplicatedStorage, services.RunService, services.TweenService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local DiscoGrenadeBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "balance-file").DiscoGrenadeBalance
local ConquerorBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "conqueror-balance").ConquerorBalance
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 21
        return "DiscoGrenadeController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 27
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 31
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "DiscoGrenadeController"
end

function self.KnitStart(p2) -- line: 35
    -- upvalues: AudioManager (copy), KnitController (copy), default (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    default.Client:Get("DiscoExplode"):Connect(function(p3) -- line: 37
        -- upvalues: p2 (copy), AudioManager (copy), GameSound (copy)
        local v3 = AudioManager:playAudio(GameSound.DISCO_BEAT, {
            looped = true,
            position = p3.position
        })

        task.delay(5, function() -- line: 43
            -- upvalues: v3 (copy)
            v3:Stop()
            v3:Destroy()
        end)
        p2:createDiscoBallEffect(p3.position, p3.radius)
    end)
    default.Client:Get("DiscoDancing"):Connect(function(_) -- line: 49
    end)
end

function self.createDiscoBallEffect(p5, p6, p7) -- line: 51
    -- upvalues: ReplicatedStorage (copy), RunService (copy), Workspace (copy), DiscoGrenadeBalance (copy)
    local clone = ReplicatedStorage.Assets.Effects.DiscoBall:Clone()

    clone:PivotTo(CFrame.new(p6 + Vector3.new(0, 9, 0)))
    clone.Parent = Workspace

    local v5 = p5:createBuffRadius(p6, p7)
    local n1 = 0
    local connection

    connection = RunService.Heartbeat:Connect(function(p8) -- line: 61
        -- upvalues: clone (copy), n1 (ref), connection (ref)
        if not clone.PrimaryPart then
            connection:Disconnect()

            return nil
        end

        local _CFrame = clone.PrimaryPart.CFrame
        local v7 = CFrame.Angles(0, math.rad(n1 * 3.141592653589793), 0)

        clone.PrimaryPart.CFrame = _CFrame * v7
        n1 += p8
    end)
    task.delay(DiscoGrenadeBalance.DURATION, function() -- line: 71
        -- upvalues: clone (copy), v5 (copy), connection (ref)
        clone:Destroy()
        connection:Disconnect()
        v5:Destroy()
    end)
end

function self.createBuffRadius(_, p10, _) -- line: 77
    -- upvalues: make (copy), TweenService (copy), Workspace (copy), ConquerorBalance (copy), BLOCK_SIZE (copy)
    local v8 = Color3.fromRGB(107, 255, 255)
    local t4 = {
        Size = Vector3.new(0.2, 0, 0),
        Parent = Workspace
    }

    t4.CFrame = CFrame.new(p10) - Vector3.new(0, BLOCK_SIZE / 2, 0)
    t4.Orientation = Vector3.new(0, 0, 90)
    t4.Shape = Enum.PartType.Cylinder
    t4.Color = v8
    t4.Transparency = 0.5
    t4.CastShadow = false
    t4.Material = Enum.Material.ForceField
    t4.Reflectance = 0
    t4.Anchored = true
    t4.CanCollide = false
    t4.CanTouch = false
    t4.CanQuery = false

    local v11 = make("Part", t4)
    local v13 = TweenService:Create(v11, TweenInfo.new(0.5, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut), {
        Size = Vector3.new(0.2, ConquerorBalance.CONQUEROR_FLAG_RADIUS, ConquerorBalance.CONQUEROR_FLAG_RADIUS)
    })

    v13:Play()

    local connection

    connection = v13.Completed:Connect(function() -- line: 104
        -- upvalues: v11 (copy), connection (ref), TweenService (copy), ConquerorBalance (copy)
        TweenService:Create(v11, TweenInfo.new(0.75, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut), {
            Size = Vector3.new(0.5, ConquerorBalance.CONQUEROR_FLAG_RADIUS, ConquerorBalance.CONQUEROR_FLAG_RADIUS),
            Position = Vector3.new(v11.Position.X, v11.Position.Y + 0.25 + 0.1, v11.Position.Z)
        }):Play()
        connection:Disconnect()
    end)

    return v11
end

KnitClient.CreateController(self.new())

return nil
