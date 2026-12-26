-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioManager, WatchCharacter, WatchCollectionTag = out.AudioManager, out.WatchCharacter, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, Workspace = services.Players, services.ReplicatedStorage, services.RunService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local VignetteType = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "global", "effect", "vignette", "vignette-meta").VignetteType
local TeamController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "global", "team", "team-controller").TeamController
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local StatusEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-util").StatusEffectUtil
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 27
        return "SacrophagusController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 33
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 37
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "SacrophagusController"
    p1.modelMap = {}
    p1.armorMap = {}
    p1.effectMap = {}
end

function self.KnitStart(p2) -- line: 44
    -- upvalues: AudioManager (copy), WatchCharacter (copy), WatchCollectionTag (copy), KnitClient (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), ClientSyncEvents (copy), VignetteType (copy), TeamController (copy), KnitController (copy), default (copy), GameSound (copy), StatusEffectType (copy), StatusEffectUtil (copy)
    KnitController.KnitStart(p2)
    WatchCollectionTag("sacrophagus", function(p3) -- line: 46
        -- upvalues: p2 (copy), Maid (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy)
        local clone = ReplicatedStorage.Assets.Effects.sacrophagus:Clone()

        clone.Parent = p3

        local OwnerTeamID = p3:GetAttribute("OwnerTeamID")

        if OwnerTeamID ~= nil then
            p2.modelMap[OwnerTeamID] = clone
        else
            p3:GetAttributeChangedSignal("OwnerTeamID"):Once(function() -- line: 53
                -- upvalues: p3 (copy), clone (copy), p2 (copy)
                p2.modelMap[p3:GetAttribute("OwnerTeamID")] = clone
            end)
        end

        local v3 = Maid.new()
        local v4 = p3.Position + Vector3.new(0, 1, 0)
        local v5 = Workspace:GetServerTimeNow()

        v3:GiveTask(RunService.Heartbeat:Connect(function(p4) -- line: 64
            -- upvalues: clone (copy), v4 (copy), v5 (ref)
            v5 += p4

            local v8 = Vector3.new(0, math.sin(v5 / 2) * 1 + 0.3, 0)

            clone:PivotTo((CFrame.new(v4 + v8)))
        end))
        p3.AncestryChanged:Connect(function(_, p6) -- line: 79
            -- upvalues: v3 (copy)
            if p6 == nil then
                v3:DoCleaning()
            end
        end)
    end)
    WatchCharacter(function(p7, p8) -- line: 85
        -- upvalues: p2 (copy), StatusEffectType (copy), StatusEffectUtil (copy)
        if StatusEffectUtil:isActive(p8, StatusEffectType.BHAA_BUFF) then
            p2:equipEgyptionArmor(p7, p8)
        end

        local v10 = p2.effectMap[p7]

        if v10 ~= nil then
            v10:DoCleaning()
        end
    end)
    ClientSyncEvents.StatusEffectAdded:connect(function(p9) -- line: 96
        -- upvalues: p2 (copy), Players (copy), StatusEffectType (copy)
        if p9.statusEffect == StatusEffectType.BHAA_BUFF then
            local PlayerFromCharacter = Players:GetPlayerFromCharacter(p9.entityInstance)

            if PlayerFromCharacter then
                p2:equipEgyptionArmor(PlayerFromCharacter, p9.entityInstance)
            end
        end
    end)
    ClientSyncEvents.StatusEffectRemoved:connect(function(p10) -- line: 104
        -- upvalues: p2 (copy), Players (copy), StatusEffectType (copy)
        if p10.statusEffect == StatusEffectType.BHAA_BUFF then
            local PlayerFromCharacter = Players:GetPlayerFromCharacter(p10.entityInstance)

            if PlayerFromCharacter then
                p2:removeEgyptionArmor(PlayerFromCharacter, p10.entityInstance)
            end
        end
    end)
    default.Client:Get("SacrophagusRevive"):Connect(function(p11) -- line: 112
        -- upvalues: p2 (copy), AudioManager (copy), KnitClient (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), VignetteType (copy), TeamController (copy), GameSound (copy)
        local v11 = TeamController:getPlayerTeam(p11.player)

        if v11 ~= nil then
            v11 = v11.id
        end

        if v11 == "" or not v11 then
            return nil
        end

        local v12 = p2.modelMap[v11]

        if not v12 then
            return nil
        end

        local PrimaryPart = v12.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.Position
        end

        if not PrimaryPart then
            return nil
        end

        local clone = ReplicatedStorage.Assets.Misc.ReviveDummy:Clone()
        local t4 = {}

        for v13, descendant in (clone:GetDescendants()) do
            local _ = v13 - 1

            if descendant:IsA("MeshPart") then
                table.insert(t4, descendant)
            end
        end

        clone:PivotTo(p11.spawnPosition - Vector3.new(0, 3, 0))

        local clone2 = ReplicatedStorage.Assets.Effects.ReviveString:Clone()
        local v14 = clone2:WaitForChild("Part1", 1)
        local v15 = clone2:WaitForChild("Part2", 1)

        clone2.Parent = Workspace

        local v16 = p2.effectMap[p11.player]

        if v16 == nil then
            v16 = Maid.new()
        end

        v16:DoCleaning()
        v16:GiveTask(clone2)
        v16:GiveTask(clone)
        p2.effectMap[p11.player] = v16

        local v17 = p11.respawnTime
        local connection

        connection = RunService.Heartbeat:Connect(function(p12) -- line: 168
            -- upvalues: p11 (copy), clone (copy), t4 (copy), v17 (ref), connection (ref), Workspace (copy)
            v17 -= p12 / 2

            if v17 < 0 or clone.Parent ~= Workspace then
                connection:Disconnect()

                return nil
            end

            for v19, v20 in t4 do
                local _ = v19 - 1

                v20.Transparency = v17 / p11.respawnTime
            end
        end)
        clone.Parent = Workspace

        if v14 ~= nil then
            v14:PivotTo(v12.PrimaryPart.CFrame)
        end

        if v15 ~= nil then
            v15:PivotTo(p11.spawnPosition)
        end

        if p11.player == Players.LocalPlayer then
            v16:GiveTask(AudioManager:playAudio(GameSound.WARLOCK_ALTAR_LOOP))
            v16:GiveTask(function() -- line: 192
                -- upvalues: AudioManager (copy), GameSound (copy)
                AudioManager:playAudio(GameSound.SACROPHAGUS_REVIVE)
            end)
            KnitClient.Controllers.VignetteController:createVignette(VignetteType.REVIVE)
            v16:GiveTask(function() -- line: 196
                -- upvalues: KnitClient (copy), VignetteType (copy)
                KnitClient.Controllers.VignetteController:destroyVignette(VignetteType.REVIVE)
            end)
            task.delay(0.2, function() -- line: 199
                -- upvalues: v12 (copy), clone (copy), Workspace (copy)
                if not v12 then
                    return
                end

                local CurrentCamera = Workspace.CurrentCamera

                if not CurrentCamera then
                    return nil
                end

                CurrentCamera.CameraSubject = clone.PrimaryPart
            end)
        end

        local PrimaryPart2 = v12.PrimaryPart

        if PrimaryPart2 ~= nil then
            PrimaryPart2:WaitForChild("holy", 1)
        end

        local PrimaryPart3 = v12.PrimaryPart

        if PrimaryPart3 ~= nil then
            local Children = PrimaryPart3:GetChildren()

            local function v22(p13) -- line: 216
                if p13:IsA("ParticleEmitter") then
                    p13.Enabled = true
                end
            end

            for v23, v24 in Children do
                local _ = v23 - 1

                if v24:IsA("ParticleEmitter") then
                    v24.Enabled = true
                end
            end
        end

        local trackAudioPlayback = p2.trackAudioPlayback

        if trackAudioPlayback ~= nil then
            trackAudioPlayback:Stop()
        end

        local trackAudioPlayback2 = p2.trackAudioPlayback

        if trackAudioPlayback2 ~= nil then
            trackAudioPlayback2:Destroy()
        end

        p2.trackAudioPlayback = AudioManager:playAudio(GameSound.WARLOCK_ALTAR_LOOP, {
            position = PrimaryPart
        })
        task.delay(5, function() -- line: 236
            -- upvalues: v12 (copy), p2 (copy)
            local trackAudioPlayback = p2.trackAudioPlayback

            if trackAudioPlayback ~= nil then
                trackAudioPlayback:Stop()
            end

            local trackAudioPlayback2 = p2.trackAudioPlayback

            if trackAudioPlayback2 ~= nil then
                trackAudioPlayback2:Destroy()
            end

            local PrimaryPart = v12.PrimaryPart

            if PrimaryPart == nil then
                return
            end

            local Children = PrimaryPart:GetChildren()

            local function v25(p14) -- line: 248
                if p14:IsA("ParticleEmitter") then
                    p14.Enabled = false
                end
            end

            for v26, v27 in Children do
                local _ = v26 - 1

                if v27:IsA("ParticleEmitter") then
                    v27.Enabled = false
                end
            end
        end)
    end)
end

function self.equipEgyptionArmor(p15, p16, p17) -- line: 266
    -- upvalues: Maid (copy), ReplicatedStorage (copy), WeldUtil (copy)
    local v28 = p15.armorMap[p16]

    if v28 == nil then
        v28 = Maid.new()
    end

    v28:DoCleaning()

    for v29, child in (ReplicatedStorage.Assets.Effects.EgyptionArmorEffect:Clone():GetChildren()) do
        local _ = v29 - 1

        v28:GiveTask(child)
        child.Parent = p17
    end

    p15.armorMap[p16] = v28
    WeldUtil:weldCharacterAccessories(p17)
end

function self.removeEgyptionArmor(p18, p19, _) -- line: 289
    local v30 = p18.armorMap[p19]

    if v30 then
        v30:DoCleaning()
    end
end

KnitClient.CreateController(self.new())

return nil
