-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, GameQueryUtil = out.DeviceUtil, out.GameQueryUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService = services.Players, services.RunService
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "EffectUtil"
    end
})

self.__index = self

function self.new(...) -- line: 21
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 25
end

function self.playEffects(p2, p3, p4, p5) -- line: 27
    for _, v3 in p3 do
        p2:playEffect(v3, p4, p5)

        if (if p5 == nil then p5 else p5.destroyAfterSec) ~= nil then
            task.delay(p5.destroyAfterSec, function() -- line: 35
                -- upvalues: v3 (copy)
                v3:Destroy()
            end)
        end

        if (if p5 == nil then p5 else p5.disableEffectsAfterSec) ~= nil then
            task.delay(p5.disableEffectsAfterSec, function() -- line: 44
                -- upvalues: p2 (copy), p3 (copy)
                p2:disableEffects(p3)
            end)
        end
    end
end

function self.playEffect(p6, p7, p8, p9) -- line: 50
    -- upvalues: DeviceUtil (copy), GameQueryUtil (copy), KnitClient (copy), Players (copy), RunService (copy)
    if (if p9 == nil then p9 else p9.sizeMultiplier) ~= nil then
        p6:scaleInstance(p7, if p9 == nil then p9 else p9.sizeMultiplier)
    end

    local v5, v6

    if not RunService:IsClient() or DeviceUtil.isHoarceKat() then
        v6 = false
    else
        v5 = KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective() == 0 and p8 ~= nil and Players.LocalPlayer.Character == p8
        v6 = v5
    end

    if p7:IsA("ParticleEmitter") then
        if v6 then
            return nil
        end

        local EmitCount = p7:GetAttribute("EmitCount")

        if EmitCount == nil then
            EmitCount = 1
        end

        local v7 = if p9 == nil then p9 else p9.particleMultiplier

        if v7 ~= 0 and v7 == v7 and v7 and EmitCount > 0 then
            EmitCount = math.max(1, EmitCount * p9.particleMultiplier)
        end

        p7:Emit(EmitCount)
    elseif p7:IsA("BasePart") then
        GameQueryUtil:setQueryIgnored(p7, true)
        p7.CanCollide = false
    elseif p7:IsA("Light") then
        local Duration = p7:GetAttribute("Duration")

        if Duration == nil then
            Duration = 0.12
        end

        task.delay(Duration, function() -- line: 96
            -- upvalues: p7 (copy)
            p7.Enabled = false
        end)
    elseif p7:IsA("Beam") then
        local Duration = p7:GetAttribute("Duration")

        if Duration == nil then
            Duration = 0.12
        end

        task.delay(Duration, function() -- line: 105
            -- upvalues: p7 (copy)
            p7.Enabled = false
        end)
    elseif p7:IsA("Trail") then
        local Duration = p7:GetAttribute("Duration")

        if Duration == nil then
            Duration = 0.12
        end

        task.delay(Duration, function() -- line: 114
            -- upvalues: p7 (copy)
            p7.Enabled = false
        end)
    end

    for v9, child in (p7:GetChildren()) do
        local _ = v9 - 1

        p6:playEffect(child, p8, p9)
    end
end

function self.playInstanceEffects(p10, p11, p12) -- line: 126
    if (if p12 == nil then p12 else p12.sizeMultiplier) ~= nil then
        p10:scaleEffect(p11, if p12 == nil then p12 else p12.sizeMultiplier)
    end

    for _, v10 in p11 do
        p10:playInstanceEffect(v10, p12)

        if (if p12 == nil then p12 else p12.destroyAfterSec) ~= nil then
            task.delay(p12.destroyAfterSec, function() -- line: 147
                -- upvalues: v10 (copy)
                v10:Destroy()
            end)
        end
    end
end

function self.enableInstanceEffect(_, p14) -- line: 153
    -- upvalues: Maid (copy)
    local v11 = Maid.new()

    for _, descendant in p14:GetDescendants() do
        if descendant:IsA("ParticleEmitter") and not descendant.Enabled then
            descendant.Enabled = true
            v11:GiveTask(function() -- line: 159
                -- upvalues: descendant (copy)
                descendant.Enabled = false
            end)
        end

        if descendant:IsA("Light") and not descendant.Enabled then
            descendant.Enabled = true
            v11:GiveTask(function() -- line: 167
                -- upvalues: descendant (copy)
                descendant.Enabled = false
            end)
        end

        if descendant:IsA("Beam") and not descendant.Enabled then
            descendant.Enabled = true
            v11:GiveTask(function() -- line: 175
                -- upvalues: descendant (copy)
                descendant.Enabled = false
            end)
        end

        if descendant:IsA("Trail") and not descendant.Enabled then
            descendant.Enabled = true
            v11:GiveTask(function() -- line: 183
                -- upvalues: descendant (copy)
                descendant.Enabled = false
            end)
        end
    end

    return v11
end

function self.playInstanceEffect(p15, p16, p17) -- line: 191
    -- upvalues: GameQueryUtil (copy)
    if (if p17 == nil then p17 else p17.sizeMultiplier) ~= nil then
        p15:scaleInstance(p16, if p17 == nil then p17 else p17.sizeMultiplier)
    end

    if p16:IsA("ParticleEmitter") then
        local EmitCount = p16:GetAttribute("EmitCount")

        if EmitCount == nil then
            EmitCount = 1
        end

        local EmitDelay = p16:GetAttribute("EmitDelay")
        local EmitDuration = p16:GetAttribute("EmitDuration")

        if EmitDuration ~= 0 and EmitDuration == EmitDuration and EmitDuration then
            p16.Rate = EmitCount
            p16.Enabled = true
            task.delay(EmitDuration, function() -- line: 220
                -- upvalues: p16 (copy)
                p16.Enabled = false
            end)
        elseif EmitDelay ~= 0 and EmitDelay == EmitDelay and EmitDelay then
            local delay = task.delay
            local EmitCount2 = EmitCount

            delay(EmitDelay, function() -- line: 225
                -- upvalues: p16 (copy), EmitCount2 (copy)
                p16:Emit(EmitCount2)
            end)
        else
            p16:Emit(EmitCount)
        end
    elseif p16:IsA("BasePart") then
        GameQueryUtil:setQueryIgnored(p16)
        p16.CanQuery = false
        p16.CanCollide = false
    elseif p16:IsA("Light") then
        local Duration = p16:GetAttribute("Duration")

        if Duration == nil then
            Duration = 0.12
        end

        task.delay(Duration, function() -- line: 242
            -- upvalues: p16 (copy)
            p16.Enabled = false
        end)
    elseif p16:IsA("Beam") then
        local Duration = p16:GetAttribute("Duration")

        if Duration == nil then
            Duration = 0.12
        end

        task.delay(Duration, function() -- line: 251
            -- upvalues: p16 (copy)
            p16.Enabled = false
        end)
    elseif p16:IsA("Trail") then
        local Duration = p16:GetAttribute("Duration")

        if Duration == nil then
            Duration = 0.12
        end

        task.delay(Duration, function() -- line: 260
            -- upvalues: p16 (copy)
            p16.Enabled = false
        end)
    end

    for v13, child in (p16:GetChildren()) do
        local _ = v13 - 1

        p15:playInstanceEffect(child, p17)
    end
end

function self.scaleEffect(p18, p19, p20) -- line: 272
    for _, v14 in p19 do
        p18:scaleInstance(v14, p20)

        local Descendants = v14:GetDescendants();

        ({})[1] = p18;
        ({})[1] = p20

        for v15, v16 in Descendants do
            local _ = v15 - 1

            p18:scaleInstance(v16, p20)
        end
    end
end

function self.scaleInstance(_, p22, p23) -- line: 284
    if p22:IsA("ParticleEmitter") then
        local Keypoints = p22.Size.Keypoints
        local v17 = table.create(#Keypoints)

        for v18, v19 in Keypoints do
            local _ = v18 - 1

            v17[v18] = NumberSequenceKeypoint.new(v19.Time, v19.Value * p23, v19.Envelope * p23)
        end

        p22.Size = NumberSequence.new(v17)
        p22.Speed = NumberRange.new(p22.Speed.Min * p23, p22.Speed.Max * p23)
        p22.Acceleration *= p23
    elseif p22:IsA("Beam") then
        p22.Width0 *= p23
        p22.Width1 *= p23
        p22.CurveSize0 *= p23
        p22.CurveSize1 *= p23
    elseif p22:IsA("Trail") then
        local Keypoints = p22.WidthScale.Keypoints
        local v20 = table.create(#Keypoints)

        for v21, v22 in Keypoints do
            local _ = v21 - 1

            v20[v21] = NumberSequenceKeypoint.new(v22.Time, v22.Value * p23, v22.Envelope * p23)
        end

        p22.WidthScale = NumberSequence.new(v20)
    end
end

function self.disableEffects(_, p25) -- line: 320
    local function v23(p26) -- line: 322
        if p26:IsA("ParticleEmitter") or p26:IsA("Light") or p26:IsA("Beam") or p26:IsA("Trail") then
            p26.Enabled = false
        end
    end

    for v24, v25 in p25 do
        v23(v25, v24 - 1, p25)
    end
end

function self.toggleEffects(_, p28, p29, p30) -- line: 337
    -- upvalues: Linear (copy), default (copy)
    local Descendants = p28:GetDescendants()

    local function v26(p31) -- line: 339
        -- upvalues: p29 (copy), p30 (copy), Linear (copy), default (copy)
        if not p31:IsA("Beam") and not p31:IsA("ParticleEmitter") and not p31:IsA("Trail") then
            return
        end

        if p31:GetAttribute("originalNumberSequence") == nil then
            p31:SetAttribute("originalNumberSequence", p31.Transparency)
        end

        if p30 ~= nil and p30 > 0 then
            default(0.5, Linear, function(p32) -- line: 345
                -- upvalues: p31 (copy), p29 (copy)
                local Keypoints = p31.Transparency.Keypoints

                local function v27(p33) -- line: 347
                    -- upvalues: p32 (copy), p31 (copy), p29 (copy)
                    local Time = p33.Time
                    local _math = math
                    local v28 = if p29 then 1 - p32 else p32
                    local v29

                    for v30, v31 in p31:GetAttribute("originalNumberSequence").Keypoints do
                        local _ = v30 - 1

                        if v31.Time == p33.Time == true then
                            v29 = v31
                            break
                        end

                        v29 = nil
                    end

                    if v29 ~= nil then
                        v29 = v29.Value
                    end

                    if v29 == nil then
                        v29 = 0
                    end

                    return NumberSequenceKeypoint.new(Time, _math.clamp(v28, v29, 1), p33.Envelope)
                end

                local v32 = table.create(#Keypoints)

                for v33, v34 in Keypoints do
                    v32[v33] = v27(v34, v33 - 1, Keypoints)
                end

                p31.Transparency = NumberSequence.new(v32)
            end)
        else
            local v35

            if p29 then
                v35 = p31:GetAttribute("originalNumberSequence")
            else
                local Keypoints = p31:GetAttribute("originalNumberSequence").Keypoints

                local function v36(p34) -- line: 388
                    return NumberSequenceKeypoint.new(p34.Time, 1, p34.Envelope)
                end

                local v37 = table.create(#Keypoints)

                for v38, v39 in Keypoints do
                    local _ = v38 - 1

                    v37[v38] = v36(v39)
                end

                v35 = NumberSequence.new(v37)
            end

            p31.Transparency = v35
        end
    end

    for v40, v41 in Descendants do
        v26(v41, v40 - 1, Descendants)
    end
end

function self.tweenEffectTransparency(_, p36, p37, p38, p39) -- line: 407
    -- upvalues: Linear (copy), default (copy)
    default(p38, if p39 == nil then Linear else p39, function(p40) -- line: 411
        -- upvalues: p36 (copy), p37 (copy)
        for _, v43 in p36 do
            local Descendants = v43:GetDescendants()

            local function v44(p41) -- line: 414
                -- upvalues: p40 (copy), p37 (copy)
                if p41:IsA("Beam") or p41:IsA("Trail") or p41:IsA("ParticleEmitter") then
                    p41.Transparency = NumberSequence.new(p40 * p37)
                elseif p41:IsA("BasePart") or p41:IsA("Decal") or p41:IsA("Texture") then
                    local v45 = p40 * p37

                    if p41.Transparency ~= v45 then
                        p41.Transparency = v45
                    end
                end
            end

            for v46, v47 in Descendants do
                v44(v47, v46 - 1, Descendants)
            end
        end
    end, 0, 1)
end

function self.setEffectTransparencyStrength(_, p43, p44) -- line: 431
    local v48 = math.clamp(p44, 0, 1e999)

    for _, v49 in p43 do
        local Descendants = v49:GetDescendants()

        local function v50(p45) -- line: 436
            -- upvalues: v48 (copy)
            if not (p45:IsA("Beam") or p45:IsA("Trail") or p45:IsA("ParticleEmitter")) then
                if p45:IsA("Decal") or p45:IsA("Texture") then
                    local OriginalTransparency = p45:GetAttribute("OriginalTransparency")

                    if OriginalTransparency == 0 then
                        p45:SetAttribute("OriginalTransparency", p45.Transparency)
                        OriginalTransparency = p45.Transparency
                    elseif OriginalTransparency ~= OriginalTransparency or not OriginalTransparency then
                        p45:SetAttribute("OriginalTransparency", p45.Transparency)
                        OriginalTransparency = p45.Transparency
                    end

                    p45.Transparency = OriginalTransparency * v48
                end
            else
                local OriginalTransparency = p45:GetAttribute("OriginalTransparency")

                if not OriginalTransparency then
                    p45:SetAttribute("OriginalTransparency", p45.Transparency)
                    OriginalTransparency = p45.Transparency
                end

                local Keypoints = OriginalTransparency.Keypoints
                local v51 = table.create(#Keypoints)

                for v52, v53 in Keypoints do
                    local _ = v52 - 1

                    v51[v52] = NumberSequenceKeypoint.new(v53.Time, v53.Value * v48)
                end

                p45.Transparency = NumberSequence.new(v51)
            end
        end

        for v54, v55 in Descendants do
            v50(v55, v54 - 1, Descendants)
        end
    end
end

return {
    EffectUtil = self
}
