-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 15
        return "VengefulPoisonBuffController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 21
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 25
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "VengefulPoisonBuffController"
end

function self.KnitStart(p2) -- line: 29
    -- upvalues: KnitController (copy), default (copy)
    KnitController.KnitStart(p2)
    default.Client:Get("SnakePoisonNova"):Connect(function(p3) -- line: 31
        -- upvalues: p2 (copy)
        p2:playFartEffect(p3.position)
    end)
end

function self.playFartEffect(_, p5) -- line: 35
    -- upvalues: Maid (copy), make (copy), Workspace (copy), BedwarsImageId (copy), PlaceUtil (copy)
    local v3 = Maid.new()
    local v4 = make("Part", {
        Size = Vector3.new(4, 4, 4),
        Transparency = 1,
        Anchored = true,
        CanCollide = false,
        Shape = Enum.PartType.Ball,
        Position = p5,
        Parent = Workspace
    })

    v3:GiveTask(v4)

    local v5 = make("ParticleEmitter", {
        Enabled = false,
        Color = ColorSequence.new(Color3.new(0.07, 0.76, 0.07)),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.65),
            NumberSequenceKeypoint.new(0.25, 0.65, 0.2),
            NumberSequenceKeypoint.new(1, 1)
        }),
        Texture = BedwarsImageId.SMOKE,
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 3, 0.5),
            NumberSequenceKeypoint.new(1, 5, 1)
        }),
        Lifetime = NumberRange.new(5, 10),
        SpreadAngle = Vector2.new(180, 180),
        Speed = NumberRange.new(1, 2),
        Parent = v4
    })
    local v6 = make("Attachment", {
        Position = Vector3.new(0, -1, 0),
        Orientation = Vector3.new(90, 0, 0),
        Parent = v4
    })
    local v7 = make("ParticleEmitter", {
        Enabled = false,
        Color = ColorSequence.new(Color3.new(0.07, 0.76, 0.07)),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.65),
            NumberSequenceKeypoint.new(0.25, 0.65, 0.2),
            NumberSequenceKeypoint.new(1, 1)
        }),
        Texture = BedwarsImageId.SMOKE,
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 2, 0.5),
            NumberSequenceKeypoint.new(1, 4, 1)
        }),
        Lifetime = NumberRange.new(3, 6),
        SpreadAngle = Vector2.new(10, 180),
        Speed = NumberRange.new(3, 7),
        Parent = v6
    })
    local v8 = if PlaceUtil.isLobbyServer() then 20 else 100

    v5:Emit(v8)
    v7:Emit(v8)
    task.delay(2, function() -- line: 81
        -- upvalues: v3 (copy)
        v3:DoCleaning()
    end)
end

KnitClient.CreateController(self.new())

return nil
