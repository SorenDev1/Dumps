-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players = services.CollectionService, services.Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EntityDamageEventZap = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "network").EntityDamageEventZap
local VisualizerUtils = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "visualizer", "visualizer-utils").VisualizerUtils
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local StatusEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-util").StatusEffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "VisualizerController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 23
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 27
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "VisualizerController"
    p1.entityVisualMaidMap = {}
end

function self.KnitStart(p2) -- line: 32
    -- upvalues: KnitClient (copy), CollectionService (copy), Players (copy), ClientSyncEvents (copy), EntityDamageEventZap (copy), VisualizerUtils (copy), EntityUtil (copy), StatusEffectUtil (copy)
    ClientSyncEvents.ProjectileLaunched:connect(function(p3) -- line: 34
        -- upvalues: VisualizerUtils (copy)
        if p3:isCancelled() or p3.shooter == nil then
            return nil
        end

        for _, v3 in (p3:getActiveStatusEffects()) do
            VisualizerUtils.visualizeProjectileEffect(v3.statusEffect, p3.shooter, p3.projectile)
        end
    end)
    EntityDamageEventZap.On(function(p4, _, _, _, p8, _, _, _, _, _, _, _, _, _) -- line: 47
        -- upvalues: VisualizerUtils (copy), StatusEffectUtil (copy)
        if not p8 then
            return nil
        end

        for _, v4 in (StatusEffectUtil:getAllActive(p8)) do
            VisualizerUtils.visualizeHitEffect(v4.statusEffect, p8, p4)
        end
    end)
    ClientSyncEvents.EntityChangeHeldItem:connect(function(p18) -- line: 57
        -- upvalues: p2 (copy), Players (copy), VisualizerUtils (copy), StatusEffectUtil (copy)
        task.spawn(function() -- line: 58
            -- upvalues: p18 (copy), p2 (copy), Players (copy), VisualizerUtils (copy), StatusEffectUtil (copy)
            local v5 = p18.entity:getInstance()

            if not v5 then
                return nil
            end

            local v6 = p18.entity:getHandItemInstanceFromCharacter()

            if not v6 then
                return nil
            end

            for _, v7 in (StatusEffectUtil:getAllActive(v5)) do
                VisualizerUtils.visualizeWeaponEffect(v7.statusEffect, v5, v6, 1)
                VisualizerUtils.visualizeToolEffect(v7.statusEffect, v5, v6, 1)

                if Players:GetPlayerFromCharacter(p18.entity:getInstance()) == Players.LocalPlayer then
                    p2:applyVisualToViewmodelItem(v7.statusEffect, v5, v6.Name)
                end
            end
        end)
    end)
    ClientSyncEvents.StatusEffectAdded:connect(function(p19) -- line: 78
        -- upvalues: p2 (copy), Players (copy), VisualizerUtils (copy), EntityUtil (copy)
        local entityInstance = p19.entityInstance

        if not entityInstance then
            return nil
        end

        local PlayerFromCharacter = Players:GetPlayerFromCharacter(entityInstance)

        if not PlayerFromCharacter then
            return nil
        end

        local v8 = EntityUtil:getEntity(PlayerFromCharacter)

        if not v8 then
            return nil
        end

        local v9 = v8:getHandItemInstanceFromCharacter()

        if not v9 then
            return nil
        end

        if PlayerFromCharacter == Players.LocalPlayer then
            p2:applyVisualToViewmodelItem(p19.statusEffect, p19.entityInstance, v9.Name)
        end

        VisualizerUtils.visualizeWeaponEffect(p19.statusEffect, p19.entityInstance, v9, 1)
        VisualizerUtils.visualizeToolEffect(p19.statusEffect, p19.entityInstance, v9, 1)
    end)
    ClientSyncEvents.ViewModelItemAdded:connect(function(p20) -- line: 101
        -- upvalues: VisualizerUtils (copy), EntityUtil (copy), StatusEffectUtil (copy)
        local v10 = EntityUtil:getLocalPlayerEntity()

        if v10 ~= nil then
            v10 = v10:getInstance()
        end

        if not v10 then
            return nil
        end

        for _, v11 in (StatusEffectUtil:getAllActive(v10)) do
            VisualizerUtils.visualizeWeaponEffect(v11.statusEffect, v10, p20.item, 0)
            VisualizerUtils.visualizeToolEffect(v11.statusEffect, v10, p20.item, 0)
        end
    end)
    CollectionService:GetInstanceAddedSignal("visualizer_hidden_in_first"):Connect(function(p21) -- line: 116
        -- upvalues: p2 (copy), KnitClient (copy)
        if KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective() == 0 then
            p2:hideVisuals(p21)
        end
    end)
    KnitClient.Controllers.CameraPerspectiveController.PerspectiveChanged:Connect(function(p22) -- line: 123
        -- upvalues: p2 (copy), CollectionService (copy)
        local visualizer_hidden_in_first = CollectionService:GetTagged("visualizer_hidden_in_first")

        if p22 == 0 then
            for _, v12 in visualizer_hidden_in_first do
                p2:hideVisuals(v12)
            end
        else
            for _, v13 in visualizer_hidden_in_first do
                p2:showVisuals(v13)
            end
        end
    end)
    ClientSyncEvents.ProjectileEffectVisualized:connect(function(p23) -- line: 136
        -- upvalues: p2 (copy)
        p2:addMaidToVisualMap(p23.effect, p23.fromEntity, p23.visualizerMaid)
    end)
    ClientSyncEvents.HitEffectVisualized:connect(function(p24) -- line: 139
        -- upvalues: p2 (copy)
        p2:addMaidToVisualMap(p24.effect, p24.fromEntity, p24.visualizerMaid)
    end)
    ClientSyncEvents.WeaponEffectVisualized:connect(function(p25) -- line: 142
        -- upvalues: p2 (copy)
        p2:addMaidToVisualMap(p25.effect, p25.fromEntity, p25.visualizerMaid)
        p2:checkHideVisuals(p25.fromEntity)
    end)
    ClientSyncEvents.StatusEffectRemoved:connect(function(p26) -- line: 146
        -- upvalues: p2 (copy)
        p2:clearVisualsForEffect(p26.statusEffect, p26.entityInstance)
    end)
end

function self.checkHideVisuals(p27, p28) -- line: 150
    -- upvalues: KnitClient (copy), CollectionService (copy), Players (copy)
    if Players.LocalPlayer.Character == p28 and KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective() == 0 then
        for _, v14 in (CollectionService:GetTagged("visualizer_hidden_in_first")) do
            p27:hideVisuals(v14)
        end
    end
end

function self.hideVisuals(_, p30) -- line: 160
    if p30:IsA("ParticleEmitter") then
        p30:Clear()

        if p30.Enabled then
            p30.Enabled = false
        end
    end

    if p30:IsA("Beam") and p30.Enabled then
        p30.Enabled = false
    end

    if p30:IsA("Trail") and p30.Enabled then
        p30.Enabled = false
    end
end

function self.showVisuals(_, p32) -- line: 179
    if p32:IsA("ParticleEmitter") and not p32.Enabled then
        p32.Enabled = true
    end

    if p32:IsA("Beam") and not p32.Enabled then
        p32.Enabled = true
    end

    if p32:IsA("Trail") and not p32.Enabled then
        p32.Enabled = true
    end
end

function self.applyVisualToViewmodelItem(_, p34, p35, p36) -- line: 196
    -- upvalues: KnitClient (copy), VisualizerUtils (copy)
    local v15 = KnitClient.Controllers.ViewmodelController:getViewModel()

    if v15 ~= nil then
        v15 = v15:WaitForChild(p36, 1)
    end

    if not v15 then
        return nil
    end

    VisualizerUtils.visualizeWeaponEffect(p34, p35, v15, 0)
end

function self.clearVisualsForEffect(p37, p38, p39) -- line: 207
    local v16 = p37.entityVisualMaidMap[p39]

    if not v16 then
        return false
    end

    local v17 = v16[p38]

    if not v17 then
        return false
    end

    local function v18(p40) -- line: 217
        return p40:DoCleaning()
    end

    for v19, v20 in v17 do
        local _ = v19 - 1

        v20:DoCleaning()
    end

    return true
end

function self.addMaidToVisualMap(p41, p42, p43, p44) -- line: 228
    local v21 = p41.entityVisualMaidMap[p43]
    local v22 = if v21 == nil then v21 else v21[p42]

    if v22 == nil then
        v22 = {}
    end

    if v21 then
        table.insert(v22, p44)
        v21[p42] = v22
        p41.entityVisualMaidMap[p43] = v21
    else
        local t4 = {}

        t4[p42] = { p44 }
        p41.entityVisualMaidMap[p43] = t4
    end
end

KnitClient.CreateController(self.new())

return nil
