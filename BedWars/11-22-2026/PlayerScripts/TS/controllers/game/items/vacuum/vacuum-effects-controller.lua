-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimatorAdded, AudioManager, WatchCharacter = out.AnimatorAdded, out.AudioManager, out.WatchCharacter
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService, TweenService = services.Players, services.RunService, services.TweenService
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local PlayerEntity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entities", "player-entity").PlayerEntity
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local SharedSyncEvents = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-sync-events").SharedSyncEvents
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 29
        return "VacuumEffectsController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 35
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 39
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "VacuumEffectsController"
    p1.fullBagPlayers = {}
    p1.lastCatchSoundTimes = {}
    p1.suctionEffects = {}
end

function self.KnitStart(p2) -- line: 46
    -- upvalues: AnimatorAdded (copy), WatchCharacter (copy), KnitClient (copy), Maid (copy), Players (copy), ClientSyncEvents (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy), ItemType (copy), SharedSyncEvents (copy)
    KnitController.KnitStart(p2)
    SharedSyncEvents.HandItemRendered:connect(function(p3) -- line: 48
        -- upvalues: p2 (copy), ItemType (copy)
        if p3.itemType == ItemType.VACUUM then
            p2:prepareParticles(p3.tool)
        end
    end)
    ClientSyncEvents.ViewModelItemAdded:connect(function(p4) -- line: 53
        -- upvalues: p2 (copy), Players (copy), ItemType (copy)
        if p4.item.Name ~= ItemType.VACUUM then
            return nil
        end

        p2:prepareParticles(p4.item)

        local v3 = p2.suctionEffects[Players.LocalPlayer]

        if v3 then
            p4.heldItemMaid:GiveTask(p2:playSuctionParticles(Players.LocalPlayer, p4.item, true, v3))
        end
    end)

    local v4 = KnitClient.Controllers.ViewmodelController:getFirstPersonHandItem()

    if (if v4 == nil then v4 else v4.Name) == ItemType.VACUUM then
        p2:prepareParticles(v4)
    end

    local t4 = {
        GameAnimationUtil:getAssetId(AnimationType.VACUUM_SUCK),
        GameAnimationUtil:getAssetId(AnimationType.VACUUM_GHOST_CAPTURED),
        GameAnimationUtil:getAssetId(AnimationType.VACUUM_LAUNCH)
    }

    WatchCharacter(function(p5, p6, p7) -- line: 74
        -- upvalues: p2 (copy), t4 (copy), AnimatorAdded (copy), Maid (copy), ItemType (copy)
        local v5 = p6:FindFirstChild(ItemType.VACUUM)

        if if v5 == nil then v5 else v5:IsA("Accessory") then
            p2:prepareParticles(v5)
        end

        local v6 = true

        p7:GiveTask(function() -- line: 84
            -- upvalues: v6 (ref)
            v6 = false
        end)

        local v7 = p6:WaitForChild("Humanoid", 10)
        local v8 = not v6

        if not v8 then
            v8 = not (if v7 == nil then v7 else v7:IsA("Humanoid"))
        end

        if v8 then
            return nil
        end

        p7:GiveTask(AnimatorAdded(v7, function(p8) -- line: 99
            -- upvalues: p5 (copy), p6 (copy), p7 (copy), v6 (ref), v7 (copy), p2 (copy), t4 (copy), Maid (copy)
            if not v6 or p5.Character ~= p6 or p8.Parent ~= v7 then
                return nil
            end

            local v9 = Maid.new()

            p7:GiveTask(v9)

            local t5 = {}

            local function v10(p9) -- line: 106
                -- upvalues: p8 (copy), p5 (copy), p6 (copy), v6 (ref), v7 (copy), p2 (copy), t4 (copy)
                if not v6 or p5.Character ~= p6 or p8.Parent ~= v7 or not p8:IsDescendantOf(p6) then
                    return nil
                end

                local v11 = not p9.IsPlaying

                if not v11 then
                    local Animation = p9.Animation

                    if Animation ~= nil then
                        Animation = Animation.AnimationId
                    end

                    if Animation == nil then
                        Animation = ""
                    end

                    v11 = table.find(t4, Animation) == nil
                end

                if v11 then
                    return nil
                end

                p2:onAnimationPlayed(p5, p9)
            end

            v9:GiveTask(p8.AnimationPlayed:Connect(function(p10) -- line: 127
                -- upvalues: t5 (copy), v10 (copy)
                if t5[p10] == nil then
                    v10(p10)
                end
            end))
            v9:GiveTask(p8.AncestryChanged:Connect(function() -- line: 133
                -- upvalues: p8 (copy), v9 (copy), p6 (copy), v7 (copy)
                if p8.Parent == v7 and p8:IsDescendantOf(p6) then
                    return nil
                end

                v9:DoCleaning()
            end))

            for _, v12 in p8:GetPlayingAnimationTracks() do
                t5[v12] = true
                v10(v12)
            end
        end))
    end)
end

function self.onAnimationPlayed(p11, p12, p13) -- line: 146
    -- upvalues: RuntimeLib (copy), AudioManager (copy), KnitClient (copy), Maid (copy), Players (copy), RunService (copy), AnimationType (copy), GameAnimationUtil (copy), PlayerEntity (copy), EntityUtil (copy), ItemType (copy), GameSound (copy)
    local Character = p12.Character

    if not Character then
        return nil
    end

    local v13 = EntityUtil:getEntity(p12)

    if not (v13 and RuntimeLib.instanceof(v13, PlayerEntity)) then
        return nil
    end

    local Animation = p13.Animation

    if Animation ~= nil then
        Animation = Animation.AnimationId
    end

    if Animation == GameAnimationUtil:getAssetId(AnimationType.VACUUM_SUCK) then
        local v14 = v13:getHandItemInstanceFromCharacter()

        if (if v14 == nil then v14 else v14.Name) == ItemType.VACUUM and p13.IsPlaying then
            local v15 = p11.suctionEffects[p12]

            if v15 ~= nil then
                v15:DoCleaning()
            end

            local v16 = Maid.new()

            p11.suctionEffects[p12] = v16

            local function v17() -- line: 182
                -- upvalues: p11 (copy), p12 (copy), v16 (copy)
                if p11.suctionEffects[p12] ~= v16 then
                    return nil
                end

                p11.suctionEffects[p12] = nil
                v16:DoCleaning()
            end

            v16:GiveTask(p13.Stopped:Connect(v17))
            v16:GiveTask(p13.Destroying:Connect(v17))
            v16:GiveTask(v14.Destroying:Connect(v17))
            v16:GiveTask(p12.CharacterRemoving:Connect(v17))
            v16:GiveTask(RunService.Heartbeat:Connect(function() -- line: 197
                -- upvalues: p11 (copy), p12 (copy), p13 (copy), v16 (copy)
                if p13.IsPlaying or p11.suctionEffects[p12] ~= v16 then
                    return
                end

                p11.suctionEffects[p12] = nil
                v16:DoCleaning()
            end))
            v16:GiveTask(v14.AncestryChanged:Connect(function() -- line: 202
                -- upvalues: p11 (copy), p12 (copy), Character (copy), v14 (copy), v16 (copy)
                if v14:IsDescendantOf(Character) or p11.suctionEffects[p12] ~= v16 then
                    return
                end

                p11.suctionEffects[p12] = nil
                v16:DoCleaning()
            end))
            v16:GiveTask((AudioManager:playAudio(GameSound.GHOST_VACUUM_SUCKING_LOOP, {
                looped = true,
                position = if p12 == Players.LocalPlayer then nil else Character:GetPivot().Position
            })))
            p11:playSuctionParticles(p12, v14, false, v16)

            if p12 == Players.LocalPlayer then
                local v18 = KnitClient.Controllers.ViewmodelController:getFirstPersonHandItem()

                if (if v18 == nil then v18 else v18.Name) == ItemType.VACUUM then
                    p11:playSuctionParticles(p12, v18, true, v16)
                end
            end
        end
    end

    if Animation == GameAnimationUtil:getAssetId(AnimationType.VACUUM_GHOST_CAPTURED) then
        local v19 = EntityUtil:getEntity(p12)

        if v19 ~= nil then
            v19 = v19:getHandItemInstanceFromCharacter()
        end

        if (if v19 == nil then v19 else v19.Name) == ItemType.VACUUM then
            p11:playCatchSound(p12, Character)
            v19.Handle.Empty.Transparency = 1
            v19.Handle.Full.Transparency = 0
            p11.fullBagPlayers[p12.UserId] = true
        end
    end

    if Animation ~= GameAnimationUtil:getAssetId(AnimationType.VACUUM_LAUNCH) then
        return
    end

    local v20 = EntityUtil:getEntity(p12)

    if v20 ~= nil then
        v20 = v20:getHandItemInstanceFromCharacter()
    end

    if (if v20 == nil then v20 else v20.Name) ~= ItemType.VACUUM then
        return
    end

    v20.Handle.Empty.Transparency = 0
    v20.Handle.Full.Transparency = 1
    p11.fullBagPlayers[p12.UserId] = nil
end

function self.playCatchSound(p14, p15, p16) -- line: 267
    -- upvalues: AudioManager (copy), Players (copy), GameSound (copy)
    local v21 = p15 == Players.LocalPlayer

    if not v21 then
        local elapsed = os.clock()
        local v22 = p14.lastCatchSoundTimes[p15.UserId]

        if v22 ~= nil and elapsed - v22 < 1 then
            return nil
        end

        p14.lastCatchSoundTimes[p15.UserId] = elapsed
    end

    AudioManager:playAudio(GameSound.GHOST_VACUUM_CATCH, {
        position = if v21 then nil else p16:GetPrimaryPartCFrame().Position
    })
end

function self.getSuctionEmitters(_, p18) -- line: 285
    local Handle = p18:FindFirstChild("Handle")

    if Handle ~= nil then
        Handle = Handle:FindFirstChild("Particle")
    end

    if Handle ~= nil then
        Handle = Handle:GetChildren()
    end

    if Handle == nil then
        Handle = {}
    end

    local function v23(p19) -- line: 299
        return p19:IsA("ParticleEmitter")
    end

    local t8 = {}
    local n1 = 0

    for v24, v25 in Handle do
        local _ = v24 - 1

        if v25:IsA("ParticleEmitter") == true then
            n1 += 1
            t8[n1] = v25
        end
    end

    return t8
end

function self.prepareParticles(p20, p21) -- line: 314
    for _, v26 in p20:getSuctionEmitters(p21) do
        v26:SetAttribute("CustomizedVisualMode", true)
        v26.Enabled = false
        v26:Clear()
    end
end

function self.playSuctionParticles(p22, p23, p24, p25, p26) -- line: 321
    -- upvalues: KnitClient (copy), Maid (copy), Players (copy), TweenService (copy)
    local v27 = Maid.new()

    p26:GiveTask(v27)

    local v28 = true

    v27:GiveTask(function() -- line: 325
        -- upvalues: v28 (ref)
        v28 = false
    end)
    v27:GiveTask(p24.Destroying:Connect(function() -- line: 328
        -- upvalues: v27 (copy)
        return v27:DoCleaning()
    end))

    local v29 = p22:getSuctionEmitters(p24)

    for _, v30 in v29 do
        v30:SetAttribute("CustomizedVisualMode", true)
        v30.TimeScale = 0.35

        local v31 = TweenService:Create(v30, TweenInfo.new(1, Enum.EasingStyle.Linear), {
            TimeScale = 1
        })

        v31:Play()
        v27:GiveTask(function() -- line: 339
            -- upvalues: v30 (copy), v31 (copy)
            v31:Cancel()
            v31:Destroy()
            v30.Enabled = false
            v30:Clear()
            v30.TimeScale = 1
        end)
    end

    local function v32() -- line: 347
        -- upvalues: p23 (copy), p25 (copy), v28 (ref), v29 (copy), KnitClient (copy), Players (copy)
        if not v28 then
            return nil
        end

        local v33 = KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective() == 0
        local v34 = p23 ~= Players.LocalPlayer or p25 == v33

        for _, v35 in v29 do
            v35.Enabled = v34

            if not v34 then
                v35:Clear()
            end
        end
    end

    if p23 == Players.LocalPlayer then
        v27:GiveTask(KnitClient.Controllers.CameraPerspectiveController.PerspectiveChanged:Connect(v32))
    end

    v32()

    return v27
end

KnitClient.CreateController(self.new())

return nil
