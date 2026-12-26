-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, ColorUtil, AudioManager = out.AudioCategory, out.ColorUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local OutQuad = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").OutQuad
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "string-utils")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local CFrameUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cframe", "cframe-util").CFrameUtil
local TeamColorHex = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "team", "team-color-hex").TeamColorHex
local BedBreakEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "bed-break-effect", "bed-break-effect-type").BedBreakEffectType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local MathUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "math-util").MathUtil
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local BreakBedEffectController = RuntimeLib.import(script, script.Parent.Parent, "break-bed-effect-controller").BreakBedEffectController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 28
        return "ConfettiBedBreakEffectController"
    end,
    __index = BreakBedEffectController
})

self.__index = self

function self.new(...) -- line: 34
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 38
    -- upvalues: BedBreakEffectType (copy), BreakBedEffectController (copy)
    BreakBedEffectController.constructor(p1, BedBreakEffectType.CONFETTI)
    p1.Name = "ConfettiBedBreakEffectController"
end

function self.KnitStart(p2) -- line: 42
    -- upvalues: BreakBedEffectController (copy)
    BreakBedEffectController.KnitStart(p2)
end

function self.onBedBreak(p3, _, p5, p6, p7) -- line: 45
    task.spawn(function() -- line: 46
        -- upvalues: p3 (copy), p5 (copy), p6 (copy), p7 (copy)
        p3:createEffect(p5, p7, p6)
    end)
end

function self.createEffect(p8, p9, p10, p11) -- line: 50
    -- upvalues: AudioCategory (copy), ColorUtil (copy), AudioManager (copy), KnitClient2 (copy), OutQuad (copy), Maid (copy), ReplicatedStorage (copy), Workspace (copy), v1 (copy), default (copy), CFrameUtil (copy), TeamColorHex (copy), GameSound (copy), MathUtil (copy), PlaceUtil (copy)
    local v4 = Maid.new()
    local v5 = Maid.new()

    p8.maid:GiveTask(v4)
    p8.maid:GiveTask(v5)

    local clone = ReplicatedStorage.Assets.Effects.ConfettiBedBreakParticle:Clone()

    clone:PivotTo(p9)
    clone.Parent = Workspace
    clone.ConfettiParticle:Emit(80)
    v4:GiveTask(task.delay(3, function() -- line: 60
        -- upvalues: clone (copy)
        clone:Destroy()
    end))
    p8.maid:GiveTask(clone)

    local clone2 = ReplicatedStorage.Assets.Misc.SlicedBed:Clone()

    p8.maid:GiveTask(clone2)
    v4:GiveTask(task.spawn(function() -- line: 68
        -- upvalues: p11 (copy), clone2 (copy), ColorUtil (copy), KnitClient2 (copy), v1 (copy), TeamColorHex (copy), PlaceUtil (copy)
        local v6

        if PlaceUtil.isLobbyServer() then
            v6 = ColorUtil.hexColor(TeamColorHex.red)
        else
            v6 = KnitClient2.Controllers.TeamController:getTeamById(p11)

            if v6 ~= nil then
                v6 = v6.color
            end
        end

        if not v6 then
            return nil
        end

        local Children = clone2.Pivot.Align:GetChildren()

        local function v7(p12) -- line: 84
            -- upvalues: v6 (ref), ColorUtil (copy), v1 (copy)
            if not p12:IsA("MeshPart") then
                return nil
            end

            if v1.includes(string.lower(p12.Name), "blanket") then
                p12.Color = ColorUtil.brighten(v6, 0.2)

                return nil
            end

            if v1.includes(string.lower(p12.Name), "mattress") then
                p12.Color = v6
            end
        end

        for v8, v9 in Children do
            v7(v9, v8 - 1, Children)
        end
    end))
    clone2:PivotTo(p9)
    clone2.Parent = Workspace

    local Children = clone2.Pivot.Align:GetChildren()

    local function v10(p13) -- line: 103
        return p13:IsA("MeshPart")
    end

    local t4 = {}
    local n1 = 0

    for v11, v12 in Children do
        local _ = v11 - 1

        if v12:IsA("MeshPart") == true then
            n1 += 1
            t4[n1] = v12
        end
    end

    local n2 = 0
    local n3 = 0
    local v13

    p8.maid:GiveTask(task.spawn(function() -- line: 121
        -- upvalues: p8 (copy), p10 (copy), v4 (copy), clone2 (copy), t4 (copy), n2 (ref), n3 (ref), v13 (ref), AudioCategory (copy), AudioManager (copy), OutQuad (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), CFrameUtil (copy), GameSound (copy), MathUtil (copy)
        for _, v14 in t4 do
            if v13 == nil then
                v13 = v14
            end

            v4:GiveTask(task.spawn(function() -- line: 127
                -- upvalues: v14 (copy), p8 (copy), p10 (copy), v4 (copy), clone2 (copy), n2 (ref), n3 (ref), AudioCategory (copy), AudioManager (copy), OutQuad (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), CFrameUtil (copy), GameSound (copy), MathUtil (copy)
                local Position = v14.Position

                if tick() - n2 > 0.5 then
                    v4:GiveTask(AudioManager:playAudio(GameSound.FIREWORK_LAUNCH, {
                        position = Position,
                        parent = clone2.PrimaryPart,
                        playbackSpeedMultiplier = MathUtil.randomFloatMaxInclusive(0.8, 1.2),
                        category = AudioCategory.COSMETICS
                    }))
                    n2 = tick()
                end

                local v15 = MathUtil.randomFloatMaxInclusive(-5, 5)
                local v16 = MathUtil.randomFloatMaxInclusive(-5, 5)
                local v18 = p10 + Vector3.new(v15, 5 + MathUtil.randomFloatMaxInclusive(0, 6), v16)
                local v19 = (v18 - Position).Magnitude / MathUtil.randomFloatMaxInclusive(18, 24)
                local v23 = Vector3.new(MathUtil.randomFloatMaxInclusive(-1, 1) * 200, MathUtil.randomFloatMaxInclusive(-1, 1) * 200, MathUtil.randomFloatMaxInclusive(-1, 1) * 200)
                local n4 = 0
                local v24 = tick()

                default(v19, OutQuad, function(p14) -- line: 153
                    -- upvalues: Position (copy), v18 (copy), v23 (copy), n4 (ref), v24 (ref), v14 (copy), CFrameUtil (copy)
                    n4 = tick() - v24
                    v24 = tick()

                    local v25 = Position:Lerp(v18, p14)

                    CFrameUtil.setPosition(v14, v25)

                    local v26 = n4

                    CFrameUtil.rotateLocalDegrees(v14, v23 * v26)
                end, 0, 1)
                p8.maid:GiveTask(task.spawn(function() -- line: 162
                    -- upvalues: v18 (copy), v19 (copy), v14 (copy), p8 (copy), clone2 (copy), n3 (ref), AudioCategory (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), MathUtil (copy)
                    task.wait(v19 * 0.9)
                    v14:Destroy()

                    if tick() - n3 > 0.5 then
                        p8.maid:GiveTask(AudioManager:playAudio(GameSound.CONFETTI, {
                            position = v18,
                            parent = clone2.PrimaryPart,
                            playbackSpeedMultiplier = MathUtil.randomFloatMaxInclusive(0.8, 1.2),
                            category = AudioCategory.COSMETICS
                        }))
                        n3 = tick()
                    end

                    local clone = ReplicatedStorage.Assets.Effects.ConfettiBedBreakParticle:Clone()

                    clone:PivotTo(CFrame.new(v18))
                    clone.Parent = Workspace
                    clone.ConfettiParticle:Emit(50)
                    p8.maid:GiveTask(clone)
                    p8.maid:GiveTask(task.delay(3, function() -- line: 183
                        -- upvalues: clone (copy)
                        clone:Destroy()
                    end))
                end))
            end))
            task.wait(0.05)
        end
    end))
    p8.maid:GiveTask(task.spawn(function() -- line: 192
        -- upvalues: v4 (copy), v5 (copy)
        task.wait(6)
        v5:DoCleaning()
        v4:DoCleaning()
    end))
end

KnitClient.CreateController(self.new())

return nil
