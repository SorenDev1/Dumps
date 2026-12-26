-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, MathExtras, AudioManager = out.AudioCategory, out.MathExtras, out.AudioManager
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local InOutExpo, Linear, OutExpo = v1.InOutExpo, v1.Linear, v1.OutExpo
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, TweenService, Workspace = services.ReplicatedStorage, services.TweenService, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 24
        return "SnowglobeKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 30
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 34
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, p2)
    KillEffect.setPlayDefaultKillEffect(p1, false)
end

function self.onKill(p3, _, p5, p6) -- line: 38
    -- upvalues: AudioCategory (copy), MathExtras (copy), AudioManager (copy), InOutExpo (copy), Linear (copy), OutExpo (copy), Maid (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), default (copy), GameSound (copy), KillEffect (copy)
    local v4 = Maid.new()

    p5.Archivable = true

    local clone = p5:Clone()

    clone.Parent = Workspace

    if clone.PrimaryPart then
        clone.PrimaryPart.Anchored = true
    end

    local Descendants = clone:GetDescendants()

    local function v5(p7) -- line: 47
        if not p7:IsA("Part") then
            return
        end

        p7.CanCollide = false
        p7.CanQuery = false
        p7.CanTouch = false
    end

    for v6, v7 in Descendants do
        local _ = v6 - 1

        if v7:IsA("Part") then
            v7.CanCollide = false
            v7.CanQuery = false
            v7.CanTouch = false
        end
    end

    KillEffect.hideCharacter(p3, p5)

    local clone2 = ReplicatedStorage.Assets.Misc.SnowglobeKillEffect:Clone()

    clone2:PivotTo(p6)
    clone2.Parent = Workspace
    v4:GiveTask(clone2)

    local n1 = 0
    local Descendants2 = clone2.Root:GetDescendants()
    local t4 = {}
    local n2 = 0

    for v8, v9 in Descendants2 do
        local _ = v8 - 1
        local v10

        if v9:IsA("BasePart") then
            local Magnitude = v9.Size.Magnitude

            n1 += Magnitude
            v10 = true
            v9.Transparency = 1
        else
            v10 = false
        end

        if v10 == true then
            n2 += 1
            t4[n2] = v9
        end
    end

    local function v11(p8) -- line: 83
        local v13 = tonumber(string.split(p8, "_")[1])

        if v13 == nil then
            error("Invalid name: " .. p8)
        end

        return v13
    end

    local t5 = {}

    for _, v14 in t4 do
        local v15 = false

        for _, v16 in t5 do
            ({})[1] = v14

            local v17

            for v18, v19 in v16 do
                local _ = v18 - 1
                local Name = v19.Name
                local v21 = tonumber(string.split(Name, "_")[1])

                if v21 == nil then
                    error("Invalid name: " .. Name)
                end

                local Name2 = v14.Name
                local v23 = tonumber(string.split(Name2, "_")[1])

                if v23 == nil then
                    error("Invalid name: " .. Name2)
                end

                if v21 == v23 == true then
                    v17 = v19
                    break
                end

                v17 = nil
            end

            if v17 then
                v15 = true
                table.insert(v16, v14)
                break
            end
        end

        if not v15 then
            table.insert(t5, {
                v14
            })
        end
    end

    local function v24(p9, p10) -- line: 119
        local Name = p9[1].Name
        local v26 = tonumber(string.split(Name, "_")[1])

        if v26 == nil then
            error("Invalid name: " .. Name)
        end

        local Name2 = p10[1].Name
        local v28 = tonumber(string.split(Name2, "_")[1])

        if v28 == nil then
            error("Invalid name: " .. Name2)
        end

        return v26 < v28
    end

    table.sort(t5, v24)

    local Scale = clone:GetScale()
    local Pivot = clone:GetPivot()
    local v29 = default(1, Linear, function(p11) -- line: 126
        -- upvalues: clone (copy), Scale (copy), Pivot (copy), MathExtras (copy)
        clone:ScaleTo(MathExtras:lerp(Scale, 0.1, p11))
        clone:PivotTo(Pivot:Lerp(Pivot - Vector3.new(0, 0.4, 0), p11))
    end)

    v4:GiveTask((task.spawn(function() -- line: 133
        -- upvalues: p6 (copy), v4 (copy), clone (copy), clone2 (copy), n1 (ref), t4 (copy), t5 (copy), v29 (copy), AudioCategory (copy), AudioManager (copy), InOutExpo (copy), OutExpo (copy), ReplicatedStorage (copy), TweenService (copy), default (copy), GameSound (copy)
        v29:Wait()
        v4:GiveTask(task.spawn(function() -- line: 135
            -- upvalues: v4 (copy), n1 (ref), t5 (copy), TweenService (copy)
            for _, v30 in t5 do
                local function v31(p12, p13) -- line: 137
                    return p12 + p13.Size.Magnitude
                end

                local n3 = 0

                for i = 1, #v30 do
                    local v33 = v30[i]
                    local _ = i - 1

                    n3 += v33.Size.Magnitude
                end

                local v34 = n3 / n1 * 3

                for _, v35 in v30 do
                    local CFrame = v35.CFrame

                    v35.CFrame = CFrame + Vector3.new(0, 5, 0)

                    local v36 = TweenService:Create(v35, TweenInfo.new(1), {
                        Transparency = 0,
                        CFrame = CFrame
                    })

                    v4:GiveTask(v36)
                    v36:Play()
                end

                task.wait(v34)
            end
        end))
        task.delay(3.5, function() -- line: 163
            -- upvalues: p6 (copy), clone (copy), clone2 (copy), t4 (copy), AudioCategory (copy), AudioManager (copy), InOutExpo (copy), OutExpo (copy), ReplicatedStorage (copy), TweenService (copy), default (copy), GameSound (copy)
            if not (clone.Parent and clone2.Parent) then
                return nil
            end

            clone.Parent = clone2

            local v37 = default(1, InOutExpo, function(p14) -- line: 168
                -- upvalues: p6 (copy), clone2 (copy)
                clone2:PivotTo(p6 * CFrame.Angles(0, 0, (math.rad(math.sin(p14 * 2 * 3.141592653589793 * 1.5) * 30))))
            end)
            local clone3 = ReplicatedStorage.Assets.Effects.Snowflake:Clone()

            clone3.Parent = clone2.Root["32_globe_outer"]
            clone3.Enabled = true
            clone3.Lifetime = NumberRange.new(1.5, 2.5)
            clone3.Speed = NumberRange.new(0.25, 0.75)
            clone3.Drag = 0.15
            clone3.EmissionDirection = Enum.NormalId.Bottom
            clone3.Size = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(0.5, 0.25, 0.05),
                NumberSequenceKeypoint.new(1, 0)
            })
            clone3.Rate = 10
            AudioManager:playAudio(GameSound.SANTA_BELLS, {
                playbackSpeedMultiplier = 1.5,
                position = p6.Position,
                category = AudioCategory.COSMETICS
            })
            v37:Wait()
            task.wait(1.5)
            task.spawn(function() -- line: 190
                -- upvalues: clone3 (copy), OutExpo (copy), default (copy)
                default(1, OutExpo, function(p15) -- line: 191
                    -- upvalues: clone3 (copy)
                    clone3.Transparency = NumberSequence.new(p15)
                end)
            end)

            local function v40(p16) -- line: 195
                -- upvalues: TweenService (copy)
                TweenService:Create(p16, TweenInfo.new(1), {
                    Transparency = 1
                }):Play()
            end

            for v41, v42 in t4 do
                local _ = v41 - 1

                TweenService:Create(v42, TweenInfo.new(1), {
                    Transparency = 1
                }):Play()
            end

            local Descendants = clone:GetDescendants()

            local function v43(p17) -- line: 204
                -- upvalues: TweenService (copy)
                if p17:IsA("BasePart") then
                    TweenService:Create(p17, TweenInfo.new(1), {
                        Transparency = 1
                    }):Play()
                end
            end

            for v44, v45 in Descendants do
                v43(v45, v44 - 1, Descendants)
            end

            task.delay(1, function() -- line: 214
                -- upvalues: clone2 (copy)
                return clone2:Destroy()
            end)
        end)
    end)))
    v4:GiveTask(function() -- line: 220
        -- upvalues: v29 (copy)
        v29:Cancel()
    end)

    return v4
end

return self
