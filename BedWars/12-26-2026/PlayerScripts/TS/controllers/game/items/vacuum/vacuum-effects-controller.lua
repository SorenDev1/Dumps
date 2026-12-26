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
    p1.lastCatchSoundTimes = {}
    p1.suctionEffects = {}
end

function self.KnitStart(p2) -- line: 45
    -- upvalues: AnimatorAdded (copy), WatchCharacter (copy), KnitClient (copy), Maid (copy), Players (copy), ClientSyncEvents (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy), ItemType (copy), SharedSyncEvents (copy)
    KnitController.KnitStart(p2)
    SharedSyncEvents.HandItemRendered:connect(function(p3) -- line: 47
        -- upvalues: p2 (copy), ItemType (copy)
        if p3.itemType == ItemType.VACUUM then
            p2:prepareParticles(p3.tool)
        end
    end)
    ClientSyncEvents.ViewModelItemAdded:connect(function(p4) -- line: 52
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

    WatchCharacter(function(p5, p6, p7) -- line: 73
        -- upvalues: p2 (copy), t4 (copy), AnimatorAdded (copy), Maid (copy), ItemType (copy)
        local v5 = p6:FindFirstChild(ItemType.VACUUM)

        if if v5 == nil then v5 else v5:IsA("Accessory") then
            p2:prepareParticles(v5)
        end

        local v6 = true

        p7:GiveTask(function() -- line: 83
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

        p7:GiveTask(AnimatorAdded(v7, function(p8) -- line: 98
            -- upvalues: p5 (copy), p6 (copy), p7 (copy), v6 (ref), v7 (copy), p2 (copy), t4 (copy), Maid (copy)
            if not v6 or p5.Character ~= p6 or p8.Parent ~= v7 then
                return nil
            end

            local v9 = Maid.new()

            p7:GiveTask(v9)

            local t5 = {}

            local function v10(p9) -- line: 105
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

            v9:GiveTask(p8.AnimationPlayed:Connect(function(p10) -- line: 126
                -- upvalues: t5 (copy), v10 (copy)
                if t5[p10] == nil then
                    v10(p10)
                end
            end))
            v9:GiveTask(p8.AncestryChanged:Connect(function() -- line: 132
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

function self.onAnimationPlayed(p11, p12, p13) -- line: 145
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

            local function v17() -- line: 181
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
            v16:GiveTask(RunService.Heartbeat:Connect(function() -- line: 196
                -- upvalues: p11 (copy), p12 (copy), p13 (copy), v16 (copy)
                if p13.IsPlaying or p11.suctionEffects[p12] ~= v16 then
                    return
                end

                p11.suctionEffects[p12] = nil
                v16:DoCleaning()
            end))
            v16:GiveTask(v14.AncestryChanged:Connect(function() -- line: 201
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
            p11:setBagFilled(v19, true)
        end
    end

    if Animation ~= GameAnimationUtil:getAssetId(AnimationType.VACUUM_LAUNCH) then
        return
    end

    local v20 = EntityUtil:getEntity(p12)

    if v20 ~= nil then
        v20 = v20:getHandItemInstanceFromCharacter()
    end

    if (if v20 == nil then v20 else v20.Name) == ItemType.VACUUM then
        p11:setBagFilled(v20, false)
    end
end

function self.setBagFilled(_, p15, p16) -- line: 256
    local Handle = p15:FindFirstChild("Handle")
    local v21 = if Handle == nil then Handle else Handle:FindFirstChild("Empty")

    if Handle ~= nil then
        Handle = Handle:FindFirstChild("Full")
    end

    local v22 = not (if v21 == nil then v21 else v21:IsA("BasePart"))

    if not v22 then
        v22 = not (if Handle == nil then Handle else Handle:IsA("BasePart"))
    end

    if v22 then
        return nil
    end

    v21.Transparency = p16 and 1 or 0
    Handle.Transparency = p16 and 0 or 1
end

function self.playCatchSound(p17, p18, p19) -- line: 286
    -- upvalues: AudioManager (copy), KnitClient (copy), Players (copy), GameSound (copy)
    local v23 = p18 == Players.LocalPlayer

    if not v23 then
        local elapsed = os.clock()
        local v24 = p17.lastCatchSoundTimes[p18.UserId]

        if v24 ~= nil and elapsed - v24 < 1 then
            return nil
        end

        p17.lastCatchSoundTimes[p18.UserId] = elapsed
    end

    local v25 = KnitClient.Controllers.KitSkinController:getPlayerKitSkinMeta(p18)

    if v25 ~= nil then
        v25 = v25.ghostCatcher

        if v25 ~= nil then
            v25 = v25.catchSound
        end
    end

    if v25 == nil then
        v25 = GameSound.GHOST_VACUUM_CATCH
    end

    AudioManager:playAudio(v25, {
        position = if v23 then nil else p19:GetPrimaryPartCFrame().Position
    })
end

function self.getSuctionEmitters(_, p21) -- line: 317
    local Handle = p21:FindFirstChild("Handle")

    if Handle ~= nil then
        Handle = Handle:FindFirstChild("Particle")
    end

    if Handle ~= nil then
        Handle = Handle:GetChildren()
    end

    if Handle == nil then
        Handle = {}
    end

    local function v26(p22) -- line: 331
        return p22:IsA("ParticleEmitter")
    end

    local t8 = {}
    local n1 = 0

    for v27, v28 in Handle do
        local _ = v27 - 1

        if v28:IsA("ParticleEmitter") == true then
            n1 += 1
            t8[n1] = v28
        end
    end

    return t8
end

function self.prepareParticles(p23, p24) -- line: 346
    for _, v29 in p23:getSuctionEmitters(p24) do
        v29:SetAttribute("CustomizedVisualMode", true)
        v29.Enabled = false
        v29:Clear()
    end
end

function self.playSuctionParticles(p25, p26, p27, p28, p29) -- line: 353
    -- upvalues: KnitClient (copy), Maid (copy), Players (copy), TweenService (copy)
    local v30 = Maid.new()

    p29:GiveTask(v30)

    local v31 = true

    v30:GiveTask(function() -- line: 357
        -- upvalues: v31 (ref)
        v31 = false
    end)
    v30:GiveTask(p27.Destroying:Connect(function() -- line: 360
        -- upvalues: v30 (copy)
        return v30:DoCleaning()
    end))

    local v32 = p25:getSuctionEmitters(p27)

    for _, v33 in v32 do
        v33:SetAttribute("CustomizedVisualMode", true)
        v33.TimeScale = 0.35

        local v34 = TweenService:Create(v33, TweenInfo.new(1, Enum.EasingStyle.Linear), {
            TimeScale = 1
        })

        v34:Play()
        v30:GiveTask(function() -- line: 371
            -- upvalues: v33 (copy), v34 (copy)
            v34:Cancel()
            v34:Destroy()
            v33.Enabled = false
            v33:Clear()
            v33.TimeScale = 1
        end)
    end

    local function v35() -- line: 379
        -- upvalues: p26 (copy), p28 (copy), v31 (ref), v32 (copy), KnitClient (copy), Players (copy)
        if not v31 then
            return nil
        end

        local v36 = KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective() == 0
        local v37 = p26 ~= Players.LocalPlayer or p28 == v36

        for _, v38 in v32 do
            v38.Enabled = v37

            if not v37 then
                v38:Clear()
            end
        end
    end

    if p26 == Players.LocalPlayer then
        v30:GiveTask(KnitClient.Controllers.CameraPerspectiveController.PerspectiveChanged:Connect(v35))
    end

    v35()

    return v30
end

KnitClient.CreateController(self.new())

return nil
