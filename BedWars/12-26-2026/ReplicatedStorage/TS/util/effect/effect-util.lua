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

function self.colorEffect(_, p22, p23) -- line: 284
    for _, v17 in p22 do
        local t4 = {
            v17
        }
        local v18 = #t4
        local Descendants = v17:GetDescendants()

        table.move(Descendants, 1, #Descendants, v18 + 1, t4)

        for _, v19 in t4 do
            if v19:IsA("ParticleEmitter") or v19:IsA("Trail") then
                v19.Color = p23
            end
        end
    end
end

function self.scaleInstance(_, p25, p26) -- line: 297
    if p25:IsA("ParticleEmitter") then
        local Keypoints = p25.Size.Keypoints
        local v21 = table.create(#Keypoints)

        for v22, v23 in Keypoints do
            local _ = v22 - 1

            v21[v22] = NumberSequenceKeypoint.new(v23.Time, v23.Value * p26, v23.Envelope * p26)
        end

        p25.Size = NumberSequence.new(v21)
        p25.Speed = NumberRange.new(p25.Speed.Min * p26, p25.Speed.Max * p26)
        p25.Acceleration *= p26
    elseif p25:IsA("Beam") then
        p25.Width0 *= p26
        p25.Width1 *= p26
        p25.CurveSize0 *= p26
        p25.CurveSize1 *= p26
    elseif p25:IsA("Trail") then
        local Keypoints = p25.WidthScale.Keypoints
        local v25 = table.create(#Keypoints)

        for v26, v27 in Keypoints do
            local _ = v26 - 1

            v25[v26] = NumberSequenceKeypoint.new(v27.Time, v27.Value * p26, v27.Envelope * p26)
        end

        p25.WidthScale = NumberSequence.new(v25)
    end
end

function self.disableEffects(_, p28) -- line: 333
    local function v28(p29) -- line: 335
        if p29:IsA("ParticleEmitter") or p29:IsA("Light") or p29:IsA("Beam") or p29:IsA("Trail") then
            p29.Enabled = false
        end
    end

    for v29, v30 in p28 do
        v28(v30, v29 - 1, p28)
    end
end

function self.toggleEffects(_, p31, p32, p33) -- line: 350
    -- upvalues: Linear (copy), default (copy)
    local Descendants = p31:GetDescendants()

    local function v31(p34) -- line: 352
        -- upvalues: p32 (copy), p33 (copy), Linear (copy), default (copy)
        if not p34:IsA("Beam") and not p34:IsA("ParticleEmitter") and not p34:IsA("Trail") then
            return
        end

        if p34:GetAttribute("originalNumberSequence") == nil then
            p34:SetAttribute("originalNumberSequence", p34.Transparency)
        end

        if p33 ~= nil and p33 > 0 then
            default(0.5, Linear, function(p35) -- line: 358
                -- upvalues: p34 (copy), p32 (copy)
                local Keypoints = p34.Transparency.Keypoints

                local function v32(p36) -- line: 360
                    -- upvalues: p35 (copy), p34 (copy), p32 (copy)
                    local Time = p36.Time
                    local _math = math
                    local v33 = if p32 then 1 - p35 else p35
                    local v34

                    for v35, v36 in p34:GetAttribute("originalNumberSequence").Keypoints do
                        local _ = v35 - 1

                        if v36.Time == p36.Time == true then
                            v34 = v36
                            break
                        end

                        v34 = nil
                    end

                    if v34 ~= nil then
                        v34 = v34.Value
                    end

                    if v34 == nil then
                        v34 = 0
                    end

                    return NumberSequenceKeypoint.new(Time, _math.clamp(v33, v34, 1), p36.Envelope)
                end

                local v38 = table.create(#Keypoints)

                for v39, v40 in Keypoints do
                    v38[v39] = v32(v40, v39 - 1, Keypoints)
                end

                p34.Transparency = NumberSequence.new(v38)
            end)
        else
            local v41

            if p32 then
                v41 = p34:GetAttribute("originalNumberSequence")
            else
                local Keypoints = p34:GetAttribute("originalNumberSequence").Keypoints

                local function v42(p37) -- line: 401
                    return NumberSequenceKeypoint.new(p37.Time, 1, p37.Envelope)
                end

                local v44 = table.create(#Keypoints)

                for v45, v46 in Keypoints do
                    local _ = v45 - 1

                    v44[v45] = v42(v46)
                end

                v41 = NumberSequence.new(v44)
            end

            p34.Transparency = v41
        end
    end

    for v47, v48 in Descendants do
        v31(v48, v47 - 1, Descendants)
    end
end

function self.tweenEffectTransparency(_, p39, p40, p41, p42) -- line: 420
    -- upvalues: Linear (copy), default (copy)
    default(p41, if p42 == nil then Linear else p42, function(p43) -- line: 424
        -- upvalues: p39 (copy), p40 (copy)
        for _, v50 in p39 do
            local Descendants = v50:GetDescendants()

            local function v51(p44) -- line: 427
                -- upvalues: p43 (copy), p40 (copy)
                if p44:IsA("Beam") or p44:IsA("Trail") or p44:IsA("ParticleEmitter") then
                    p44.Transparency = NumberSequence.new(p43 * p40)
                elseif p44:IsA("BasePart") or p44:IsA("Decal") or p44:IsA("Texture") then
                    local v52 = p43 * p40

                    if p44.Transparency ~= v52 then
                        p44.Transparency = v52
                    end
                end
            end

            for v53, v54 in Descendants do
                v51(v54, v53 - 1, Descendants)
            end
        end
    end, 0, 1)
end

function self.setEffectTransparencyStrength(_, p46, p47) -- line: 444
    local v55 = math.clamp(p47, 0, 1e999)

    for _, v56 in p46 do
        local Descendants = v56:GetDescendants()

        local function v57(p48) -- line: 449
            -- upvalues: v55 (copy)
            if not (p48:IsA("Beam") or p48:IsA("Trail") or p48:IsA("ParticleEmitter")) then
                if p48:IsA("Decal") or p48:IsA("Texture") then
                    local OriginalTransparency = p48:GetAttribute("OriginalTransparency")

                    if OriginalTransparency == 0 then
                        p48:SetAttribute("OriginalTransparency", p48.Transparency)
                        OriginalTransparency = p48.Transparency
                    elseif OriginalTransparency ~= OriginalTransparency or not OriginalTransparency then
                        p48:SetAttribute("OriginalTransparency", p48.Transparency)
                        OriginalTransparency = p48.Transparency
                    end

                    p48.Transparency = OriginalTransparency * v55
                end
            else
                local OriginalTransparency = p48:GetAttribute("OriginalTransparency")

                if not OriginalTransparency then
                    p48:SetAttribute("OriginalTransparency", p48.Transparency)
                    OriginalTransparency = p48.Transparency
                end

                local Keypoints = OriginalTransparency.Keypoints
                local v59 = table.create(#Keypoints)

                for v60, v61 in Keypoints do
                    local _ = v60 - 1

                    v59[v60] = NumberSequenceKeypoint.new(v61.Time, v61.Value * v55)
                end

                p48.Transparency = NumberSequence.new(v59)
            end
        end

        for v62, v63 in Descendants do
            v57(v63, v62 - 1, Descendants)
        end
    end
end

return {
    EffectUtil = self
}
