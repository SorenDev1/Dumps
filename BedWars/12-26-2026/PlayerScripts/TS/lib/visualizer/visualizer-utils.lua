-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, ReplicatedStorage, Workspace = services.CollectionService, services.ReplicatedStorage, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local StatusEffectMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-meta").StatusEffectMeta
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local VisualizerAttachments = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "visualizer", "visualizer-type").VisualizerAttachments
local v1 = make("Folder", {
    Name = "VisualizedEffectInstances",
    Parent = Workspace
})
local getVisualizersForEffect
local t1 = {}

function t1.visualizeHitEffect(p1, p2, p3) -- line: 22
    -- upvalues: Maid (copy), ClientSyncEvents (copy), EffectUtil (copy), getVisualizersForEffect (ref)
    local PrimaryPart = p3.PrimaryPart

    if PrimaryPart ~= nil then
        PrimaryPart = PrimaryPart.Position
    end

    if not PrimaryPart then
        return nil
    end

    local HitEffect = getVisualizersForEffect(p1, "HitEffect")

    if not HitEffect then
        return nil
    end

    for _, v2 in HitEffect do
        local clone = v2:Clone()

        if not clone then
            return nil
        end

        task.spawn(function() -- line: 40
            -- upvalues: p1 (copy), p2 (copy), p3 (copy), clone (copy), Maid (copy), ClientSyncEvents (copy), EffectUtil (copy)
            local v3 = Maid.new()

            EffectUtil:playEffects(clone:GetChildren(), p3)
            v3:GiveTask(clone)
            task.delay(2, function() -- line: 44
                -- upvalues: v3 (copy)
                v3:DoCleaning()
            end)
            ClientSyncEvents.HitEffectVisualized:fire(v3, p2, p1, p3)
        end)
    end
end

local scaleFirstPersonVisual, handleParticleEmitterEffect, handleBeamEffect

function t1.visualizeWeaponEffect(p4, p5, p6, p7) -- line: 53
    -- upvalues: Maid (copy), CollectionService (copy), ClientSyncEvents (copy), getItemMeta (copy), VisualizerAttachments (copy), getVisualizersForEffect (ref), scaleFirstPersonVisual (ref), handleParticleEmitterEffect (ref), handleBeamEffect (ref)
    local v4 = getItemMeta(p6.Name)

    if not v4.sword then
        return nil
    end

    local firstPerson = v4.firstPerson

    if firstPerson ~= nil then
        firstPerson = firstPerson.scale
    end

    if firstPerson == nil then
        firstPerson = 1
    end

    local Handle = p6:FindFirstChild("Handle")

    if not Handle then
        return nil
    end

    local Weapon = getVisualizersForEffect(p4, "Weapon")

    if not Weapon or p6:GetAttribute("Visualizer_" .. p4) == true then
        return nil
    end

    p6:SetAttribute("Visualizer_" .. p4, true)

    for _, v5 in Weapon do
        local clone = v5:Clone()

        if not clone then
            return nil
        end

        if p7 == 1 then
            CollectionService:AddTag(clone, "visualizer_hidden_in_first")
        else
            scaleFirstPersonVisual(clone, firstPerson * 0.7)
        end

        local v6 = Handle:FindFirstChild(VisualizerAttachments.VisualTopAttachment)
        local v7 = Handle:FindFirstChild(VisualizerAttachments.VisualMiddleAttachment)
        local v8 = Handle:FindFirstChild(VisualizerAttachments.VisualBottomAttachment)

        if not v8 or not v7 or not v6 then
            return nil
        end

        task.spawn(function() -- line: 95
            -- upvalues: p4 (copy), p5 (copy), p6 (copy), p7 (copy), Handle (copy), clone (copy), v6 (copy), v8 (copy), Maid (copy), ClientSyncEvents (copy), handleParticleEmitterEffect (ref), handleBeamEffect (ref)
            local v9 = Maid.new()

            v9:GiveTask(function() -- line: 97
                -- upvalues: p4 (copy), p6 (copy)
                p6:SetAttribute("Visualizer_" .. p4, false)
            end)

            if clone:IsA("ParticleEmitter") then
                local ViewmodelRotation = clone:GetAttribute("ViewmodelRotation")

                if ViewmodelRotation ~= nil and p7 == 0 then
                    clone.Rotation = NumberRange.new(ViewmodelRotation)
                end

                handleParticleEmitterEffect(v9, clone, Handle)
            elseif clone:IsA("Beam") then
                handleBeamEffect(v9, clone, v8, v6)
            end

            ClientSyncEvents.WeaponEffectVisualized:fire(v9, p5, p4, p6)
        end)
    end
end

local handleTrailEffect

function t1.visualizeProjectileEffect(p8, p9, p10) -- line: 115
    -- upvalues: Maid (copy), ClientSyncEvents (copy), VisualizerAttachments (copy), getVisualizersForEffect (ref), handleParticleEmitterEffect (ref), handleTrailEffect (ref)
    local Projectile = getVisualizersForEffect(p8, "Projectile")

    if not Projectile then
        return nil
    end

    local Descendants = p10:GetDescendants()

    local function v10(p11) -- line: 121
        if p11:IsA("Attachment") then
            return p11
        end
    end

    local t2 = {}
    local n1 = 0

    for v11, v12 in Descendants do
        local _ = v11 - 1
        local v13 = if v12:IsA("Attachment") then v12 else nil

        if v13 ~= nil then
            n1 += 1
            t2[n1] = v13
        end
    end

    for _, v14 in Projectile do
        local clone = v14:Clone()

        if not clone then
            return nil
        end

        local function v15(p12) -- line: 143
            -- upvalues: VisualizerAttachments (copy)
            return p12.Name == VisualizerAttachments.VisualTopAttachment
        end

        local v16

        for v17, v18 in t2 do
            local _ = v17 - 1

            if v18.Name == VisualizerAttachments.VisualTopAttachment == true then
                v16 = v18
                break
            end

            v16 = nil
        end

        local function v19(p13) -- line: 156
            -- upvalues: VisualizerAttachments (copy)
            return p13.Name == VisualizerAttachments.VisualBottomAttachment
        end

        local v20

        for v21, v22 in t2 do
            local _ = v21 - 1

            if v22.Name == VisualizerAttachments.VisualBottomAttachment == true then
                v20 = v22
                break
            end

            v20 = nil
        end

        if not v16 or not v20 then
            return nil
        end

        task.spawn(function() -- line: 172
            -- upvalues: p8 (copy), p9 (copy), p10 (copy), clone (copy), v16 (ref), v20 (ref), Maid (copy), ClientSyncEvents (copy), handleParticleEmitterEffect (ref), handleTrailEffect (ref)
            local v23 = Maid.new()

            if clone:IsA("Trail") then
                handleTrailEffect(v23, clone, v20, v16)
            elseif clone:IsA("ParticleEmitter") then
                handleParticleEmitterEffect(v23, clone, v16)
            end

            ClientSyncEvents.ProjectileEffectVisualized:fire(v23, p9, p8, p10)
            p10.AncestryChanged:Connect(function() -- line: 180
                -- upvalues: v23 (copy)
                v23:DoCleaning()
            end)
        end)
    end
end

function t1.visualizeToolEffect(p14, p15, p16, p17) -- line: 187
    -- upvalues: Maid (copy), CollectionService (copy), ClientSyncEvents (copy), getItemMeta (copy), VisualizerAttachments (copy), getVisualizersForEffect (ref), scaleFirstPersonVisual (ref), handleParticleEmitterEffect (ref), handleBeamEffect (ref)
    local v24 = getItemMeta(p16.Name)

    if not v24.breakBlock then
        return nil
    end

    local firstPerson = v24.firstPerson

    if firstPerson ~= nil then
        firstPerson = firstPerson.scale
    end

    if firstPerson == nil then
        firstPerson = 1
    end

    local Handle = p16:FindFirstChild("Handle")

    if not Handle then
        return nil
    end

    local Tool = getVisualizersForEffect(p14, "Tool")

    if not Tool or p16:GetAttribute("Visualizer_" .. p14) == true then
        return nil
    end

    p16:SetAttribute("Visualizer_" .. p14, true)

    for _, v25 in Tool do
        local clone = v25:Clone()

        if not clone then
            return nil
        end

        if p17 == 1 then
            CollectionService:AddTag(clone, "visualizer_hidden_in_first")
        else
            scaleFirstPersonVisual(clone, firstPerson * 0.7)
        end

        local v26 = Handle:FindFirstChild(VisualizerAttachments.VisualTopAttachment)
        local v27 = Handle:FindFirstChild(VisualizerAttachments.VisualMiddleAttachment)
        local v28 = Handle:FindFirstChild(VisualizerAttachments.VisualBottomAttachment)

        if not v28 or not v27 or not v26 then
            return nil
        end

        task.spawn(function() -- line: 229
            -- upvalues: p14 (copy), p15 (copy), p16 (copy), p17 (copy), Handle (copy), clone (copy), v26 (copy), v28 (copy), Maid (copy), ClientSyncEvents (copy), handleParticleEmitterEffect (ref), handleBeamEffect (ref)
            local v29 = Maid.new()

            v29:GiveTask(function() -- line: 231
                -- upvalues: p14 (copy), p16 (copy)
                p16:SetAttribute("Visualizer_" .. p14, false)
            end)

            if clone:IsA("ParticleEmitter") then
                local ViewmodelRotation = clone:GetAttribute("ViewmodelRotation")

                if ViewmodelRotation ~= nil and p17 == 0 then
                    clone.Rotation = NumberRange.new(ViewmodelRotation)
                end

                handleParticleEmitterEffect(v29, clone, Handle)
            elseif clone:IsA("Beam") then
                handleBeamEffect(v29, clone, v28, v26)
            end

            ClientSyncEvents.WeaponEffectVisualized:fire(v29, p15, p14, p16)
        end)
    end
end

function scaleFirstPersonVisual(p18, p19) -- line: 248
    -- upvalues: EffectUtil (copy)
    EffectUtil:scaleEffect({
        p18
    }, p19)

    if p18:IsA("ParticleEmitter") then
        p18.Lifetime = NumberRange.new(p18.Lifetime.Min * p19, p18.Lifetime.Max * p19)
        p18.Rate *= p19

        local Keypoints = p18.Transparency.Keypoints
        local v31 = table.create(#Keypoints)

        for v32, v33 in Keypoints do
            local _ = v32 - 1

            v31[v32] = NumberSequenceKeypoint.new(v33.Time, v33.Value * p19, v33.Envelope * p19)
        end

        p18.Transparency = NumberSequence.new(v31)
    elseif p18:IsA("Beam") then
        local Keypoints = p18.Transparency.Keypoints
        local v35 = table.create(#Keypoints)

        for v36, v37 in Keypoints do
            local _ = v36 - 1

            v35[v36] = NumberSequenceKeypoint.new(v37.Time, v37.Value * p19, v37.Envelope * p19)
        end

        p18.Transparency = NumberSequence.new(v35)
    end
end

function handleBeamEffect(p20, p21, p22, p23) -- line: 278
    p21.Parent = p22
    p21.Attachment0 = p22
    p21.Attachment1 = p23
    p21.Enabled = true
    p20:GiveTask(function() -- line: 283
        -- upvalues: p21 (copy)
        p21.Enabled = false
        task.delay(1, function() -- line: 285
            -- upvalues: p21 (copy)
            p21:Destroy()
        end)
    end)
end

function handleParticleEmitterEffect(p24, p25, p26) -- line: 290
    p25.Parent = p26
    p25.Enabled = true
    p25.LockedToPart = true
    p24:GiveTask(function() -- line: 294
        -- upvalues: p25 (copy)
        p25.Enabled = false
        task.delay(2.5, function() -- line: 296
            -- upvalues: p25 (copy)
            p25:Destroy()
        end)
    end)
end

function handleTrailEffect(p27, p28, p29, p30) -- line: 301
    -- upvalues: v1 (copy)
    p28.Attachment0 = p29
    p28.Attachment1 = p30
    p28.Parent = v1
    p27:GiveTask(function() -- line: 305
        -- upvalues: p28 (copy)
        task.delay(4, function() -- line: 306
            -- upvalues: p28 (copy)
            p28:Destroy()
        end)
    end)
end

function getVisualizersForEffect(p31, p32) -- line: 311
    -- upvalues: ReplicatedStorage (copy), StatusEffectMeta (copy)
    local visualizer = StatusEffectMeta[p31].visualizer

    if not visualizer then
        return
    end

    local v38 = ReplicatedStorage.Assets.Effects.Visualizer:FindFirstChild(visualizer)

    if v38 ~= nil then
        v38 = v38:FindFirstChild(p32)
    end

    if v38 and v38:IsA("Folder") then
        return v38:GetChildren()
    end

    return nil
end

return {
    VisualizerUtils = t1
}
