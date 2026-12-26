-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, RandomUtil, AudioManager = out.AudioCategory, out.RandomUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Debris, ReplicatedStorage, RunService, TweenService = services.Debris, services.ReplicatedStorage, services.RunService, services.TweenService
local Workspace = services.Workspace
local BedBreakEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "bed-break-effect", "bed-break-effect-type").BedBreakEffectType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local BreakBedEffectController = RuntimeLib.import(script, script.Parent.Parent, "break-bed-effect-controller").BreakBedEffectController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 23
        return "FirewoodBedBreakEffectController"
    end,
    __index = BreakBedEffectController
})

self.__index = self

function self.new(...) -- line: 29
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 33
    -- upvalues: BedBreakEffectType (copy), BreakBedEffectController (copy)
    BreakBedEffectController.constructor(p1, BedBreakEffectType.FIREWOOD)
    p1.Name = "FirewoodBedBreakEffectController"
end

function self.KnitStart(p2) -- line: 37
    -- upvalues: BreakBedEffectController (copy)
    BreakBedEffectController.KnitStart(p2)
end

function self.onBedBreak(p3, _, p5, p6) -- line: 40
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), Maid (copy), ReplicatedStorage (copy), RunService (copy), TweenService (copy), Workspace (copy), GameSound (copy)
    local v3 = Maid.new()

    p3.maid:GiveTask(v3)

    local clone = ReplicatedStorage.Assets.Misc.StoneAxe:Clone()

    clone:PivotTo(p5 + Vector3.new(-9, 4, 1))
    clone:ScaleTo(5)
    clone.Parent = Workspace
    v3:GiveTask(clone)

    local clone2 = ReplicatedStorage.Assets.Misc.Logs:Clone()

    clone2:PivotTo(p5)
    clone2.Parent = Workspace
    v3:GiveTask(clone2)

    local Descendants = clone2.logs:GetDescendants()

    local function v4(p7) -- line: 56
        return p7:IsA("BasePart")
    end

    local t4 = {}
    local n1 = 0

    for v5, v6 in Descendants do
        local _ = v5 - 1

        if v6:IsA("BasePart") == true then
            n1 += 1
            t4[n1] = v6
        end
    end

    local function v7(p8, p9) -- line: 69
        return p8.Name > p9.Name
    end

    table.sort(t4, v7)

    local function v8(p10) -- line: 75
        p10.Transparency = 1
    end

    for v9, v10 in t4 do
        local _ = v9 - 1

        v10.Transparency = 1
    end

    local Descendants2 = clone2.fire:GetDescendants()

    local function v11(p11) -- line: 82
        if p11:IsA("ParticleEmitter") then
            p11.Enabled = false
        end
    end

    for v12, v13 in Descendants2 do
        local _ = v12 - 1

        if v13:IsA("ParticleEmitter") then
            v13.Enabled = false
        end
    end

    local v14 = KnitClient.Controllers.BreakBedEffectUtilController:createBedClone(p6)

    if v14 then
        v14.Name = "BedBreakEffectBedClone"
        v14:PivotTo(p5)
        v14.Parent = Workspace
        v3:GiveTask(v14)

        local Descendants = v14:GetDescendants()

        local function v15(p12) -- line: 98
            -- upvalues: v3 (copy), v14 (copy), TweenService (copy)
            if p12:IsA("MeshPart") then
                TweenService:Create(p12, TweenInfo.new(2.356194490192345), {
                    Transparency = 1
                }):Play()
                v3:GiveTask(task.delay(2.356194490192345, function() -- line: 103
                    -- upvalues: v14 (copy)
                    v14:Destroy()
                end))
            end
        end

        for v16, v17 in Descendants do
            v15(v17, v16 - 1, Descendants)
        end

        v3:GiveTask(task.spawn(function() -- line: 111
            -- upvalues: p3 (copy), v3 (copy), clone2 (copy), t4 (copy), v14 (copy), AudioCategory (copy), AudioManager (copy), RunService (copy), TweenService (copy), GameSound (copy)
            task.wait(0.39269908169872414)

            local Pivot = v14:GetPivot()
            local v18 = true

            v3:GiveTask(task.delay(2.356194490192345, function() -- line: 115
                -- upvalues: v18 (ref)
                v18 = false
            end))

            while v18 do
                local n2 = 0
                local connection = nil

                connection = RunService.Heartbeat:Connect(function(p13) -- line: 121
                    -- upvalues: Pivot (copy), n2 (ref), connection (ref), v14 (copy)
                    n2 += p13

                    local v21 = math.sin((math.pow(0.7853981633974483 - n2 + 1.5, 4))) / 2 * 0.25

                    v14:PivotTo(Pivot + Vector3.new(v21, v21, v21))

                    if n2 >= 0.7853981633974483 then
                        connection:Disconnect()
                    end
                end)
                v3:GiveTask(connection)

                local v23 = #t4
                local v24 = t4[v23]

                t4[v23] = nil

                if v24 then
                    TweenService:Create(v24, TweenInfo.new(0.5), {
                        Transparency = 0
                    }):Play()
                end

                p3:spawnDebris(math.random(8, 12), math.random() * 0.25 + 0.25, v14:GetPivot().Position, 2, 1)
                v3:GiveTask(AudioManager:playAudio(GameSound.WOOD_BREAK, {
                    position = v14:GetPivot().Position,
                    category = AudioCategory.COSMETICS
                }))
                task.wait(0.7853981633974483)
            end

            local Descendants = clone2.fire:GetDescendants()

            local function v25(p14) -- line: 151
                if p14:IsA("ParticleEmitter") then
                    p14.Enabled = true
                end
            end

            for v26, v27 in Descendants do
                local _ = v26 - 1

                if v27:IsA("ParticleEmitter") then
                    v27.Enabled = true
                end
            end

            v3:GiveTask(AudioManager:playAudio(GameSound.FIRE_START, {
                position = v14:GetPivot().Position
            }))
            v3:GiveTask(AudioManager:playAudio(GameSound.FIRE_LOOP, {
                looped = true,
                position = v14:GetPivot().Position,
                category = AudioCategory.COSMETICS
            }))
        end))
    end

    local n3 = 0
    local connection = RunService.Heartbeat:Connect(function(p15) -- line: 170
        -- upvalues: clone (copy), n3 (ref)
        n3 += p15

        local v28 = CFrame.new(clone.Part.CFrame.Position)
        local v32 = CFrame.Angles(0, 0, (math.rad(math.pow(math.sin(n3 * 4), 4) * -90)))

        clone.Part.CFrame = v28 * v32
    end)

    v3:GiveTask(connection)
    v3:GiveTask(task.delay(2.356194490192345, function() -- line: 177
        -- upvalues: clone (copy), connection (copy), TweenService (copy)
        TweenService:Create(clone.Handle, TweenInfo.new(1), {
            Transparency = 1
        }):Play()
        connection:Disconnect()
        task.delay(1, function() -- line: 182
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
    end))
end

function self.spawnDebris(_, p17, p18, p19, p20, p21) -- line: 187
    -- upvalues: RandomUtil (copy), make (copy), Debris (copy), TweenService (copy), Workspace (copy)
    local t5 = {
        Color3.fromRGB(237, 189, 135),
        Color3.fromRGB(171, 140, 105),
        Color3.fromRGB(199, 135, 64)
    }
    local n4 = 0
    local v33 = false

    while true do
        if v33 then
            n4 += 1
        else
            v33 = true
        end

        if n4 < p17 then
            local t6 = {
                Anchored = false,
                Size = Vector3.new(p18, p18, p18)
            }

            t6.CFrame = CFrame.new(p19) * CFrame.Angles(math.random() * 2 * 3.141592653589793, math.random() * 2 * 3.141592653589793, math.random() * 2 * 3.141592653589793)
            t6.CanCollide = false
            t6.Color = RandomUtil.fromList(unpack(t5))
            t6.Parent = Workspace

            local v34 = make("Part", t6)

            v34:ApplyImpulse((Vector3.new((math.random() - 0.5) * p20, (math.random() - 0.5) * p20, (math.random() - 0.5) * p20)))
            TweenService:Create(v34, TweenInfo.new(p21, Enum.EasingStyle.Linear), {
                Transparency = 1
            }):Play()
            Debris:AddItem(v34, p21)
            continue
        end

        break
    end
end

KnitClient.CreateController(self.new())

return nil
