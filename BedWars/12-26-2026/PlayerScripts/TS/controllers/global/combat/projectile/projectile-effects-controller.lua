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
            local v10 = RandomUtil.fromList(unpack(t5.impactSound))
            local t6 = {
                looped = false,
                position = p4,
                category = AudioCategory.GAMEPLAY
            }
            local ServerProjectile = p6:GetAttribute("ServerProjectile")

            t6.volumeMultiplier = if ServerProjectile == 0 then 1
                elseif ServerProjectile ~= ServerProjectile then 1
                elseif ServerProjectile == "" then 1
                elseif ServerProjectile then 3
                else 1
            AudioManager:playAudio(v10, t6)
        end

        if p9 == Players.LocalPlayer then
            if p11 then
                AudioManager:playAudio(GameSound.HEADSHOT)
            end

            if (if p10 == nil then p10 else p10:GetAttribute("HostingMinigame")) == true then
                AudioManager:playAudio(GameSound.HALLOWEEN_BOSS_HIT)
            elseif p5 ~= 0 and p5 == p5 and p5 then
                local hitSounds = t5.hitSounds
                local v11 = p7 or p8
                local v12 = hitSounds

                if v11 then
                    local v13 = ProjectileUtil.getProjectileSource(Name, v11)

                    if v13 then
                        local ItemSkin = v11:GetAttribute("ItemSkin")
                        local v14 = v13

                        if ItemSkin then
                            local v15 = getItemSkinMeta(ItemSkin)

                            if v15 then
                                v14 = {}

                                for v16, v17 in v13 do
                                    v14[v16] = v17
                                end

                                local projectileSourceOverrides = v15.projectileSourceOverrides

                                if type(projectileSourceOverrides) == "table" then
                                    for v18, v19 in projectileSourceOverrides do
                                        v14[v18] = v19
                                    end
                                end
                            end
                        end

                        v12 = {}

                        if type(hitSounds) == "table" then
                            for v20, v21 in hitSounds do
                                v12[v20] = v21
                            end
                        end

                        if v14 ~= nil then
                            v14 = v14.hitSounds
                        end

                        if type(v14) == "table" then
                            for v22, v23 in v14 do
                                v12[v22] = v23
                            end
                        end
                    end
                end

                if v12 then
                    local v24 = v12[p5]

                    if v24 then
                        AudioManager:playAudio(RandomUtil.fromList(unpack(v24)), {
                            category = AudioCategory.GAMEPLAY
                        })
                    end
                end

                if (not (if v12 == nil then v12 else v12[1]) or #v12[1] == 0) and p5 == 1 then
                    AudioManager:playAudio(GameSound.ARROW_HIT)
                end
            end
        end

        self:destroyProjectile(p6)
    end)
    ProjectileLaunchZap.On(function(p12, p13, p14, p15, p16, p17, p18, p19, p20, p21, p22) -- line: 267
        -- upvalues: RuntimeLib (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), Maid (copy), Players (copy), ProjectileUtil (copy), PlayerEntity (copy), EntityUtil (copy), getItemSkinMeta (copy), getItemMeta (copy), ProjectileMeta (copy), self (copy)
        local v25 = ProjectileMeta[p14.Name]
        local v26 = if p18 then EntityUtil:getEntity(p18) else nil

        if not RuntimeLib.instanceof(v26, PlayerEntity) then
            v26 = nil
        end

        local v27 = (if v26 == nil then v26 else v26:getPlayer().UserId) == Players.LocalPlayer.UserId

        v27 = v27 and not (if v25 == nil then v25 else v25.useServerModel)

        if not v27 then
            local v28 = if v25 == nil then v25 else v25.firedFromServer

            v28 = v28 and not (if v25 == nil then v25 else v25.useServerModel)
            v27 = v28 or p21
        end

        if v27 then
            p14:Destroy()

            return nil
        end

        local v29 = if p16 == nil then p16 else p16.Name

        if v29 == nil then
            v29 = if p17 ~= nil then p17.Name else p17
        end

        local v30 = getItemMeta(v29)

        if (if v30 == nil then v30 else v30.projectileSource) ~= nil then
            if v30 ~= nil then
                v30 = v30.projectileSource
            end
        elseif v30 ~= nil then
            v30 = v30.block

            if v30 ~= nil then
                v30 = v30.projectileSource
            end
        end

        local v31

        if v30 then
            local v32 = p16 or p17

            if v32 ~= nil then
                v32 = v32:GetAttribute("ItemSkin")
            end

            local v33 = v30

            if v32 then
                local v34 = getItemSkinMeta(v32)

                if v34 then
                    v33 = {}

                    for v35, v36 in v30 do
                        v33[v35] = v36
                    end

                    local projectileSourceOverrides = v34.projectileSourceOverrides

                    if type(projectileSourceOverrides) == "table" then
                        for v37, v38 in projectileSourceOverrides do
                            v33[v37] = v38
                        end
                    end
                end
            end

            v31 = v33

            if (if v26 == nil then v26 else v26:getPlayer()) ~= Players.LocalPlayer then
                if if v33 == nil then v33 else v33.launchSound then
                    local launchSoundConfig = v33.launchSoundConfig
                    local v39 = if launchSoundConfig == nil then launchSoundConfig else launchSoundConfig.pitch
                    local v40 = if v33 == nil then v33 else v33.launchSound
                    local v41 = RandomUtil.fromList(unpack(v40))
                    local t7 = {
                        position = p13,
                        playbackSpeedMultiplier = if v39 then math.random() * (v39.Max - v39.Min) + v39.Min else nil
                    }

                    if launchSoundConfig ~= nil then
                        launchSoundConfig = launchSoundConfig.volumeMultiplier
                    end

                    t7.volumeMultiplier = if launchSoundConfig == nil then 1 else launchSoundConfig
                    t7.category = AudioCategory.GAMEPLAY
                    AudioManager:playAudio(v41, t7)
                end

                local launchOverlaySound = v33.launchOverlaySound

                if launchOverlaySound ~= "" then
                    local launchSoundConfig

                    if launchOverlaySound then
                        launchSoundConfig = v33.launchSoundConfig

                        if launchSoundConfig ~= nil then
                            launchSoundConfig = launchSoundConfig.launchOverlayPitch
                        end

                        AudioManager:playAudio(v33.launchOverlaySound, {
                            position = p13,
                            playbackSpeedMultiplier = if launchSoundConfig then math.random() * (launchSoundConfig.Max - launchSoundConfig.Min) + launchSoundConfig.Min else nil,
                            category = AudioCategory.GAMEPLAY
                        })
                    end
                end
            end
        else
            v31 = v30
        end

        if not p14.PrimaryPart then
            p14:GetPropertyChangedSignal("PrimaryPart"):Wait()

            if not p14.PrimaryPart then
                return nil
            end
        end

        local v42 = if v25 == nil then v25 else v25.useServerModel
        local v43

        if v42 then
            v43 = p14
        else
            v43 = p14:Clone()
            v43.Parent = p14.Parent
            p14:Destroy()
        end

        local v44 = not (if v25 == nil then v25 else v25.useServerModel)

        if not v44 then
            v44 = (if v26 == nil then v26 else v26:getPlayer().UserId) == Players.LocalPlayer.UserId
        end

        if v44 then
            local PrimaryPart = v43.PrimaryPart

            if PrimaryPart ~= nil then
                local BodyForce = PrimaryPart:FindFirstChildWhichIsA("BodyForce")

                if BodyForce ~= nil then
                    BodyForce:Destroy()
                end
            end

            local v45 = if p18 then EntityUtil:getEntity(p18) else nil
            local v46 = if v25 == nil then v25 else v25.gravitationalAcceleration

            if v46 == nil then
                v46 = 196.2
            end

            local function v47(_, _) -- line: 472
                -- upvalues: p14 (copy)
                p14:Destroy()
            end

            if v31 ~= nil then
                v31 = v31.relativeOverride
            end

            local t9 = {
                relative = v31,
                detectHitTerrain = if p22 == nil then p22 else p22.detectHitTerrain
            }
            local v48

            if p20 then
                v48 = p20
            else
                local v49 = (if v25 == nil then v25 else v25.useServerModel) == true

                v48 = v49 and (if v26 == nil then v26 else v26:getPlayer().UserId) == Players.LocalPlayer.UserId
            end

            ProjectileUtil.fireProjectile(v45, v43, p15, p13, p12, v46, v47, nil, p19, t9, v48)
        end

        self:createProjectile(p14, v43, p12, p13, p18, p19)

        local v50 = Maid.new()

        v50:GiveTask(function() -- line: 509
            -- upvalues: p14 (copy), self (copy)
            self:destroyProjectile(p14)
        end)

        if v43 then
            v50:GiveTask(v43.AncestryChanged:Once(function() -- line: 513
                -- upvalues: v50 (copy)
                v50:DoCleaning()
            end))
        end

        v50:GiveTask(ProjectileUtil.setupProjectileConstantOrientation(v43, if RuntimeLib.instanceof(p18, PlayerEntity) then p18:getPlayer() else nil))
    end)
end

function self.createProjectile(_, p26, p27, p28, p29, p30, p31) -- line: 623
    -- upvalues: ClientSyncEvents (copy), t1 (copy)
    local Name = p27.Name

    ClientSyncEvents.ProjectileLaunched:fire(Name, p27, p28, p29, p30 or nil, p31)
    t1[p26] = p27
end

function self.destroyProjectile(_, p33) -- line: 630
    -- upvalues: ClientSyncEvents (copy), t1 (copy)
    local v52 = t1[p33]

    if not v52 then
        return nil
    end

    local Name = v52.Name

    if not ClientSyncEvents.ProjectileDestroy:fire(Name, v52):isCancelled() then
        v52:Destroy()
    end

    t1[p33] = nil
end

function self.getClientProjectile(_, p35) -- line: 644
    -- upvalues: t1 (copy)
    return t1[p35]
end

function self.getProjectileSkin(_, p37) -- line: 648
    -- upvalues: KnitClient (copy), Players (copy), BedwarsKitSkinMeta (copy), getProjectileSkinMeta (copy)
    local Character = Players.LocalPlayer.Character

    if not Character then
        return nil
    end

    local projectileSkins = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(Character)].projectileSkins

    if projectileSkins ~= nil then
        local v54

        for v55, v56 in projectileSkins do
            local _ = v55 - 1

            if getProjectileSkinMeta(v56).projectileType == p37 == true then
                v54 = v56
                break
            end

            v54 = nil
        end

        projectileSkins = v54
    end

    return projectileSkins
end

return {
    ClientProjectileMap = t1,
    ProjectileEffectController = KnitClient.CreateController(self.new())
}
