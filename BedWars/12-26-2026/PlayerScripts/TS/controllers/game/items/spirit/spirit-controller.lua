-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager, WatchCollectionTag = out.AudioCategory, out.AudioManager, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, RunService = services.CollectionService, services.Players, services.ReplicatedStorage, services.RunService
local TweenService, Workspace = services.TweenService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "spirit-catcher", "spirit-catcher-balance")
local SpiritCatcherBalance, SPIRIT_CATCHER_WISP_TAG = v1.SpiritCatcherBalance, v1.SPIRIT_CATCHER_WISP_TAG
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "spirit-catcher", "spirit-catcher-util")
local getSpiritBaseScale, getSpiritBurstStats, getSpiritLifetimeTransparency = v2.getSpiritBaseScale, v2.getSpiritBurstStats, v2.getSpiritLifetimeTransparency
local getSpiritWispPosition = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "spirit-catcher", "spirit-catcher-wisp-motion").getSpiritWispPosition
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local SharedSyncEvents = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-sync-events").SharedSyncEvents
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 37
        return "SpiritController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 43
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 47
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "SpiritController"
    p1.spiritToMaid = {}
    p1.wispToMaid = {}
    p1.projectileToMaid = {}
    p1.possessionStrikeHandlers = {}
    p1.fallenAngelRigs = {}
end

function self.KnitStart(p2) -- line: 56
    -- upvalues: AudioCategory (copy), AudioManager (copy), WatchCollectionTag (copy), KnitClient (copy), CollectionService (copy), ClientSyncEvents (copy), KnitController (copy), BedwarsKitSkinMeta (copy), SPIRIT_CATCHER_WISP_TAG (copy), default (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.ProjectileLaunched:connect(function(p3) -- line: 58
        -- upvalues: p2 (copy), KnitClient (copy), BedwarsKitSkinMeta (copy)
        if p3.projectileType ~= "lantern_spirit" then
            return nil
        end

        local v5 = if typeof(p3.shooter) == "Instance" then KnitClient.Controllers.KitSkinController:getKitSkin(p3.shooter) else nil
        local v6

        if v5 then
            v6 = BedwarsKitSkinMeta[v5]

            if v6 ~= nil then
                v6 = v6.spiritCatcher

                if v6 ~= nil then
                    v6 = v6.spirit
                end
            end
        end

        local v7

        if v6 then
            local SpiritCatcherRig = v6:GetAttribute("SpiritCatcherRig")

            if SpiritCatcherRig == 0 then
                SpiritCatcherRig = false
            elseif SpiritCatcherRig ~= SpiritCatcherRig or SpiritCatcherRig == "" then
                SpiritCatcherRig = false
            end

            v7 = not SpiritCatcherRig
        else
            v7 = v6
        end

        if v7 then
            return nil
        end

        p2:watchSpiritProjectile(p3.projectile, p3.launchVelocity, v6)
    end)
    WatchCollectionTag("spirit", function(p4) -- line: 88
        -- upvalues: p2 (copy)
        return p2:watchSpirit(p4)
    end)
    CollectionService:GetInstanceRemovedSignal("spirit"):Connect(function(p5) -- line: 91
        -- upvalues: p2 (copy)
        local v8 = p2.spiritToMaid[p5]

        p2.spiritToMaid[p5] = nil

        if v8 ~= nil then
            v8:DoCleaning()
        end
    end)
    WatchCollectionTag(SPIRIT_CATCHER_WISP_TAG, function(p6) -- line: 103
        -- upvalues: p2 (copy)
        return p2:watchWisp(p6)
    end)
    CollectionService:GetInstanceRemovedSignal(SPIRIT_CATCHER_WISP_TAG):Connect(function(p7) -- line: 106
        -- upvalues: p2 (copy)
        local v9 = p2.wispToMaid[p7]

        p2.wispToMaid[p7] = nil

        if v9 ~= nil then
            v9:DoCleaning()
        end
    end)
    default.Client:OnEvent("SpiritExplosion", function(p8) -- line: 118
        -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), BedwarsKitSkinMeta (copy)
        AudioManager:playAudio(p8.explosionSound, {
            rollOffMaxDistance = 150,
            position = p8.position,
            category = AudioCategory.EFFECTS
        })

        local FancyExplosionController = KnitClient.Controllers.FancyExplosionController
        local t4 = {
            position = p8.position,
            radius = p8.radius
        }
        local v10

        if p8.kitSkin then
            v10 = BedwarsKitSkinMeta[p8.kitSkin]

            if v10 ~= nil then
                v10 = v10.spiritCatcher

                if v10 ~= nil then
                    v10 = v10.explosionModel
                end
            end
        end

        t4.model = v10

        local fusionCount = p8.fusionCount

        t4.randomSizeOffset = fusionCount ~= 0 and fusionCount == fusionCount and not not fusionCount and 2 or 10

        local fusionCount2 = p8.fusionCount

        t4.randomPositionOffset = fusionCount2 ~= 0 and fusionCount2 == fusionCount2 and not not fusionCount2 and 0.5 or 2
        t4.rotationSpeed = 15
        FancyExplosionController:createExplosion(t4)
    end)
    default.Client:OnEvent("SpiritPossessionStrike", function(p9) -- line: 153
        -- upvalues: p2 (copy)
        return p2:receivePossessionStrike(p9)
    end)
end

function self.watchSpiritProjectile(p10, p11, p12, p13) -- line: 157
    -- upvalues: Maid (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), getSpiritBaseScale (copy), SharedSyncEvents (copy)
    local v11 = if p13 == nil then ReplicatedStorage.Assets.Misc.SpiritCatcherGhost else p13

    if p10.projectileToMaid[p11] == nil and p11.Parent and p11.PrimaryPart then
        local clone = v11:Clone()

        if clone.PrimaryPart then
            local v12 = Maid.new()

            p10.projectileToMaid[p11] = v12
            v12:GiveTask(clone)

            local function v13() -- line: 180
                -- upvalues: p10 (copy), p11 (copy), v12 (copy)
                if p10.projectileToMaid[p11] ~= v12 then
                    return nil
                end

                p10.projectileToMaid[p11] = nil
                v12:DoCleaning()
            end

            v12:GiveTask(p11.Destroying:Connect(v13))
            v12:GiveTask(p11.AncestryChanged:Connect(function() -- line: 192
                -- upvalues: p10 (copy), p11 (copy), v12 (copy), Workspace (copy)
                if p11:IsDescendantOf(Workspace) or p10.projectileToMaid[p11] ~= v12 then
                    return
                end

                p10.projectileToMaid[p11] = nil
                v12:DoCleaning()
            end))
            v12:GiveTask(clone.Destroying:Connect(v13))

            for _, descendant in clone:GetDescendants() do
                if descendant:IsA("BasePart") then
                    descendant.CanCollide = false
                    descendant.CanQuery = false
                    descendant.CanTouch = false
                end
            end

            clone.PrimaryPart.Anchored = true

            local _, BoundingBox = clone:GetBoundingBox()

            clone:ScaleTo(getSpiritBaseScale(clone:GetScale(), BoundingBox.Y))

            local PrimaryPartPosition = p11.PrimaryPart.Position
            local v14 = if p12.Magnitude > 0.001 then p12.Unit else p11.PrimaryPart.CFrame.LookVector
            local PrimaryPartPosition2 = PrimaryPartPosition
            local v15 = PrimaryPartPosition2 - PrimaryPartPosition

            if v15.Magnitude > 0.001 then
                v14 = v15.Unit
            end

            PrimaryPartPosition = PrimaryPartPosition2

            local _CFrame = CFrame
            local v16 = v14

            clone:PivotTo(_CFrame.lookAt(PrimaryPartPosition2, PrimaryPartPosition2 + v16))
            clone.Parent = Workspace

            if p11.Parent then
                p10:hideOriginalVisual(p11, v12)
                p10:watchSpiritTeamMarker(clone, Players:GetPlayerByUserId(p11:GetAttribute("ProjectileShooter")), v12)
                v12:GiveTask(SharedSyncEvents.ProjectileRender:connect(function(p14) -- line: 234
                    -- upvalues: p11 (copy), clone (copy), PrimaryPartPosition (ref), v14 (ref)
                    if p14.projectile ~= p11 then
                        return
                    end

                    local cframePosition = p14.cframe.Position
                    local v17 = cframePosition - PrimaryPartPosition

                    if v17.Magnitude > 0.001 then
                        v14 = v17.Unit
                    end

                    PrimaryPartPosition = cframePosition

                    local _CFrame = CFrame
                    local v18 = v14

                    clone:PivotTo(_CFrame.lookAt(cframePosition, cframePosition + v18))
                end))
                p10:startSpiritAnimations(clone, v12, function(p15) -- line: 239
                    -- upvalues: p10 (copy), v12 (copy)
                    return p10:playSpiritAttackAnimation(p15, v12)
                end, true)

                return
            end

            if p10.projectileToMaid[p11] == v12 then
                p10.projectileToMaid[p11] = nil
                v12:DoCleaning()
            end
        else
            clone:Destroy()
        end
    end

    return nil
end

function self.hideOriginalVisual(_, p17, p18) -- line: 243
    local t5 = {}
    local t6 = {}

    local function v19(p19) -- line: 246
        -- upvalues: t5 (copy), t6 (copy)
        if p19:IsA("BasePart") then
            if t5[p19] == nil then
                t5[p19] = p19.LocalTransparencyModifier
            end

            p19.LocalTransparencyModifier = 1
        elseif p19:IsA("ParticleEmitter") or p19:IsA("Trail") or p19:IsA("Beam") then
            if t6[p19] == nil then
                t6[p19] = p19.Enabled
            end

            p19.Enabled = false
        end
    end

    local Descendants = p17:GetDescendants()

    for v20, v21 in Descendants do
        v19(v21, v20 - 1, Descendants)
    end

    p18:GiveTask(p17.DescendantAdded:Connect(v19))
    p18:GiveTask(function() -- line: 270
        -- upvalues: t5 (copy), t6 (copy)
        for v22, v23 in t5 do
            if v22.Parent then
                v22.LocalTransparencyModifier = v23
            end
        end

        for v24, v25 in t6 do
            if v24.Parent then
                v24.Enabled = v25
            end
        end
    end)
end

function self.watchSpirit(p20, p21) -- line: 283
    -- upvalues: Maid (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), SpiritCatcherBalance (copy)
    if p20.spiritToMaid[p21] ~= nil or not p21:IsA("Model") or not p21:IsDescendantOf(Workspace) then
        return nil
    end

    local v26 = Maid.new()
    local v27 = Maid.new()
    local v28

    v26:GiveTask(v27)
    p20.spiritToMaid[p21] = v26

    local function v29() -- line: 300
        -- upvalues: p20 (copy), p21 (copy), v26 (copy)
        if p20.spiritToMaid[p21] ~= v26 then
            return nil
        end

        p20.spiritToMaid[p21] = nil
        v26:DoCleaning()
    end

    v26:GiveTask(p21.Destroying:Connect(v29))
    v26:GiveTask(p21.AncestryChanged:Connect(function() -- line: 312
        -- upvalues: p20 (copy), p21 (copy), v26 (copy), Workspace (copy)
        if p21:IsDescendantOf(Workspace) or p20.spiritToMaid[p21] ~= v26 then
            return
        end

        p20.spiritToMaid[p21] = nil
        v26:DoCleaning()
    end))

    local v30 = p21

    if p21:GetAttribute("SpiritCatcherRig") then
        local v31 = p20:getSpiritSkin(p21:GetAttribute("PlacedByUserId"))

        if v31 ~= nil then
            v31 = v31.spirit
        end

        local v32 = if v31 == nil then v31 else v31:GetAttribute("SpiritCatcherRig")

        if v32 == 0 or v32 ~= v32 or v32 == "" or not v32 then
            v31 = ReplicatedStorage.Assets.Misc.SpiritCatcherGhost
        end

        local clone = v31:Clone()

        v30 = clone
        clone.Name = "SpiritCatcherVisual"
        v26:GiveTask(clone)
        v26:GiveTask(clone.Destroying:Connect(v29))
        p20:hideOriginalVisual(p21, v26)

        local Scale = p21:GetScale()
        local Scale2 = Scale

        clone:ScaleTo(Scale)

        local Pivot = p21:GetPivot()
        local v33 = Pivot
        local v34 = Pivot
        local Pivot2 = Pivot
        local t7 = {
            {
                at = time(),
                transform = Pivot
            }
        }

        clone:PivotTo(Pivot)
        clone.Parent = Workspace
        v26:GiveTask(RunService.RenderStepped:Connect(function() -- line: 346
            -- upvalues: p20 (copy), p21 (copy), v26 (copy), v28 (ref), v30 (ref), Scale2 (ref), v33 (ref), v34 (ref), Pivot2 (ref), t7 (copy), Workspace (copy)
            if not (p21:IsDescendantOf(Workspace) and v30.Parent) then
                if p20.spiritToMaid[p21] == v26 then
                    p20.spiritToMaid[p21] = nil
                    v26:DoCleaning()
                end

                return nil
            end

            local Scale = p21:GetScale()

            if Scale ~= Scale2 then
                Scale2 = Scale
                v30:ScaleTo(Scale2)
            end

            local Pivot = p21:GetPivot()
            local v36 = time()
            local State = p21:GetAttribute("State")

            if not (State == 0 or State == 6 or State == 1 or State == 3 or State == 4) or (Pivot.Position - v33.Position).Magnitude >= 24 then
                v33 = Pivot
                table.clear(t7)
                table.insert(t7, {
                    at = v36,
                    transform = Pivot
                })
                Pivot2 = Pivot
            else
                if Pivot ~= Pivot2 then
                    if v36 - t7[#t7 - 1 + 1].at > 0.25 then
                        table.clear(t7)
                        table.insert(t7, {
                            at = v36 - 0.12,
                            transform = v33
                        })
                    end

                    table.insert(t7, {
                        at = v36,
                        transform = Pivot
                    })
                    Pivot2 = Pivot
                end

                local v37 = v36 - 0.12

                while #t7 > 2 and t7[2].at <= v37 do
                    table.remove(t7, 1)
                end

                local v38 = t7[1]
                local v39 = t7[2]

                v33 = if v39 then v38.transform:Lerp(v39.transform, (math.clamp((v37 - v38.at) / math.max(v39.at - v38.at, 0.001), 0, 1))) else v38.transform
            end

            if v33 ~= v34 then
                v30:PivotTo(v33)
                v34 = v33
            end

            local v46 = v28

            if v46 ~= nil then
                v46()
            end
        end))
    end

    p20:watchSpiritTeamMarker(v30, Players:GetPlayerByUserId(p21:GetAttribute("PlacedByUserId")), v26, p21)

    local t11 = {}

    local function v47(p22) -- line: 412
        -- upvalues: t11 (copy)
        if p22:IsA("BasePart") or p22:IsA("Decal") or p22:IsA("Texture") then
            t11[p22] = p22.Transparency
        end
    end

    for v48, descendant in (v30:GetDescendants()) do
        local _ = v48 - 1

        if descendant:IsA("BasePart") or descendant:IsA("Decal") or descendant:IsA("Texture") then
            t11[descendant] = descendant.Transparency
        end
    end

    v26:GiveTask(v30.DescendantAdded:Connect(v47))

    local v49 = {}

    p20:watchSpiritPossession(p21, v26)

    local function v50() -- line: 426
        -- upvalues: p20 (copy), p21 (copy), v27 (copy), v28 (ref), v30 (ref), t11 (copy), v49 (ref), RunService (copy), SpiritCatcherBalance (copy)
        v28 = nil
        v27:DoCleaning()

        local State = p21:GetAttribute("State")

        if State == 0 or State == 6 or State == 1 or State == 3 then
            for v51, v52 in t11 do
                if v51.Parent then
                    v51.Transparency = v52
                end
            end
        end

        for _, v53 in pairs(v49) do
            v53:Stop(0.1)
        end

        if State == 7 then
            p20:hideOriginalVisual(v30, v27)

            for v55 in t11 do
                if v55.Parent then
                    v55.Transparency = 1
                end
            end
        end

        if State == 1 then
            p20:playSpiritAttackAnimation(v49, v27)
        elseif State == 0 then
            p20:playSpiritIdleAnimation(v49, v27)
        elseif State == 6 then
            local run = v49.run

            if run ~= nil then
                run:Play(0.15)
            end
        elseif State == 3 then
            local v58 = if p21:GetAttribute("LanternSpirit") then v49.run else v49.idle

            if v58 ~= nil then
                v58:Play(0.1)
            end
        end

        if State == 3 then
            local v59 = p20:showWarning(p21, v27, v30)

            if v30 ~= p21 then
                v28 = v59
            elseif v59 then
                v27:GiveTask(RunService.RenderStepped:Connect(v59))
            end
        elseif (State == 0 or State == 6) and p21:GetAttribute("LanternSpirit") then
            p20:fadeIdleSpirit(p21, t11, v27)
        elseif State == 4 then
            local v60 = v30

            p20:fadeSpirit(v60, SpiritCatcherBalance.RecallTravelSeconds, v27)
        elseif State == 2 or State == 5 then
            local v61 = v30

            p20:fadeSpirit(v61, SpiritCatcherBalance.FadeSeconds, v27)
        end
    end

    v26:GiveTask(p21:GetAttributeChangedSignal("State"):Connect(v50))
    v26:GiveTask(p21:GetPropertyChangedSignal("PrimaryPart"):Connect(v50))
    v50()
    p20:startSpiritAnimations(v30, v26, function(p23) -- line: 481
        -- upvalues: v49 (ref), v50 (copy)
        v49 = p23
        v50()
    end)
end

function self.receivePossessionStrike(p24, p25, p26) -- line: 486
    local v62 = p26
    local v63 = p26

    if p26 == nil then
        v62 = 0
        v63 = 0
    end

    local spirit = p25.spirit

    if spirit ~= nil then
        spirit = spirit:IsA("Model")
    end

    local v64 = not spirit

    if not v64 then
        local target = p25.target

        if target ~= nil then
            target = target:IsA("Model")
        end

        v64 = not target
    end

    if v64 then
        return nil
    end

    p24:watchSpirit(p25.spirit)

    local v65 = p24.possessionStrikeHandlers[p25.spirit]

    if v65 then
        v65(p25)
    elseif v63 < 10 then
        task.delay(0.1, function() -- line: 512
            -- upvalues: v62 (ref), p24 (copy), p25 (copy)
            return p24:receivePossessionStrike(p25, v62 + 1)
        end)
    end
end

function self.createPossessionGhost(p27, p28, p29) -- line: 517
    -- upvalues: Maid (copy), ReplicatedStorage (copy), Workspace (copy), getSpiritBaseScale (copy)
    local v66 = Maid.new()
    local v67 = p27:getSpiritSkin(p28:GetAttribute("PlacedByUserId"))

    if v67 ~= nil then
        v67 = v67.spirit
    end

    if v67 == nil then
        v67 = ReplicatedStorage.Assets.Misc.SpiritCatcherGhost
    end

    local clone = v67:Clone()

    if clone.PrimaryPart then
        clone.Name = "PossessionGhost"
        v66:GiveTask(clone)
        p29:GiveTask(v66)

        for _, descendant in clone:GetDescendants() do
            if descendant:IsA("BasePart") then
                descendant.CanCollide = false
                descendant.CanTouch = false
                descendant.CanQuery = false
            end
        end

        clone.PrimaryPart.Anchored = true

        local _, BoundingBox = clone:GetBoundingBox()

        clone:ScaleTo(getSpiritBaseScale(clone:GetScale(), (math.max(BoundingBox.Y, 0.01))) * 0.55)
        clone:PivotTo(p28:GetPivot())
        clone.Parent = Workspace
        p27:startSpiritAnimations(clone, v66, function(p30) -- line: 548
            local run = p30.run

            if run ~= nil then
                run = run:Play(0.1)
            end

            return run
        end, true)

        return {
            model = clone,
            maid = v66
        }
    end

    clone:Destroy()

    return nil
end

function self.watchSpiritPossession(p31, p32, p33) -- line: 560
    -- upvalues: AudioCategory (copy), AudioManager (copy), Maid (copy), RunService (copy), TweenService (copy), Workspace (copy), SpiritCatcherBalance (copy), GameSound (copy)
    local t12 = {}
    local v68 = Maid.new()
    local v69 = v68

    p33:GiveTask(v68)

    local Highlight, Value
    local n1 = 0
    local remainingCount

    local function v70(p34) -- line: 574
        -- upvalues: p31 (copy), t12 (copy), v69 (ref), Highlight (ref), Value (ref), TweenService (copy)
        local v71 = p34 ~= nil and p34

        for _, v72 in t12 do
            if v71 then
                p31:fadeSpirit(v72.model, 0.2, v72.maid)
                task.delay(0.2, function() -- line: 570
                    -- upvalues: v72 (copy)
                    return v72.maid:DoCleaning()
                end)
            else
                v72.maid:DoCleaning()
            end
        end

        table.clear(t12)

        local v73 = v69

        if v71 then
            local v74 = Highlight

            if v74 ~= nil then
                v74 = v74.Parent
            end

            v71 = v74
        end

        if v71 then
            local v75 = TweenService:Create(Highlight, TweenInfo.new(0.2), {
                FillTransparency = 1,
                OutlineTransparency = 1
            })

            v75:Play()
            v73:GiveTask(function() -- line: 601
                -- upvalues: v75 (copy)
                v75:Cancel()
                v75:Destroy()
            end)
            task.delay(0.2, function() -- line: 605
                -- upvalues: v73 (copy)
                return v73:DoCleaning()
            end)
        else
            v73:DoCleaning()
        end

        Highlight = nil
        Value = nil
    end

    p33:GiveTask(function() -- line: 614
        -- upvalues: v70 (copy)
        return v70()
    end)

    local function v76(p35) -- line: 617
        local PrimaryPart = p35.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.Position
        end

        if PrimaryPart == nil then
            PrimaryPart = p35:GetPivot().Position
        end

        return PrimaryPart
    end

    local function v77(p36, p37) -- line: 628
        -- upvalues: Workspace (copy), SpiritCatcherBalance (copy)
        local v78 = Workspace:GetServerTimeNow() * SpiritCatcherBalance.PossessionOrbitSpeed + p37

        return p36 + Vector3.new(math.cos(v78) * SpiritCatcherBalance.PossessionOrbitRadius, SpiritCatcherBalance.PossessionOrbitHeight + math.sin(v78 * 2) * 0.25, math.sin(v78) * SpiritCatcherBalance.PossessionOrbitRadius)
    end

    local function v83(p38) -- line: 634
        -- upvalues: p31 (copy), p32 (copy), p33 (copy), t12 (copy), n1 (ref), remainingCount (ref), AudioCategory (copy), AudioManager (copy), RunService (copy), TweenService (copy), Workspace (copy), SpiritCatcherBalance (copy), GameSound (copy)
        if p38.strike <= n1 or not p38.target:IsDescendantOf(Workspace) then
            return nil
        end

        local State = p32:GetAttribute("State")
        local ServerTimeNow = Workspace:GetServerTimeNow()

        if State == 5 or State == 4 or p38.startedAt >= p38.expiresAt or ServerTimeNow - p38.startedAt > 0.55 then
            return nil
        end

        n1 = p38.strike
        remainingCount = p38.remainingCount

        local v84

        if #t12 > p38.remainingCount then
            local v85 = #t12

            v84 = t12[v85]
            t12[v85] = nil
        end

        local v86 = v84 or p31:createPossessionGhost(p32, p33)

        if not v86 then
            return nil
        end

        local v87 = if v84 == nil then v84 else v84.model:GetPivot().Position

        if v87 == nil then
            local position = p38.position
            local v90 = (p38.strike - 1) * 3.141592653589793 * 2 / math.max(1, p38.remainingCount + 1)
            local v91 = Workspace:GetServerTimeNow() * SpiritCatcherBalance.PossessionOrbitSpeed + v90

            v87 = position + Vector3.new(math.cos(v91) * SpiritCatcherBalance.PossessionOrbitRadius, SpiritCatcherBalance.PossessionOrbitHeight + math.sin(v91 * 2) * 0.25, math.sin(v91) * SpiritCatcherBalance.PossessionOrbitRadius)
        end

        v86.model.Name = "PossessionStrike"

        for _, descendant in v86.model:GetDescendants() do
            if descendant:IsA("BasePart") then
                descendant.LocalTransparencyModifier = 0
            end
        end

        v86.model:PivotTo(CFrame.new(v87))

        local v97 = math.clamp(p38.startedAt + SpiritCatcherBalance.PossessionStrikeSeconds - ServerTimeNow, 0.06, SpiritCatcherBalance.PossessionStrikeSeconds)
        local n2 = 0
        local v98 = false

        v86.maid:GiveTask(RunService.RenderStepped:Connect(function(p39) -- line: 681
            -- upvalues: p38 (copy), v86 (copy), v87 (ref), v97 (copy), n2 (ref), v98 (ref), p31 (copy), p32 (copy), AudioCategory (copy), AudioManager (copy), TweenService (copy), Workspace (copy), GameSound (copy)
            local State = p32:GetAttribute("State")
            local v99 = not p38.target:IsDescendantOf(Workspace) or not v86.model.Parent
            local v100

            if v99 then
                v100 = v99
            else
                local Humanoid = p38.target:FindFirstChildOfClass("Humanoid")

                if Humanoid ~= nil then
                    Humanoid = Humanoid.Health
                end

                if Humanoid == nil then
                    Humanoid = 1
                end

                local v101 = Humanoid <= 0

                v100 = v101 or State == 5 or State == 4
            end

            if v100 then
                v86.maid:DoCleaning()

                return nil
            end

            n2 += p39

            local v103 = math.clamp(n2 / v97, 0, 1)
            local target = p38.target
            local PrimaryPart = target.PrimaryPart

            if PrimaryPart ~= nil then
                PrimaryPart = PrimaryPart.Position
            end

            if PrimaryPart == nil then
                PrimaryPart = target:GetPivot().Position
            end

            local v107 = v87:Lerp(PrimaryPart, v103 * v103) + Vector3.new(0, math.sin(v103 * 3.141592653589793) * 0.7, 0)
            local v108 = PrimaryPart - v107

            v86.model:PivotTo(if v108.Magnitude > 0.01 then CFrame.lookAt(v107, PrimaryPart) else CFrame.new(v107))

            if v103 < 1 or v98 then
                return nil
            end

            v98 = true

            local v109 = p38.remainingCount == 0
            local v110 = if v109 then 0.16 else 0.1

            p31:fadeSpirit(v86.model, v110, v86.maid)

            local Part = Instance.new("Part")

            Part.Name = "PossessionBurst"
            Part.Shape = Enum.PartType.Ball
            Part.Anchored = true
            Part.CanCollide = false
            Part.CanTouch = false
            Part.CanQuery = false
            Part.Material = Enum.Material.Neon

            local Descendants = v86.model:GetDescendants()

            local function v111(p40) -- line: 726
                return p40:IsA("BasePart") and p40.Transparency < 0.9
            end

            local v112

            for v113, v114 in Descendants do
                local _ = v113 - 1

                if v111(v114) == true then
                    v112 = v114
                    break
                end

                v112 = nil
            end

            if v112 ~= nil then
                v112 = v112.Color
            end

            Part.Color = if v112 == nil then Color3.fromRGB(111, 238, 255) else v112
            Part.Transparency = v109 and 0.25 or 0.45
            Part.Size = Vector3.new(1, 1, 1)
            Part.Position = PrimaryPart
            Part.Parent = Workspace
            v86.maid:GiveTask(Part)

            local v115 = TweenInfo.new(v110)
            local t13 = {
                Size = Vector3.new(1, 1, 1) * (v109 and 3.5 or 2)
            }

            t13.Transparency = 1

            local v116 = TweenService:Create(Part, v115, t13)

            v116:Play()
            v86.maid:GiveTask(function() -- line: 763
                -- upvalues: v116 (copy)
                v116:Cancel()
                v116:Destroy()
            end)

            local v117 = p31:getSpiritSkin(p32:GetAttribute("PlacedByUserId"))

            if v117 ~= nil then
                v117 = v117.sounds

                if v117 ~= nil then
                    v117 = v117.explosion
                end
            end

            if v117 == nil then
                v117 = GameSound.SPIRIT_EXPLODE
            end

            AudioManager:playAudio(v117, {
                rollOffMaxDistance = 60,
                position = PrimaryPart,
                category = AudioCategory.EFFECTS,
                volumeMultiplier = v109 and 0.65 or 0.35
            })
            task.delay(v110, function() -- line: 785
                -- upvalues: v86 (copy)
                return v86.maid:DoCleaning()
            end)
        end))
    end

    p31.possessionStrikeHandlers[p32] = v83
    p33:GiveTask(function() -- line: 793
        -- upvalues: p31 (copy), p32 (copy)
        local possessionStrikeHandlers = p31.possessionStrikeHandlers
        local v118 = possessionStrikeHandlers[p32] ~= nil

        possessionStrikeHandlers[p32] = nil

        return v118
    end)
    p33:GiveTask(RunService.RenderStepped:Connect(function() -- line: 802
        -- upvalues: p31 (copy), p32 (copy), p33 (copy), t12 (copy), v69 (ref), Highlight (ref), Value (ref), remainingCount (ref), v70 (copy), Maid (copy), Workspace (copy), SpiritCatcherBalance (copy)
        local ServerTimeNow = Workspace:GetServerTimeNow()
        local ExpiresAt = p32:GetAttribute("ExpiresAt")
        local State = p32:GetAttribute("State")
        local PossessionTarget = p32:FindFirstChild("PossessionTarget")
        local v119 = if PossessionTarget == nil then PossessionTarget else PossessionTarget:IsA("ObjectValue")

        if v119 then
            local Value = PossessionTarget.Value

            if Value ~= nil then
                Value = Value:IsA("Model")
            end

            v119 = Value
        end

        local Value2 = if v119 then PossessionTarget.Value else nil
        local v120 = State ~= 7
        local v121

        if v120 then
            v121 = v120
        else
            local v122 = not (if Value2 == nil then Value2 else Value2:IsDescendantOf(Workspace))

            if v122 then
                v121 = v122
            else
                local v123 = ExpiresAt ~= nil and ExpiresAt <= ServerTimeNow

                if v123 then
                    v121 = v123
                else
                    local Humanoid = Value2:FindFirstChildOfClass("Humanoid")

                    if Humanoid ~= nil then
                        Humanoid = Humanoid.Health
                    end

                    if Humanoid == nil then
                        Humanoid = 1
                    end

                    v121 = Humanoid <= 0
                end
            end
        end

        if v121 then
            if Value then
                v70(State == 2 or ExpiresAt ~= nil and ExpiresAt <= ServerTimeNow)
            end

            return nil
        end

        if Value ~= Value2 then
            v70()
            Value = Value2
            v69 = Maid.new()
            p33:GiveTask(v69)
            Highlight = Instance.new("Highlight")
            Highlight.Name = "SpiritPossessionMarker"
            Highlight.Adornee = Value
            Highlight.FillColor = Color3.fromRGB(77, 223, 255)
            Highlight.OutlineColor = Color3.fromRGB(171, 249, 255)
            Highlight.DepthMode = Enum.HighlightDepthMode.Occluded
            Highlight.Parent = Value
            v69:GiveTask(Highlight)
        end

        local _math = math
        local _math2 = math
        local FusionCount = p32:GetAttribute("FusionCount")

        if FusionCount == nil then
            FusionCount = 0
        end

        local v127 = remainingCount

        if v127 == nil then
            v127 = 3
        end

        local v128 = _math2.min(FusionCount, v127)
        local v129 = _math.clamp(v128, 0, 3)

        while v129 < #t12 do
            local v130 = #t12
            local v131 = t12[v130]

            t12[v130] = nil

            if v131 ~= nil then
                v131.maid:DoCleaning()
            end
        end

        while true do
            if #t12 < v129 then
                local v132 = p31:createPossessionGhost(p32, p33)

                if v132 then
                    local t15 = {}

                    for v133, v134 in v132 do
                        t15[v133] = v134
                    end

                    t15.phase = #t12 * 3.141592653589793 * 2 / v129
                    t15.from = p32:GetPivot().Position
                    t15.arrivedAt = ServerTimeNow
                    table.insert(t12, t15)
                    continue
                end
            end

            break
        end

        local _math3 = math

        if ExpiresAt == nil then
            ExpiresAt = ServerTimeNow + 1
        end

        local v135 = ExpiresAt - ServerTimeNow
        local v136 = _math3.clamp(v135, 0, 1)
        local v137 = if v136 < 1 then (1 - v136) * (math.sin(ServerTimeNow * 18) * 0.2 + 0.6) else 0

        if Highlight then
            Highlight.FillTransparency = v137 * 0.15 + 0.85
            Highlight.OutlineTransparency = v137 * 0.8 + 0.2
        end

        local Value3 = Value
        local PrimaryPart = Value3.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.Position
        end

        if PrimaryPart == nil then
            PrimaryPart = Value3:GetPivot().Position
        end

        for _, v140 in t12 do
            local v142 = math.clamp((ServerTimeNow - v140.arrivedAt) / 0.25, 0, 1)
            local from, phase = v140.from, v140.phase
            local v143 = Workspace:GetServerTimeNow() * SpiritCatcherBalance.PossessionOrbitSpeed + phase
            local v148 = from:Lerp(PrimaryPart + Vector3.new(math.cos(v143) * SpiritCatcherBalance.PossessionOrbitRadius, SpiritCatcherBalance.PossessionOrbitHeight + math.sin(v143 * 2) * 0.25, math.sin(v143) * SpiritCatcherBalance.PossessionOrbitRadius), 1 - (1 - v142) * (1 - v142))
            local CurrentCamera = Workspace.CurrentCamera
            local v149 = if CurrentCamera then Vector3.new(CurrentCamera.CFrame.X, v148.Y, CurrentCamera.CFrame.Z) else PrimaryPart

            v140.model:PivotTo(if (v149 - v148).Magnitude > 0.01 then CFrame.lookAt(v148, v149) else CFrame.new(v148))

            for _, descendant in v140.model:GetDescendants() do
                if descendant:IsA("BasePart") then
                    descendant.LocalTransparencyModifier = v137 * 0.65
                end
            end
        end
    end))
end

function self.watchSpiritTeamMarker(_, p42, p43, p44, p45) -- line: 924
    -- upvalues: KnitClient (copy), Players (copy), ClientStore (copy)
    if not p43 then
        return nil
    end

    local BillboardGui = Instance.new("BillboardGui")

    BillboardGui.Name = "SpiritTeamMarker"
    BillboardGui.Adornee = p42
    BillboardGui.Size = UDim2.fromOffset(18, 18)
    BillboardGui.ExtentsOffsetWorldSpace = Vector3.new(0, 1, 0)
    BillboardGui.StudsOffsetWorldSpace = Vector3.new(0, 0.65, 0)
    BillboardGui.AlwaysOnTop = false
    BillboardGui.LightInfluence = 0
    BillboardGui.MaxDistance = 100
    BillboardGui.Enabled = false
    BillboardGui.Parent = p42
    p44:GiveTask(BillboardGui)

    local Frame = Instance.new("Frame")

    Frame.Name = "Diamond"
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.Position = UDim2.fromScale(0.5, 0.5)
    Frame.Size = UDim2.fromOffset(9, 9)
    Frame.Rotation = 45
    Frame.BorderSizePixel = 0
    Frame.Parent = BillboardGui

    local UIStroke = Instance.new("UIStroke")

    UIStroke.Color = Color3.fromRGB(24, 29, 43)
    UIStroke.Thickness = 1.5
    UIStroke.Parent = Frame

    local function v150() -- line: 952
        -- upvalues: p43 (copy), p45 (copy), BillboardGui (copy), Frame (copy), KnitClient (copy), Players (copy)
        local v151 = KnitClient.Controllers.TeamController:getPlayerTeam(p43)
        local v152 = p45

        if p45 ~= nil then
            v152 = p45:GetAttribute("State")
        end

        BillboardGui.Enabled = p43.Parent == Players and v151 ~= nil and v152 ~= 2 and v152 ~= 5 and v152 ~= 7 and v152 ~= 4

        if v151 ~= nil then
            v151 = v151.color
        end

        Frame.BackgroundColor3 = if v151 == nil then Color3.new(1, 1, 1) else v151
    end

    p44:GiveTask(p43:GetAttributeChangedSignal("Team"):Connect(v150))
    p44:GiveTask(p43.AncestryChanged:Connect(v150))

    if p45 then
        p44:GiveTask(p45:GetAttributeChangedSignal("State"):Connect(v150))
    end

    local v154 = ClientStore.changed:connect(function(p46, p47) -- line: 975
        -- upvalues: v150 (copy)
        if p46.Game.teams ~= p47.Game.teams then
            v150()
        end
    end)

    p44:GiveTask(function() -- line: 980
        -- upvalues: v154 (copy)
        return v154:disconnect()
    end)
    v150()
end

function self.startSpiritAnimations(p48, p49, p50, p51, p52) -- line: 985
    -- upvalues: RunService (copy), Workspace (copy)
    local v155 = p52

    if p52 == nil then
        v155 = false
    end

    local SpiritCatcherRig = p49:GetAttribute("SpiritCatcherRig")

    if SpiritCatcherRig == 0 then
        SpiritCatcherRig = false
    elseif SpiritCatcherRig ~= SpiritCatcherRig or SpiritCatcherRig == "" then
        SpiritCatcherRig = false
    end

    local v156 = not SpiritCatcherRig

    if v156 then
        local SpiritCatcherWispRig = p49:GetAttribute("SpiritCatcherWispRig")

        if SpiritCatcherWispRig == 0 then
            SpiritCatcherWispRig = false
        elseif SpiritCatcherWispRig ~= SpiritCatcherWispRig or SpiritCatcherWispRig == "" then
            SpiritCatcherWispRig = false
        end

        v156 = not SpiritCatcherWispRig
    end

    if v156 then
        local v157 = p48:setupSpiritAnimationTracks(p49, p50, v155)

        p48:startFallenAngelRigAnimation(p49, p50, v157)
        p51(v157)

        return nil
    end

    p50:GiveTask(RunService.Heartbeat:Once(function() -- line: 1005
        -- upvalues: v155 (ref), p48 (copy), p49 (copy), p50 (copy), p51 (copy), Workspace (copy)
        if not p49:IsDescendantOf(Workspace) then
            return nil
        end

        local v158 = p48:setupSpiritAnimationTracks(p49, p50, v155)

        p48:startFallenAngelRigAnimation(p49, p50, v158)
        p51(v158)
    end))
end

function self.startFallenAngelRigAnimation(p53, p54, p55, p56) -- line: 1012
    -- upvalues: RunService (copy)
    local PrimaryPart = p54.PrimaryPart
    local v159 = if PrimaryPart == nil then PrimaryPart else PrimaryPart:FindFirstChild("FallenAngelBodyJoint")
    local v160 = not PrimaryPart

    if not v160 then
        v160 = not (if v159 == nil then v159 else v159:IsA("Motor6D"))
    end

    if v160 then
        return nil
    end

    local root = PrimaryPart:FindFirstChild("root")

    if root ~= nil then
        root = root:FindFirstChild("body")
    end

    local Part1 = v159.Part1

    if Part1 ~= nil then
        Part1 = Part1:FindFirstChild("LeftWingJoint")
    end

    local Part1_2 = v159.Part1

    if Part1_2 ~= nil then
        Part1_2 = Part1_2:FindFirstChild("RightWingJoint")
    end

    local v161 = not (if root == nil then root else root:IsA("Bone"))
    local v162

    if v161 then
        v162 = v161
    else
        local v163 = not (if Part1 == nil then Part1 else Part1:IsA("Motor6D"))

        v162 = v163 or not (if Part1_2 == nil then Part1_2 else Part1_2:IsA("Motor6D"))
    end

    if v162 then
        return nil
    end

    p53.fallenAngelRigs[p54] = {
        root = PrimaryPart,
        bodyBone = root,
        bodyJoint = v159,
        leftWing = Part1,
        rightWing = Part1_2,
        tracks = p56,
        phase = math.random() * 6.283185307179586
    }

    if p53.fallenAngelRigConnection == nil then
        p53.fallenAngelRigConnection = RunService.PreSimulation:Connect(function(p57) -- line: 1081
            -- upvalues: p53 (copy)
            for _, v164 in p53.fallenAngelRigs do
                local v165 = v164.root.CFrame:ToObjectSpace(v164.bodyBone.WorldCFrame)
                local v166 = v164.root.CFrame:ToObjectSpace(v164.bodyBone.TransformedWorldCFrame)
                local v167 = v165:Inverse()

                v164.bodyJoint.Transform = v166 * v167

                local _math = math
                local launch = v164.tracks.launch

                if launch ~= nil then
                    launch = launch.WeightCurrent
                end

                if launch == nil then
                    launch = 0
                end

                local run = v164.tracks.run

                if run ~= nil then
                    run = run.WeightCurrent
                end

                if run == nil then
                    run = 0
                end

                local v168 = launch + run
                local v169 = _math.clamp(v168, 0, 1)
                local v170 = v169 * 0.8 + 0.85

                v164.phase = (v164.phase + 6.283185307179586 * v170 * math.min(p57, 0.1)) % 6.283185307179586

                local v173 = math.sin(v164.phase) * math.rad(v169 * 11 + 9)
                local v177 = math.cos(v164.phase + 0.6283185307179586) * math.rad(v169 * 3 + 2)

                v164.leftWing.Transform = CFrame.Angles(0, -v177, -v173)
                v164.rightWing.Transform = CFrame.Angles(0, v177, v173)
            end
        end)
    end

    p55:GiveTask(function() -- line: 1115
        -- upvalues: p53 (copy), p54 (copy)
        p53.fallenAngelRigs[p54] = nil

        local n3 = 0

        for _ in p53.fallenAngelRigs do
            n3 += 1
        end

        if n3 > 0 then
            return nil
        end

        local fallenAngelRigConnection = p53.fallenAngelRigConnection

        if fallenAngelRigConnection ~= nil then
            fallenAngelRigConnection:Disconnect()
        end

        p53.fallenAngelRigConnection = nil
    end)
end

function self.fadeIdleSpirit(_, p59, p60, p61) -- line: 1135
    -- upvalues: RunService (copy), Workspace (copy), SpiritCatcherBalance (copy), getSpiritLifetimeTransparency (copy)
    local function v178() -- line: 1136
        -- upvalues: p59 (copy), p60 (copy), Workspace (copy), SpiritCatcherBalance (copy), getSpiritLifetimeTransparency (copy)
        local ExpiresAt = p59:GetAttribute("ExpiresAt")

        if ExpiresAt == nil then
            return nil
        end

        local SpawnedAt = p59:GetAttribute("SpawnedAt")
        local v179 = if SpawnedAt == nil then SpiritCatcherBalance.SpiritLifespan else ExpiresAt - SpawnedAt
        local ServerTimeNow = Workspace:GetServerTimeNow()

        for v180, v181 in p60 do
            if v180.Parent then
                v180.Transparency = getSpiritLifetimeTransparency(v181, ExpiresAt, v179, ServerTimeNow)
            end
        end
    end

    local n4 = 0

    p61:GiveTask(RunService.Heartbeat:Connect(function(p62) -- line: 1152
        -- upvalues: v178 (copy), n4 (ref), SpiritCatcherBalance (copy)
        n4 += p62

        if n4 < SpiritCatcherBalance.PollInterval then
            return nil
        end

        n4 %= SpiritCatcherBalance.PollInterval
        v178()
    end))
    v178()
end

function self.setupSpiritAnimationTracks(_, p64, p65, p66) -- line: 1162
    -- upvalues: AnimationType (copy), GameAnimationUtil (copy)
    local v184 = p66 ~= nil and p66
    local AnimationController = p64:FindFirstChildOfClass("AnimationController")

    if not AnimationController then
        AnimationController = Instance.new("AnimationController")
        AnimationController.Parent = p64
        p65:GiveTask(AnimationController)
    end

    local Animator = AnimationController:FindFirstChildOfClass("Animator")
    local Animator2 = Animator

    if not Animator then
        local Animator = Instance.new("Animator")

        Animator2 = Animator
        Animator.Parent = AnimationController
        p65:GiveTask(Animator)
    end

    local function v185(p67, p68, p69) -- line: 1178
        -- upvalues: p65 (copy), Animator2 (ref), GameAnimationUtil (copy)
        local v186 = p68 == nil or p68
        local Animation = Instance.new("Animation")

        Animation.AnimationId = GameAnimationUtil:getAssetId(p67)
        p65:GiveTask(Animation)

        local function v187() -- line: 1185
            -- upvalues: Animation (copy), Animator2 (ref)
            return Animator2:LoadAnimation(Animation)
        end

        local ok, result = pcall(v187)

        if not ok then
            return nil
        end

        result.Looped = v186

        if p69 ~= nil then
            result.Priority = p69
        end

        p65:GiveTask(result)

        return result
    end

    local SpiritCatcherWispRig = p64:GetAttribute("SpiritCatcherWispRig")

    if SpiritCatcherWispRig ~= 0 and SpiritCatcherWispRig == SpiritCatcherWispRig and SpiritCatcherWispRig ~= "" and SpiritCatcherWispRig then
        return {
            idle = v185(AnimationType.SPIRIT_CATCHER_WISP_IDLE, true, Enum.AnimationPriority.Idle)
        }
    end

    local SpiritCatcherRig = p64:GetAttribute("SpiritCatcherRig")
    local t16, v188, v189

    if SpiritCatcherRig == 0 then
        v189 = true
    elseif SpiritCatcherRig ~= SpiritCatcherRig or SpiritCatcherRig == "" then
        v189 = true
    elseif SpiritCatcherRig then
        t16 = {}

        if not v184 then
            v188 = v185(AnimationType.SPIRIT_CATCHER_IDLE, true, Enum.AnimationPriority.Idle)
        end

        v189 = false
    else
        v189 = true
    end

    if v189 then
        return {
            idle = v185(AnimationType.ROBLOX_GHOST_FLOATING),
            run = v185(AnimationType.ROBLOX_GHOST_RUN)
        }
    end

    t16.idle = v188
    t16.run = v185(AnimationType.SPIRIT_CATCHER_FLIGHT, true, Enum.AnimationPriority.Movement)
    t16.launch = v185(AnimationType.SPIRIT_CATCHER_LAUNCH, false, Enum.AnimationPriority.Action)

    if v184 then
        t16.spin = nil
        t16.somersault = nil
    else
        t16.spin = v185(AnimationType.SPIRIT_CATCHER_IDLE_SPIN, false, Enum.AnimationPriority.Action)
        t16.somersault = v185(AnimationType.SPIRIT_CATCHER_IDLE_SOMERSAULT, false, Enum.AnimationPriority.Action)
    end

    return t16
end

function self.playSpiritIdleAnimation(_, p71, p72) -- line: 1219
    -- upvalues: RunService (copy)
    local idle = p71.idle

    if idle ~= nil then
        idle:Play(0.15)
    end

    if not p71.spin and not p71.somersault then
        return nil
    end

    local v190 = time() + math.random(6, 10)
    local v191
    local n5 = 0

    p72:GiveTask(RunService.Heartbeat:Connect(function() -- line: 1230
        -- upvalues: p71 (copy), v190 (ref), v191 (ref), n5 (ref)
        local v192 = time()

        if v191 then
            if not (v191.IsPlaying and v192 < n5) then
                v191:Stop(0.15)
                v191 = nil

                local idle = p71.idle

                if idle ~= nil then
                    idle:Play(0.15)
                end

                v190 = v192 + math.random(8, 14)
            end

            return nil
        end

        if v192 < v190 then
            return nil
        end

        v191 = if math.random(0, 1) == 0 then p71.spin or p71.somersault else p71.somersault or p71.spin

        if not v191 then
            return nil
        end

        local idle = p71.idle

        if idle ~= nil then
            idle:Stop(0.15)
        end

        v191:Play(0.15)
        n5 = v192 + math.max(v191.Length, 2) + 0.25
    end))
end

function self.playSpiritAttackAnimation(_, p74, p75) -- line: 1261
    -- upvalues: RunService (copy)
    if not p74.launch then
        local run = p74.run

        if run ~= nil then
            run:Play(0.1)
        end

        return nil
    end

    local launch = p74.launch

    launch:Play(0.05)

    local n6 = 0
    local connection

    connection = RunService.Heartbeat:Connect(function(p76) -- line: 1273
        -- upvalues: p74 (copy), launch (copy), n6 (ref), connection (ref)
        n6 += p76

        local IsPlaying = launch.IsPlaying
        local v193 = if IsPlaying then n6 < math.max(launch.Length, 0.6666666666666666) + 0.1 else nil

        if IsPlaying and v193 then
            return nil
        end

        connection:Disconnect()
        launch:Stop(0.1)

        local run = p74.run

        if run ~= nil then
            run:Play(0.1)
        end
    end)
    p75:GiveTask(connection)
end

function self.fadeSpirit(_, p78, p79, p80) -- line: 1287
    -- upvalues: TweenService (copy)
    for _, descendant in p78:GetDescendants() do
        if descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") or descendant:IsA("Beam") then
            descendant.Enabled = false
        end

        if descendant:IsA("BasePart") or descendant:IsA("Decal") or descendant:IsA("Texture") then
            local v195 = TweenService:Create(descendant, TweenInfo.new(p79, Enum.EasingStyle.Quad), {
                Transparency = 1
            })

            v195:Play()
            p80:GiveTask(function() -- line: 1299
                -- upvalues: v195 (copy)
                v195:Cancel()
                v195:Destroy()
            end)
        end
    end
end

function self.showWarning(_, p82, p83, p84) -- line: 1305
    -- upvalues: Workspace (copy), getSpiritBurstStats (copy)
    local v196 = p84
    local v197 = p84

    if p84 == nil then
        v196 = p82
        v197 = p82
    end

    local PrimaryPart = p82.PrimaryPart

    if not PrimaryPart then
        return nil
    end

    local Part = Instance.new("Part")

    Part.Name = "SpiritBurstWarning"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.Transparency = 1
    Part.Size = Vector3.new(1, 1, 1)
    Part.Parent = Workspace
    p83:GiveTask(Part)

    local CylinderHandleAdornment = Instance.new("CylinderHandleAdornment")

    CylinderHandleAdornment.Adornee = Part
    CylinderHandleAdornment.CFrame = CFrame.Angles(1.5707963267948966, 0, 0)
    CylinderHandleAdornment.Height = 0.08
    CylinderHandleAdornment.Color3 = Color3.fromRGB(255, 157, 86)
    CylinderHandleAdornment.AlwaysOnTop = false
    CylinderHandleAdornment.ZIndex = 1
    CylinderHandleAdornment.Parent = Part

    local Highlight = Instance.new("Highlight")

    Highlight.Adornee = v197
    Highlight.FillColor = CylinderHandleAdornment.Color3
    Highlight.OutlineColor = Color3.fromRGB(255, 223, 164)
    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded
    Highlight.Parent = v197
    p83:GiveTask(Highlight)

    local function v198() -- line: 1338
        -- upvalues: v196 (ref), p82 (copy), PrimaryPart (copy), Part (copy), CylinderHandleAdornment (copy), Highlight (copy), Workspace (copy), getSpiritBurstStats (copy)
        if not (p82.Parent and PrimaryPart.Parent) then
            return nil
        end

        local FusionCount = p82:GetAttribute("FusionCount")

        if FusionCount == nil then
            FusionCount = 1
        end

        local radius = getSpiritBurstStats(FusionCount).radius
        local v200 = (math.sin(Workspace:GetServerTimeNow() * 18) + 1) / 2
        local Position = v196:GetPivot().Position

        Part.CFrame = CFrame.new(Position - Vector3.new(0, 2.8, 0))
        CylinderHandleAdornment.Radius = radius
        CylinderHandleAdornment.InnerRadius = math.max(0, radius - 0.45 - v200 * 0.25)
        CylinderHandleAdornment.Transparency = v200 * 0.35 + 0.15
        Highlight.FillTransparency = v200 * 0.35 + 0.55
        Highlight.OutlineTransparency = v200 * 0.45
    end

    v198()

    return v198
end

function self.getSpiritSkin(_, p86) -- line: 1360
    -- upvalues: KnitClient (copy), Players (copy)
    local v202 = if type(p86) == "number" then Players:GetPlayerByUserId(p86) else nil

    if not v202 then
        return nil
    end

    local v203 = KnitClient.Controllers.KitSkinController:getPlayerKitSkinMeta(v202)

    if v203 ~= nil then
        v203 = v203.spiritCatcher
    end

    return v203
end

function self.watchWisp(p87, p88) -- line: 1375
    -- upvalues: Maid (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), SpiritCatcherBalance (copy), getSpiritLifetimeTransparency (copy), getSpiritWispPosition (copy)
    if not p88:IsA("BasePart") or p87.wispToMaid[p88] ~= nil or not p88:IsDescendantOf(Workspace) then
        return nil
    end

    local OwnerUserId = p88:GetAttribute("OwnerUserId")
    local OwnerUserId2 = OwnerUserId

    if OwnerUserId == Players.LocalPlayer.UserId then
        local v204 = p87:getSpiritSkin(OwnerUserId)

        if v204 ~= nil then
            v204 = v204.wisp
        end

        local clone = (v204 or ReplicatedStorage.Assets.Misc.SpiritCatcherWisp):Clone()

        if clone.PrimaryPart then
            local v205 = Maid.new()

            p87.wispToMaid[p88] = v205
            v205:GiveTask(clone)

            local function v206() -- line: 1407
                -- upvalues: p87 (copy), p88 (copy), v205 (copy)
                if p87.wispToMaid[p88] ~= v205 then
                    return nil
                end

                p87.wispToMaid[p88] = nil
                v205:DoCleaning()
            end

            v205:GiveTask(p88.Destroying:Connect(v206))
            v205:GiveTask(p88.AncestryChanged:Connect(function() -- line: 1419
                -- upvalues: p87 (copy), p88 (copy), v205 (copy), Workspace (copy)
                if p88:IsDescendantOf(Workspace) or p87.wispToMaid[p88] ~= v205 then
                    return
                end

                p87.wispToMaid[p88] = nil
                v205:DoCleaning()
            end))
            v205:GiveTask(clone.Destroying:Connect(v206))

            local LocalTransparencyModifier = p88.LocalTransparencyModifier

            p88.LocalTransparencyModifier = 1
            v205:GiveTask(function() -- line: 1428
                -- upvalues: p88 (copy), LocalTransparencyModifier (copy)
                if p88.Parent then
                    p88.LocalTransparencyModifier = LocalTransparencyModifier
                end
            end)

            local t17 = {}
            local t18 = {}

            for _, descendant in clone:GetDescendants() do
                if descendant:IsA("ParticleEmitter") then
                    t18[descendant] = descendant.Enabled
                end

                if descendant:IsA("BasePart") then
                    descendant.CanCollide = false
                    descendant.CanTouch = false
                    descendant.CanQuery = false
                    t17[descendant] = descendant.Transparency
                end
            end

            local PrimaryPart = clone.PrimaryPart

            PrimaryPart.Anchored = true

            local _, BoundingBox = clone:GetBoundingBox()

            clone:ScaleTo(clone:GetScale() * SpiritCatcherBalance.WispHeight / BoundingBox.Y)
            clone:PivotTo(CFrame.new(p88.Position))

            local Attachment = Instance.new("Attachment")

            Attachment.Position = Vector3.new(-0.16, -0.15, 0.04)
            Attachment.Parent = PrimaryPart

            local Attachment2 = Instance.new("Attachment")

            Attachment2.Position = Vector3.new(0.16, -0.15, 0.04)
            Attachment2.Parent = PrimaryPart

            local Trail = Instance.new("Trail")

            Trail.Name = "SoulTrail"
            Trail.Attachment0 = Attachment
            Trail.Attachment1 = Attachment2

            local Wisp_Outline = clone:FindFirstChild("Wisp_Outline")
            local v207 = if if Wisp_Outline == nil then Wisp_Outline else Wisp_Outline:IsA("BasePart") then Wisp_Outline.Color else Color3.fromRGB(41, 60, 236)

            Trail.Color = ColorSequence.new(v207:Lerp(Color3.new(1, 1, 1), 0.75), v207)
            Trail.Lifetime = 0.28
            Trail.MinLength = 0.03
            Trail.FaceCamera = true
            Trail.LightEmission = 1
            Trail.LightInfluence = 0
            Trail.WidthScale = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(1, 0)
            })
            Trail.Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0.45),
                NumberSequenceKeypoint.new(1, 1)
            })
            Trail.Parent = PrimaryPart

            local PointLight = Instance.new("PointLight")

            PointLight.Color = v207
            PointLight.Range = 7
            PointLight.Brightness = 0
            PointLight.Parent = PrimaryPart

            local Attachment3 = Instance.new("Attachment")

            Attachment3.Name = "WispGlow"

            local Wisp_Body = clone:FindFirstChild("Wisp_Body")

            if if Wisp_Body == nil then Wisp_Body else Wisp_Body:IsA("BasePart") then
                Attachment3.Position = PrimaryPart.CFrame:PointToObjectSpace(Wisp_Body.Position)
            end

            Attachment3.Parent = PrimaryPart

            local BillboardGui = Instance.new("BillboardGui")

            BillboardGui.Name = "WispGlow"
            BillboardGui.Adornee = Attachment3
            BillboardGui.Size = UDim2.fromScale(SpiritCatcherBalance.WispHeight * 2, SpiritCatcherBalance.WispHeight * 2)
            BillboardGui.AlwaysOnTop = false
            BillboardGui.LightInfluence = 0
            BillboardGui.Brightness = 1.6
            BillboardGui.MaxDistance = 120
            BillboardGui.Parent = PrimaryPart

            local ParticleEmitter = ReplicatedStorage.Assets.Effects.FireFly:FindFirstChildOfClass("ParticleEmitter")

            if ParticleEmitter ~= nil then
                ParticleEmitter = ParticleEmitter.Texture
            end

            if ParticleEmitter == nil then
                ParticleEmitter = "rbxassetid://243664672"
            end

            local function v208(p89, p90, p91) -- line: 1513
                -- upvalues: BillboardGui (copy), ParticleEmitter (ref)
                local ImageLabel = Instance.new("ImageLabel")

                ImageLabel.Name = p89
                ImageLabel.BackgroundTransparency = 1
                ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
                ImageLabel.Position = UDim2.fromScale(0.5, 0.5)
                ImageLabel.Size = UDim2.fromScale(p90, p90)
                ImageLabel.Image = ParticleEmitter
                ImageLabel.ImageColor3 = p91
                ImageLabel.Parent = BillboardGui

                return ImageLabel
            end

            local v209 = v208("Halo", 1, v207:Lerp(Color3.new(1, 1, 1), 0.2))
            local v210 = v208("PaleCore", 0.45, v207:Lerp(Color3.new(1, 1, 1), 0.85))

            clone.Parent = Workspace

            local Position = p88.Position
            local WispSpawnedAt, ExpiresAt
            local n7 = 0
            local t19
            local v211 = true
            local v212 = true

            local function v213() -- line: 1535
                -- upvalues: p88 (copy), OwnerUserId2 (ref), WispSpawnedAt (ref), ExpiresAt (ref), n7 (ref), t19 (ref), v211 (ref), v212 (ref)
                local WispSpawnPosition = p88:GetAttribute("WispSpawnPosition")
                local WispSpawnedAt2 = p88:GetAttribute("WispSpawnedAt")
                local WispSeed = p88:GetAttribute("WispSeed")
                local ExpiresAt2 = p88:GetAttribute("ExpiresAt")

                OwnerUserId2 = p88:GetAttribute("OwnerUserId")

                if type(WispSpawnedAt2) ~= "number" then
                    WispSpawnedAt2 = nil
                end

                WispSpawnedAt = WispSpawnedAt2

                if type(ExpiresAt2) ~= "number" then
                    ExpiresAt2 = nil
                end

                ExpiresAt = ExpiresAt2
                n7 = if type(WispSeed) == "number" then WispSeed else 0

                if typeof(WispSpawnPosition) == "Vector3" and WispSpawnedAt ~= nil and type(WispSeed) == "number" then
                    t19 = {
                        origin = WispSpawnPosition,
                        seed = WispSeed
                    }
                else
                    t19 = nil
                end

                v211 = true
                v212 = true
            end

            for _, v214 in { "WispSpawnPosition", "WispSpawnedAt", "WispSeed", "ExpiresAt", "OwnerUserId" } do
                v205:GiveTask(p88:GetAttributeChangedSignal(v214):Connect(v213))
            end

            v205:GiveTask(p88:GetPropertyChangedSignal("Position"):Connect(function() -- line: 1554
                -- upvalues: p88 (copy), Position (ref), v211 (ref), v212 (ref)
                Position = p88.Position
                v211 = true
                v212 = true
            end))
            v213()

            local n8 = 1
            local n9 = 0
            local n10 = 0
            local v216, idle

            p87:startSpiritAnimations(clone, v205, function(p92) -- line: 1565
                -- upvalues: v216 (ref), idle (ref)
                idle = p92.idle

                local idle2 = idle

                if idle2 ~= nil then
                    idle2:Play(0.15, 1, v216 == false and 0 or 1)
                end
            end)

            local function v217(p93) -- line: 1572
                -- upvalues: p88 (copy), OwnerUserId2 (ref), clone (copy), t17 (copy), t18 (copy), Trail (copy), PointLight (copy), BillboardGui (copy), v209 (copy), v210 (copy), Position (ref), WispSpawnedAt (ref), ExpiresAt (ref), n7 (ref), t19 (ref), v211 (ref), v212 (ref), n8 (ref), n9 (ref), n10 (ref), v216 (ref), idle (ref), Players (copy), Workspace (copy), SpiritCatcherBalance (copy), getSpiritLifetimeTransparency (copy), getSpiritWispPosition (copy)
                local v218 = if p93 == nil then 0 else p93

                if not p88.Parent then
                    return nil
                end

                local CurrentCamera = Workspace.CurrentCamera
                local v219 = not CurrentCamera or (CurrentCamera.CFrame.Position - Position).Magnitude <= BillboardGui.MaxDistance

                if v216 ~= v219 then
                    v216 = v219

                    local idle2 = idle

                    if idle2 ~= nil then
                        idle2:AdjustSpeed(v219 and 1 or 0)
                    end

                    v211 = true
                    v212 = true
                end

                n9 += v218
                n10 += v218

                if not v219 and not v211 and n10 < 0.2 then
                    return nil
                end

                n10 %= 0.2

                local ServerTimeNow = Workspace:GetServerTimeNow()
                local v220 = if WispSpawnedAt == nil then 0 else math.max(0, ServerTimeNow - WispSpawnedAt)
                local v222 = if t19 then getSpiritWispPosition(t19.origin, Position, v220, t19.seed) else Position

                CurrentCamera = CurrentCamera and Vector3.new(CurrentCamera.CFrame.X, v222.Y, CurrentCamera.CFrame.Z) - v222
                clone:PivotTo((if not (CurrentCamera and CurrentCamera.Magnitude > 0.01) then CFrame.new(v222) else CFrame.lookAt(v222, v222 + CurrentCamera)) * CFrame.Angles(0, 0, math.sin(v220 * 3 + n7) * 0.1))

                if v212 then
                    Trail:Clear()
                    v212 = false
                end

                if n9 >= 0.1 or v211 then
                    n9 %= 0.1

                    if ExpiresAt ~= nil then
                        for v225, v226 in t17 do
                            v225.Transparency = getSpiritLifetimeTransparency(v226, ExpiresAt, SpiritCatcherBalance.WispLifetime, ServerTimeNow)
                        end

                        n8 = 1 - getSpiritLifetimeTransparency(0, ExpiresAt, SpiritCatcherBalance.WispLifetime, ServerTimeNow)
                    end

                    if v219 then
                        Trail.Transparency = NumberSequence.new({
                            NumberSequenceKeypoint.new(0, 1 - n8 * 0.55),
                            NumberSequenceKeypoint.new(1, 1)
                        })
                    end
                end

                v211 = false
                Trail.Enabled = v219 and n8 > 0.02
                BillboardGui.Enabled = v219 and n8 > 0.02

                local v227

                if v219 then
                    if n8 > 0.02 then
                        local OwnerUserId = OwnerUserId2

                        v227 = OwnerUserId == Players.LocalPlayer.UserId
                    else
                        v227 = false
                    end
                else
                    v227 = v219
                end

                PointLight.Enabled = v227

                for v228, v229 in t18 do
                    v228.Enabled = v229 and v219 and n8 > 0.02
                end

                if not v219 then
                    return nil
                end

                local v231 = (math.sin(ServerTimeNow * 4 + n7) + 1) / 2

                v209.ImageTransparency = 1 - (v231 * 0.12 + 0.45) * n8
                v210.ImageTransparency = 1 - (v231 * 0.08 + 0.2) * n8
                PointLight.Brightness = (v231 * 0.4 + 0.6) * n8
            end

            v205:GiveTask(RunService.Heartbeat:Connect(v217))
            v217()

            return
        end

        clone:Destroy()
    end

    return nil
end

KnitClient.CreateController(self.new())

return nil
