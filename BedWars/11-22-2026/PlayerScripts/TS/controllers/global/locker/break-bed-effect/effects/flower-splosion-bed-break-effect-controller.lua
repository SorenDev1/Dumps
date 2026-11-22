-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, GameQueryUtil, RandomUtil, AudioManager = out.AudioCategory, out.GameQueryUtil, out.RandomUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, ReplicatedStorage, Workspace = services.CollectionService, services.ReplicatedStorage, services.Workspace
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BalloonSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "items", "balloon", "balloon-skin").BalloonSkin
local BedBreakEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "bed-break-effect", "bed-break-effect-type").BedBreakEffectType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local BreakBedEffectController = RuntimeLib.import(script, script.Parent.Parent, "break-bed-effect-controller").BreakBedEffectController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 27
        return "FlowerSplosionBedBreakEffect"
    end,
    __index = BreakBedEffectController
})

self.__index = self

function self.new(...) -- line: 33
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 37
    -- upvalues: BedBreakEffectType (copy), BreakBedEffectController (copy)
    BreakBedEffectController.constructor(p1, BedBreakEffectType.FLOWER_SPLOSION)
    p1.Name = "FlowerSplosionBedBreakEffect"
    p1.springColors = {
        Color3.fromRGB(249, 150, 174),
        Color3.fromRGB(159, 244, 223),
        Color3.fromRGB(246, 240, 163),
        Color3.fromRGB(107, 206, 238),
        Color3.fromRGB(217, 182, 253),
        Color3.fromRGB(135, 221, 89),
        Color3.fromRGB(4, 118, 7)
    }
end

function self.KnitStart(p2) -- line: 42
    -- upvalues: BreakBedEffectController (copy)
    BreakBedEffectController.KnitStart(p2)
end

function self.onBedBreak(p3, _, p5, _, _) -- line: 45
    -- upvalues: RuntimeLib (copy), GameQueryUtil (copy), RandomUtil (copy), AudioManager (copy), Maid (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
    local v3 = Maid.new()

    p3.maid:GiveTask(v3)

    local clone = ReplicatedStorage.Assets.Effects.FlowerSplosionEffect:Clone()

    GameQueryUtil:setQueryIgnored(clone, true)
    clone.Transparency = 1
    clone.CFrame = p5
    clone.Parent = Workspace
    v3:GiveTask(clone)

    local Attachment = clone.Attachment

    for v4, v5 in {
            Attachment.Flower,
            Attachment.Flower1,
            Attachment.Flower2,
            Attachment.Flower3
        } do
        local _ = v4 - 1
        local v6 = RandomUtil.fromList(p3.springColors)[1]

        v5.Color = ColorSequence.new(v6)
    end

    v3:GiveTask(AudioManager:playAudio(GameSound.STAR_KILL_EFFECT, {
        position = p5.Position
    }))
    EffectUtil:playInstanceEffects({
        clone
    })
    RuntimeLib.Promise.delay(4):andThen(function() -- line: 69
        -- upvalues: v3 (copy)
        v3:DoCleaning()
    end)
end

function self.hookBalloon(_, p9, p10) -- line: 74
    -- upvalues: default (copy)
    local v7 = p10:WaitForChild("RopeConstraint", 3)

    if not v7 then
        default.Warn("[FlowerSplosionBedBreakEffect] Missing RopeConstraint on " .. p10:GetFullName())

        return nil
    end

    v7.Attachment0 = p9
    v7.Attachment1 = p10.Balloon.Attachment
end

function self.inflateBalloon(_, p12) -- line: 83
    -- upvalues: default (copy), RandomUtil (copy), make (copy), CollectionService (copy), ReplicatedStorage (copy), Workspace (copy), ClientStore (copy), BalloonSkin (copy), PlaceUtil (copy)
    if not (p12 and p12.PrimaryPart) then
        return nil
    end

    local v8 = if PlaceUtil.isLobbyServer() then BalloonSkin.BALLOON_SKIN_MODELS_LOBBY else BalloonSkin.BALLOON_SKIN_MODELS
    local v9 = if v8 and #v8 > 0 then RandomUtil.fromList(unpack(v8)) else "InflatedBalloon"
    local v10 = ReplicatedStorage:WaitForChild("Assets", 10)

    if not v10 then
        default.Warn("[FlowerSplosionBedBreakEffect] Missing ReplicatedStorage.Assets")

        return nil
    end

    local v11 = v10:WaitForChild("Effects", 3)

    if v11 then
        local v12 = v11:WaitForChild(v9, 3)

        if not v12 then
            default.Warn("[FlowerSplosionBedBreakEffect] Missing balloon effect " .. v9)

            return nil
        end

        local clone = v12:Clone()

        clone.Balloon:SetAttribute("IgnoreProjectileCollision", true)
        clone.Balloon.CFrame = p12:GetPrimaryPartCFrame()
        make("BodyForce", {
            Name = "BodyForce",
            Force = Vector3.new(0, Workspace.Gravity * clone.Balloon.Mass * 7, 0),
            Parent = clone.Balloon
        })

        if v9 == "InflatedBalloon" then
            make("BodyGyro", {
                D = 0,
                CFrame = clone.Balloon.CFrame,
                Parent = clone.Balloon
            })
        else
            make("BodyGyro", {
                D = 1000,
                P = 10,
                CFrame = clone.Balloon.CFrame,
                Parent = clone.Balloon
            })
        end

        clone.Parent = p12
        CollectionService:AddTag(clone, "InflatedBalloon:" .. p12.Name)

        local v14 = Color3.fromRGB(216, 50, 53)
        local myTeam = ClientStore:getState().Game.myTeam
        local v15 = if not myTeam then v14 elseif myTeam == nil then myTeam else myTeam.color

        clone.Balloon.Color = v15
        clone.Balloon.PopEffect.Color = ColorSequence.new(v15)

        return clone
    end

    default.Warn("[FlowerSplosionBedBreakEffect] Missing ReplicatedStorage.Assets.Effects")

    return nil
end

function self.popBalloon(_, p14) -- line: 145
    -- upvalues: RuntimeLib (copy), AudioCategory (copy), AudioManager (copy), GameSound (copy)
    p14.Balloon.BodyForce.Force = Vector3.new(0, 0, 0)
    p14:SetAttribute("DeflatedBalloon", true)
    RuntimeLib.Promise.delay(2):andThen(function() -- line: 149
        -- upvalues: p14 (copy), AudioCategory (copy), AudioManager (copy), GameSound (copy)
        p14:Destroy()
        AudioManager:playAudio(GameSound.BALLOON_POP, {
            position = p14.Balloon.Position,
            category = AudioCategory.COSMETICS
        })
    end)
end

KnitClient.CreateController(self.new())

return nil
