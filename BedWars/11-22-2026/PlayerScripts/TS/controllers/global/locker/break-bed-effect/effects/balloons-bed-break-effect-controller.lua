-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, RandomUtil, AudioManager = out.AudioCategory, out.RandomUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, ReplicatedStorage, Workspace = services.CollectionService, services.ReplicatedStorage, services.Workspace
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BalloonSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "items", "balloon", "balloon-skin").BalloonSkin
local BedBreakEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "bed-break-effect", "bed-break-effect-type").BedBreakEffectType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local BreakBedEffectController = RuntimeLib.import(script, script.Parent.Parent, "break-bed-effect-controller").BreakBedEffectController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 25
        return "BalloonsBedBreakEffect"
    end,
    __index = BreakBedEffectController
})

self.__index = self

function self.new(...) -- line: 31
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 35
    -- upvalues: BedBreakEffectType (copy), BreakBedEffectController (copy)
    BreakBedEffectController.constructor(p1, BedBreakEffectType.BALLOONS)
    p1.Name = "BalloonsBedBreakEffect"
end

function self.KnitStart(p2) -- line: 39
    -- upvalues: BreakBedEffectController (copy)
    BreakBedEffectController.KnitStart(p2)
end

function self.onBedBreak(p3, _, p5, p6, _) -- line: 42
    -- upvalues: RuntimeLib (copy), default (copy), AudioManager (copy), KnitClient (copy), Maid (copy), make (copy), Workspace (copy), GameSound (copy)
    local v3 = Maid.new()

    p3.maid:GiveTask(v3)

    local v4 = KnitClient.Controllers.BreakBedEffectUtilController:createBedClone(p6)

    v3:GiveTask(v4)
    v4:PivotTo(p5)

    for v5, descendant in (v4:GetDescendants()) do
        local _ = v5 - 1

        if descendant:IsA("BasePart") then
            descendant.Anchored = false
            descendant.CanCollide = false
            make("WeldConstraint", {
                Part0 = descendant,
                Part1 = v4.PrimaryPart,
                Parent = descendant
            })
        end
    end

    v4.Parent = Workspace

    local v6 = v4:WaitForChild("Root", 1)

    if not (if v6 == nil then v6 else v6:IsA("BasePart")) then
        default.Warn("[BalloonsBedBreakEffect] Missing Root block on " .. v4:GetFullName())
        v3:DoCleaning()

        return nil
    end

    local v7 = make("Attachment", {
        Parent = v6
    })
    local t4 = {}
    local n1 = 0
    local v8 = false

    while true do
        if v8 then
            n1 += 1
        else
            v8 = true
        end

        if n1 < 3 then
            task.delay(n1 * 0.25, function() -- line: 96
                -- upvalues: p3 (copy), v3 (copy), v4 (copy), v7 (copy), t4 (copy), AudioManager (copy), GameSound (copy)
                local v9 = p3:inflateBalloon(v4)

                if not v9 then
                    return
                end

                table.insert(t4, v9)
                p3:hookBalloon(v7, v9)
                v3:GiveTask(v9)
                AudioManager:playAudio(GameSound.BALLOON_INFLATE, {
                    position = v9.Balloon.Position
                })
            end)
            continue
        end

        break
    end

    local v10 = #t4 / 2 + 7

    for v11, v12 in t4 do
        local v13 = v11 - 1

        RuntimeLib.Promise.delay(7 + v13 / 2):andThen(function() -- line: 115
            -- upvalues: p3 (copy), v12 (copy)
            if v12.Parent then
                p3:popBalloon(v12)
            end
        end)
    end

    task.delay(v10, function() -- line: 125
        -- upvalues: v3 (copy)
        v3:DoCleaning()
    end)
end

function self.hookBalloon(_, p9, p10) -- line: 129
    -- upvalues: default (copy)
    local v14 = p10:WaitForChild("RopeConstraint", 3)

    if not (if v14 == nil then v14 else v14:IsA("RopeConstraint")) then
        default.Warn("[BalloonsBedBreakEffect] Missing RopeConstraint on " .. p10:GetFullName())

        return nil
    end

    v14.Attachment0 = p9
    v14.Attachment1 = p10.Balloon.Attachment
end

function self.inflateBalloon(_, p12) -- line: 142
    -- upvalues: default (copy), RandomUtil (copy), make (copy), CollectionService (copy), ReplicatedStorage (copy), Workspace (copy), ClientStore (copy), BalloonSkin (copy), PlaceUtil (copy)
    if not (p12 and p12.PrimaryPart) then
        return nil
    end

    local v15 = if PlaceUtil.isLobbyServer() then BalloonSkin.BALLOON_SKIN_MODELS_LOBBY else BalloonSkin.BALLOON_SKIN_MODELS
    local v16 = if v15 and #v15 > 0 then RandomUtil.fromList(unpack(v15)) else "InflatedBalloon"
    local v17 = ReplicatedStorage:WaitForChild("Assets", 10)

    if v17 then
        local v18 = v17:WaitForChild("Effects", 3)

        if not v18 then
            default.Warn("[BalloonsBedBreakEffect] Missing ReplicatedStorage.Assets.Effects")

            return nil
        end

        local v19 = v18:WaitForChild(v16, 3)

        if not (if v19 == nil then v19 else v19:IsA("Accessory")) then
            default.Warn("[BalloonsBedBreakEffect] Missing balloon effect " .. v16)

            return nil
        end

        local clone = v19:Clone()

        clone.Balloon:SetAttribute("IgnoreProjectileCollision", true)
        clone.Balloon.CFrame = p12:GetPrimaryPartCFrame()
        make("BodyForce", {
            Name = "BodyForce",
            Force = Vector3.new(0, Workspace.Gravity * clone.Balloon.Mass * 7, 0),
            Parent = clone.Balloon
        })

        if v16 == "InflatedBalloon" then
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

        local v21 = Color3.fromRGB(216, 50, 53)
        local myTeam = ClientStore:getState().Game.myTeam
        local v22 = if not myTeam then v21 elseif myTeam == nil then myTeam else myTeam.color

        clone.Balloon.Color = v22
        clone.Balloon.PopEffect.Color = ColorSequence.new(v22)

        return clone
    end

    default.Warn("[BalloonsBedBreakEffect] Missing ReplicatedStorage.Assets")

    return nil
end

function self.popBalloon(_, p14) -- line: 208
    -- upvalues: RuntimeLib (copy), AudioCategory (copy), AudioManager (copy), GameSound (copy)
    p14.Balloon.BodyForce.Force = Vector3.new(0, 0, 0)
    p14:SetAttribute("DeflatedBalloon", true)
    RuntimeLib.Promise.delay(2):andThen(function() -- line: 212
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
