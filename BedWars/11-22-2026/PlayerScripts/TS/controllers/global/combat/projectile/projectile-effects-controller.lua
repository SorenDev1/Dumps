-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, RandomUtil, AudioManager = out.AudioCategory, out.RandomUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local network = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "network")
local ProjectileImpactZap, ProjectileLaunchZap = network.ProjectileImpactZap, network.ProjectileLaunchZap
local ProjectileUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "combat", "projectile-util").ProjectileUtil
local PlayerEntity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entities", "player-entity").PlayerEntity
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local getItemSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "item-skin", "item-skin-meta").getItemSkinMeta
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ProjectileMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "projectile", "projectile-meta").ProjectileMeta
local getProjectileSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "projectile", "projectile-skin-meta").getProjectileSkinMeta
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local t1 = {}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 32
        return "ProjectileEffectController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 38
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 42
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "ProjectileEffectController"
end

function self.KnitStart(p2) -- line: 46
    -- upvalues: RuntimeLib (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), KnitClient2 (copy), Maid (copy), Players (copy), ProjectileImpactZap (copy), ProjectileLaunchZap (copy), ProjectileUtil (copy), PlayerEntity (copy), EntityUtil (copy), getItemSkinMeta (copy), getItemMeta (copy), ProjectileMeta (copy), getProjectileSkinMeta (copy), GameSound (copy), ClientSyncEvents (copy), self (copy)
    ClientSyncEvents.StartLaunchProjectile:connect(function(p3) -- line: 47
        -- upvalues: KnitClient2 (copy), Players (copy)
        if p3:isCancelled() then
            return nil
        end

        if p3.projectileSource.launchScreenShake then
            local config = p3.projectileSource.launchScreenShake.config
            local Character = Players.LocalPlayer.Character

            if Character ~= nil then
                Character = Character:GetPrimaryPartCFrame()
            end

            if Character then
                KnitClient2.Controllers.ScreenShakeController:shake(Character.Position, Character * Vector3.new(-0.25, 0, -1) - Character.Position, config)
            end
        end
    end)
    ProjectileImpactZap.On(function(p4, p5, p6, p7, p8, p9, p10, p11) -- line: 142
        -- upvalues: p2 (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), Players (copy), ProjectileUtil (copy), getItemSkinMeta (copy), ProjectileMeta (copy), getProjectileSkinMeta (copy), GameSound (copy), self (copy)
        local Name = p6.Name
        local v3 = if p9 == nil then p9 else p9.Character
        local v4

        if v3 then
            local v5 = p2:getProjectileSkin(Name)

            if v5 then
                v4 = getProjectileSkinMeta(v5)
            end
        end

        local t5 = {}

        for v6, v7 in ProjectileMeta[Name] do
            t5[v6] = v7
        end

        if v4 ~= nil then
            v4 = v4.projectileMetaOverrides
        end

        if type(v4) == "table" then
            for v8, v9 in v4 do
                t5[v8] = v9
            end
        end

        if t5.impactSound then
            AudioManager:playAudio(RandomUtil.fromList(unpack(t5.impactSound)), {
                looped = false,
                position = p4,
                category = AudioCategory.GAMEPLAY
            })
        end

        if p9 == Players.LocalPlayer then
            if p11 then
                AudioManager:playAudio(GameSound.HEADSHOT)
            end

            if (if p10 == nil then p10 else p10:GetAttribute("HostingMinigame")) == true then
                AudioManager:playAudio(GameSound.HALLOWEEN_BOSS_HIT)
            elseif p5 ~= 0 and p5 == p5 and p5 then
                local hitSounds = t5.hitSounds
                local v10 = p7 or p8
                local v11 = hitSounds

                if v10 then
                    local v12 = ProjectileUtil.getProjectileSource(Name, v10)

                    if v12 then
                        local ItemSkin = v10:GetAttribute("ItemSkin")
                        local v13 = v12

                        if ItemSkin then
                            local v14 = getItemSkinMeta(ItemSkin)

                            if v14 then
                                v13 = {}

                                for v15, v16 in v12 do
                                    v13[v15] = v16
                                end

                                local projectileSourceOverrides = v14.projectileSourceOverrides

                                if type(projectileSourceOverrides) == "table" then
                                    for v17, v18 in projectileSourceOverrides do
                                        v13[v17] = v18
                                    end
                                end
                            end
                        end

                        v11 = {}

                        if type(hitSounds) == "table" then
                            for v19, v20 in hitSounds do
                                v11[v19] = v20
                            end
                        end

                        if v13 ~= nil then
                            v13 = v13.hitSounds
                        end

                        if type(v13) == "table" then
                            for v21, v22 in v13 do
                                v11[v21] = v22
                            end
                        end
                    end
                end

                if v11 then
                    local v23 = v11[p5]

                    if v23 then
                        AudioManager:playAudio(RandomUtil.fromList(unpack(v23)), {
                            category = AudioCategory.GAMEPLAY
                        })
                    end
                end

                if (not (if v11 == nil then v11 else v11[1]) or #v11[1] == 0) and p5 == 1 then
                    AudioManager:playAudio(GameSound.ARROW_HIT)
                end
            end
        end

        self:destroyProjectile(p6)
    end)
    ProjectileLaunchZap.On(function(p12, p13, p14, p15, p16, p17, p18, p19, p20, p21, p22) -- line: 261
        -- upvalues: RuntimeLib (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), Maid (copy), Players (copy), ProjectileUtil (copy), PlayerEntity (copy), EntityUtil (copy), getItemSkinMeta (copy), getItemMeta (copy), ProjectileMeta (copy), self (copy)
        local v24 = ProjectileMeta[p14.Name]
        local v25 = if p18 then EntityUtil:getEntity(p18) else nil

        if not RuntimeLib.instanceof(v25, PlayerEntity) then
            v25 = nil
        end

        local v26 = (if v25 == nil then v25 else v25:getPlayer().UserId) == Players.LocalPlayer.UserId

        v26 = v26 and not (if v24 == nil then v24 else v24.useServerModel)

        if not v26 then
            local v27 = if v24 == nil then v24 else v24.firedFromServer

            v27 = v27 and not (if v24 == nil then v24 else v24.useServerModel)
            v26 = v27 or p21
        end

        if v26 then
            p14:Destroy()

            return nil
        end

        local v28 = if p16 == nil then p16 else p16.Name

        if v28 == nil then
            v28 = if p17 ~= nil then p17.Name else p17
        end

        local v29 = getItemMeta(v28)

        if (if v29 == nil then v29 else v29.projectileSource) ~= nil then
            if v29 ~= nil then
                v29 = v29.projectileSource
            end
        elseif v29 ~= nil then
            v29 = v29.block

            if v29 ~= nil then
                v29 = v29.projectileSource
            end
        end

        local v30

        if v29 then
            local v31 = p16 or p17

            if v31 ~= nil then
                v31 = v31:GetAttribute("ItemSkin")
            end

            local v32 = v29

            if v31 then
                local v33 = getItemSkinMeta(v31)

                if v33 then
                    v32 = {}

                    for v34, v35 in v29 do
                        v32[v34] = v35
                    end

                    local projectileSourceOverrides = v33.projectileSourceOverrides

                    if type(projectileSourceOverrides) == "table" then
                        for v36, v37 in projectileSourceOverrides do
                            v32[v36] = v37
                        end
                    end
                end
            end

            v30 = v32

            if (if v25 == nil then v25 else v25:getPlayer()) ~= Players.LocalPlayer then
                if if v32 == nil then v32 else v32.launchSound then
                    local launchSoundConfig = v32.launchSoundConfig
                    local v38 = if launchSoundConfig == nil then launchSoundConfig else launchSoundConfig.pitch
                    local v39 = if v32 == nil then v32 else v32.launchSound
                    local v40 = RandomUtil.fromList(unpack(v39))
                    local t6 = {
                        position = p13,
                        playbackSpeedMultiplier = if v38 then math.random() * (v38.Max - v38.Min) + v38.Min else nil
                    }

                    if launchSoundConfig ~= nil then
                        launchSoundConfig = launchSoundConfig.volumeMultiplier
                    end

                    t6.volumeMultiplier = if launchSoundConfig == nil then 1 else launchSoundConfig
                    t6.category = AudioCategory.GAMEPLAY
                    AudioManager:playAudio(v40, t6)
                end

                local launchOverlaySound = v32.launchOverlaySound

                if launchOverlaySound ~= "" then
                    local launchSoundConfig

                    if launchOverlaySound then
                        launchSoundConfig = v32.launchSoundConfig

                        if launchSoundConfig ~= nil then
                            launchSoundConfig = launchSoundConfig.launchOverlayPitch
                        end

                        AudioManager:playAudio(v32.launchOverlaySound, {
                            position = p13,
                            playbackSpeedMultiplier = if launchSoundConfig then math.random() * (launchSoundConfig.Max - launchSoundConfig.Min) + launchSoundConfig.Min else nil,
                            category = AudioCategory.GAMEPLAY
                        })
                    end
                end
            end
        else
            v30 = v29
        end

        if not p14.PrimaryPart then
            p14:GetPropertyChangedSignal("PrimaryPart"):Wait()

            if not p14.PrimaryPart then
                return nil
            end
        end

        local v41 = if v24 == nil then v24 else v24.useServerModel
        local v42

        if v41 then
            v42 = p14
        else
            v42 = p14:Clone()
            v42.Parent = p14.Parent
            p14:Destroy()
        end

        local v43 = not (if v24 == nil then v24 else v24.useServerModel)

        if not v43 then
            v43 = (if v25 == nil then v25 else v25:getPlayer().UserId) == Players.LocalPlayer.UserId
        end

        if v43 then
            local PrimaryPart = v42.PrimaryPart

            if PrimaryPart ~= nil then
                local BodyForce = PrimaryPart:FindFirstChildWhichIsA("BodyForce")

                if BodyForce ~= nil then
                    BodyForce:Destroy()
                end
            end

            local v44 = if p18 then EntityUtil:getEntity(p18) else nil
            local v45 = if v24 == nil then v24 else v24.gravitationalAcceleration

            if v45 == nil then
                v45 = 196.2
            end

            local function v46(_, _) -- line: 466
                -- upvalues: p14 (copy)
                p14:Destroy()
            end

            if v30 ~= nil then
                v30 = v30.relativeOverride
            end

            local t8 = {
                relative = v30,
                detectHitTerrain = if p22 == nil then p22 else p22.detectHitTerrain
            }
            local v47

            if p20 then
                v47 = p20
            else
                local v48 = (if v24 == nil then v24 else v24.useServerModel) == true

                v47 = v48 and (if v25 == nil then v25 else v25:getPlayer().UserId) == Players.LocalPlayer.UserId
            end

            ProjectileUtil.fireProjectile(v44, v42, p15, p13, p12, v45, v46, nil, p19, t8, v47)
        end

        self:createProjectile(p14, v42, p12, p13, p18, p19)

        local v49 = Maid.new()

        v49:GiveTask(function() -- line: 503
            -- upvalues: p14 (copy), self (copy)
            self:destroyProjectile(p14)
        end)

        if v42 then
            v49:GiveTask(v42.AncestryChanged:Once(function() -- line: 507
                -- upvalues: v49 (copy)
                v49:DoCleaning()
            end))
        end

        v49:GiveTask(ProjectileUtil.setupProjectileConstantOrientation(v42, if RuntimeLib.instanceof(p18, PlayerEntity) then p18:getPlayer() else nil))
    end)
end

function self.createProjectile(_, p26, p27, p28, p29, p30, p31) -- line: 617
    -- upvalues: ClientSyncEvents (copy), t1 (copy)
    local Name = p27.Name

    ClientSyncEvents.ProjectileLaunched:fire(Name, p27, p28, p29, p30 or nil, p31)
    t1[p26] = p27
end

function self.destroyProjectile(_, p33) -- line: 624
    -- upvalues: ClientSyncEvents (copy), t1 (copy)
    local v51 = t1[p33]

    if not v51 then
        return nil
    end

    local Name = v51.Name

    if not ClientSyncEvents.ProjectileDestroy:fire(Name, v51):isCancelled() then
        v51:Destroy()
    end

    t1[p33] = nil
end

function self.getClientProjectile(_, p35) -- line: 638
    -- upvalues: t1 (copy)
    return t1[p35]
end

function self.getProjectileSkin(_, p37) -- line: 642
    -- upvalues: KnitClient (copy), Players (copy), BedwarsKitSkinMeta (copy), getProjectileSkinMeta (copy)
    local Character = Players.LocalPlayer.Character

    if not Character then
        return nil
    end

    local projectileSkins = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(Character)].projectileSkins

    if projectileSkins ~= nil then
        local v53

        for v54, v55 in projectileSkins do
            local _ = v54 - 1

            if getProjectileSkinMeta(v55).projectileType == p37 == true then
                v53 = v55
                break
            end

            v53 = nil
        end

        projectileSkins = v53
    end

    return projectileSkins
end

return {
    ClientProjectileMap = t1,
    ProjectileEffectController = KnitClient.CreateController(self.new())
}
