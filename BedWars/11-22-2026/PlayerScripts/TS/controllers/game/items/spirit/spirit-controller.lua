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
end

function self.KnitStart(p2) -- line: 55
    -- upvalues: AudioCategory (copy), AudioManager (copy), WatchCollectionTag (copy), KnitClient (copy), CollectionService (copy), ClientSyncEvents (copy), KnitController (copy), BedwarsKitSkinMeta (copy), SPIRIT_CATCHER_WISP_TAG (copy), default (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.ProjectileLaunched:connect(function(p3) -- line: 57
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
    WatchCollectionTag("spirit", function(p4) -- line: 87
        -- upvalues: p2 (copy)
        return p2:watchSpirit(p4)
    end)
    CollectionService:GetInstanceRemovedSignal("spirit"):Connect(function(p5) -- line: 90
        -- upvalues: p2 (copy)
        local v8 = p2.spiritToMaid[p5]

        p2.spiritToMaid[p5] = nil

        if v8 ~= nil then
            v8:DoCleaning()
        end
    end)
    WatchCollectionTag(SPIRIT_CATCHER_WISP_TAG, function(p6) -- line: 102
        -- upvalues: p2 (copy)
        return p2:watchWisp(p6)
    end)
    CollectionService:GetInstanceRemovedSignal(SPIRIT_CATCHER_WISP_TAG):Connect(function(p7) -- line: 105
        -- upvalues: p2 (copy)
        local v9 = p2.wispToMaid[p7]

        p2.wispToMaid[p7] = nil

        if v9 ~= nil then
            v9:DoCleaning()
        end
    end)
    default.Client:OnEvent("SpiritExplosion", function(p8) -- line: 117
        -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy)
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
        local fusionCount = p8.fusionCount

        t4.randomSizeOffset = fusionCount ~= 0 and fusionCount == fusionCount and not not fusionCount and 2 or 10

        local fusionCount2 = p8.fusionCount

        t4.randomPositionOffset = fusionCount2 ~= 0 and fusionCount2 == fusionCount2 and not not fusionCount2 and 0.5 or 2
        t4.rotationSpeed = 15
        FancyExplosionController:createExplosion(t4)
    end)
    default.Client:OnEvent("SpiritPossessionStrike", function(p9) -- line: 137
        -- upvalues: p2 (copy)
        return p2:receivePossessionStrike(p9)
    end)
end

function self.watchSpiritProjectile(p10, p11, p12, p13) -- line: 141
    -- upvalues: Maid (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), getSpiritBaseScale (copy), SharedSyncEvents (copy)
    local v10 = if p13 == nil then ReplicatedStorage.Assets.Misc.SpiritCatcherGhost else p13

    if p10.projectileToMaid[p11] == nil and p11.Parent and p11.PrimaryPart then
        local clone = v10:Clone()

        if clone.PrimaryPart then
            local v11 = Maid.new()

            p10.projectileToMaid[p11] = v11
            v11:GiveTask(clone)

            local function v12() -- line: 164
                -- upvalues: p10 (copy), p11 (copy), v11 (copy)
                if p10.projectileToMaid[p11] ~= v11 then
                    return nil
                end

                p10.projectileToMaid[p11] = nil
                v11:DoCleaning()
            end

            v11:GiveTask(p11.Destroying:Connect(v12))
            v11:GiveTask(p11.AncestryChanged:Connect(function() -- line: 176
                -- upvalues: p10 (copy), p11 (copy), v11 (copy), Workspace (copy)
                if p11:IsDescendantOf(Workspace) or p10.projectileToMaid[p11] ~= v11 then
                    return
                end

                p10.projectileToMaid[p11] = nil
                v11:DoCleaning()
            end))
            v11:GiveTask(clone.Destroying:Connect(v12))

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
            local v13 = if p12.Magnitude > 0.001 then p12.Unit else p11.PrimaryPart.CFrame.LookVector
            local PrimaryPartPosition2 = PrimaryPartPosition
            local v14 = PrimaryPartPosition2 - PrimaryPartPosition

            if v14.Magnitude > 0.001 then
                v13 = v14.Unit
            end

            PrimaryPartPosition = PrimaryPartPosition2

            local _CFrame = CFrame
            local v15 = v13

            clone:PivotTo(_CFrame.lookAt(PrimaryPartPosition2, PrimaryPartPosition2 + v15))
            clone.Parent = Workspace

            if p11.Parent then
                p10:hideOriginalVisual(p11, v11)
                p10:watchSpiritTeamMarker(clone, Players:GetPlayerByUserId(p11:GetAttribute("ProjectileShooter")), v11)
                v11:GiveTask(SharedSyncEvents.ProjectileRender:connect(function(p14) -- line: 218
                    -- upvalues: p11 (copy), clone (copy), PrimaryPartPosition (ref), v13 (ref)
                    if p14.projectile ~= p11 then
                        return
                    end

                    local cframePosition = p14.cframe.Position
                    local v16 = cframePosition - PrimaryPartPosition

                    if v16.Magnitude > 0.001 then
                        v13 = v16.Unit
                    end

                    PrimaryPartPosition = cframePosition

                    local _CFrame = CFrame
                    local v17 = v13

                    clone:PivotTo(_CFrame.lookAt(cframePosition, cframePosition + v17))
                end))
                p10:startSpiritAnimations(clone, v11, function(p15) -- line: 223
                    -- upvalues: p10 (copy), v11 (copy)
                    return p10:playSpiritAttackAnimation(p15, v11)
                end, true)

                return
            end

            if p10.projectileToMaid[p11] == v11 then
                p10.projectileToMaid[p11] = nil
                v11:DoCleaning()
            end
        else
            clone:Destroy()
        end
    end

    return nil
end

function self.hideOriginalVisual(_, p17, p18) -- line: 227
    local t5 = {}
    local t6 = {}

    local function v18(p19) -- line: 230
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

    for v19, v20 in Descendants do
        v18(v20, v19 - 1, Descendants)
    end

    p18:GiveTask(p17.DescendantAdded:Connect(v18))
    p18:GiveTask(function() -- line: 254
        -- upvalues: t5 (copy), t6 (copy)
        for v21, v22 in t5 do
            if v21.Parent then
                v21.LocalTransparencyModifier = v22
            end
        end

        for v23, v24 in t6 do
            if v23.Parent then
                v23.Enabled = v24
            end
        end
    end)
end

function self.watchSpirit(p20, p21) -- line: 267
    -- upvalues: Maid (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), SpiritCatcherBalance (copy)
    if p20.spiritToMaid[p21] ~= nil or not p21:IsA("Model") or not p21:IsDescendantOf(Workspace) then
        return nil
    end

    local v25 = Maid.new()
    local v26 = Maid.new()
    local v27

    v25:GiveTask(v26)
    p20.spiritToMaid[p21] = v25

    local function v28() -- line: 284
        -- upvalues: p20 (copy), p21 (copy), v25 (copy)
        if p20.spiritToMaid[p21] ~= v25 then
            return nil
        end

        p20.spiritToMaid[p21] = nil
        v25:DoCleaning()
    end

    v25:GiveTask(p21.Destroying:Connect(v28))
    v25:GiveTask(p21.AncestryChanged:Connect(function() -- line: 296
        -- upvalues: p20 (copy), p21 (copy), v25 (copy), Workspace (copy)
        if p21:IsDescendantOf(Workspace) or p20.spiritToMaid[p21] ~= v25 then
            return
        end

        p20.spiritToMaid[p21] = nil
        v25:DoCleaning()
    end))

    local v29 = p21

    if p21:GetAttribute("SpiritCatcherRig") then
        local v30 = p20:getSpiritSkin(p21:GetAttribute("PlacedByUserId"))

        if v30 ~= nil then
            v30 = v30.spirit
        end

        local v31 = if v30 == nil then v30 else v30:GetAttribute("SpiritCatcherRig")

        if v31 == 0 or v31 ~= v31 or v31 == "" or not v31 then
            v30 = ReplicatedStorage.Assets.Misc.SpiritCatcherGhost
        end

        local clone = v30:Clone()

        v29 = clone
        clone.Name = "SpiritCatcherVisual"
        v25:GiveTask(clone)
        v25:GiveTask(clone.Destroying:Connect(v28))
        p20:hideOriginalVisual(p21, v25)

        local Scale = p21:GetScale()
        local Scale2 = Scale

        clone:ScaleTo(Scale)

        local Pivot = p21:GetPivot()
        local v32 = Pivot
        local v33 = Pivot
        local Pivot2 = Pivot
        local t7 = {
            {
                at = time(),
                transform = Pivot
            }
        }

        clone:PivotTo(Pivot)
        clone.Parent = Workspace
        v25:GiveTask(RunService.RenderStepped:Connect(function() -- line: 330
            -- upvalues: p20 (copy), p21 (copy), v25 (copy), v27 (ref), v29 (ref), Scale2 (ref), v32 (ref), v33 (ref), Pivot2 (ref), t7 (copy), Workspace (copy)
            if not (p21:IsDescendantOf(Workspace) and v29.Parent) then
                if p20.spiritToMaid[p21] == v25 then
                    p20.spiritToMaid[p21] = nil
                    v25:DoCleaning()
                end

                return nil
            end

            local Scale = p21:GetScale()

            if Scale ~= Scale2 then
                Scale2 = Scale
                v29:ScaleTo(Scale2)
            end

            local Pivot = p21:GetPivot()
            local v35 = time()
            local State = p21:GetAttribute("State")

            if not (State == 0 or State == 6 or State == 1 or State == 3 or State == 4) or (Pivot.Position - v32.Position).Magnitude >= 24 then
                v32 = Pivot
                table.clear(t7)
                table.insert(t7, {
                    at = v35,
                    transform = Pivot
                })
                Pivot2 = Pivot
            else
                if Pivot ~= Pivot2 then
                    if v35 - t7[#t7 - 1 + 1].at > 0.25 then
                        table.clear(t7)
                        table.insert(t7, {
                            at = v35 - 0.12,
                            transform = v32
                        })
                    end

                    table.insert(t7, {
                        at = v35,
                        transform = Pivot
                    })
                    Pivot2 = Pivot
                end

                local v36 = v35 - 0.12

                while #t7 > 2 and t7[2].at <= v36 do
                    table.remove(t7, 1)
                end

                local v37 = t7[1]
                local v38 = t7[2]

                v32 = if v38 then v37.transform:Lerp(v38.transform, (math.clamp((v36 - v37.at) / math.max(v38.at - v37.at, 0.001), 0, 1))) else v37.transform
            end

            if v32 ~= v33 then
                v29:PivotTo(v32)
                v33 = v32
            end

            local v45 = v27

            if v45 ~= nil then
                v45()
            end
        end))
    end

    p20:watchSpiritTeamMarker(v29, Players:GetPlayerByUserId(p21:GetAttribute("PlacedByUserId")), v25, p21)

    local t11 = {}

    local function v46(p22) -- line: 396
        -- upvalues: t11 (copy)
        if p22:IsA("BasePart") or p22:IsA("Decal") or p22:IsA("Texture") then
            t11[p22] = p22.Transparency
        end
    end

    for v47, descendant in (v29:GetDescendants()) do
        local _ = v47 - 1

        if descendant:IsA("BasePart") or descendant:IsA("Decal") or descendant:IsA("Texture") then
            t11[descendant] = descendant.Transparency
        end
    end

    v25:GiveTask(v29.DescendantAdded:Connect(v46))

    local v48 = {}

    p20:watchSpiritPossession(p21, v25)

    local function v49() -- line: 410
        -- upvalues: p20 (copy), p21 (copy), v26 (copy), v27 (ref), v29 (ref), t11 (copy), v48 (ref), RunService (copy), SpiritCatcherBalance (copy)
        v27 = nil
        v26:DoCleaning()

        local State = p21:GetAttribute("State")

        if State == 0 or State == 6 or State == 1 or State == 3 then
            for v50, v51 in t11 do
                if v50.Parent then
                    v50.Transparency = v51
                end
            end
        end

        for _, v52 in pairs(v48) do
            v52:Stop(0.1)
        end

        if State == 7 then
            p20:hideOriginalVisual(v29, v26)

            for v54 in t11 do
                if v54.Parent then
                    v54.Transparency = 1
                end
            end
        end

        if State == 1 then
            p20:playSpiritAttackAnimation(v48, v26)
        elseif State == 0 then
            p20:playSpiritIdleAnimation(v48, v26)
        elseif State == 6 then
            local run = v48.run

            if run ~= nil then
                run:Play(0.15)
            end
        elseif State == 3 then
            local v57 = if p21:GetAttribute("LanternSpirit") then v48.run else v48.idle

            if v57 ~= nil then
                v57:Play(0.1)
            end
        end

        if State == 3 then
            local v58 = p20:showWarning(p21, v26, v29)

            if v29 ~= p21 then
                v27 = v58
            elseif v58 then
                v26:GiveTask(RunService.RenderStepped:Connect(v58))
            end
        elseif (State == 0 or State == 6) and p21:GetAttribute("LanternSpirit") then
            p20:fadeIdleSpirit(p21, t11, v26)
        elseif State == 4 then
            local v59 = v29

            p20:fadeSpirit(v59, SpiritCatcherBalance.RecallTravelSeconds, v26)
        elseif State == 2 or State == 5 then
            local v60 = v29

            p20:fadeSpirit(v60, SpiritCatcherBalance.FadeSeconds, v26)
        end
    end

    v25:GiveTask(p21:GetAttributeChangedSignal("State"):Connect(v49))
    v25:GiveTask(p21:GetPropertyChangedSignal("PrimaryPart"):Connect(v49))
    v49()
    p20:startSpiritAnimations(v29, v25, function(p23) -- line: 465
        -- upvalues: v48 (ref), v49 (copy)
        v48 = p23
        v49()
    end)
end

function self.receivePossessionStrike(p24, p25, p26) -- line: 470
    local v61 = p26
    local v62 = p26

    if p26 == nil then
        v61 = 0
        v62 = 0
    end

    local spirit = p25.spirit

    if spirit ~= nil then
        spirit = spirit:IsA("Model")
    end

    local v63 = not spirit

    if not v63 then
        local target = p25.target

        if target ~= nil then
            target = target:IsA("Model")
        end

        v63 = not target
    end

    if v63 then
        return nil
    end

    p24:watchSpirit(p25.spirit)

    local v64 = p24.possessionStrikeHandlers[p25.spirit]

    if v64 then
        v64(p25)
    elseif v62 < 10 then
        task.delay(0.1, function() -- line: 496
            -- upvalues: v61 (ref), p24 (copy), p25 (copy)
            return p24:receivePossessionStrike(p25, v61 + 1)
        end)
    end
end

function self.createPossessionGhost(p27, p28, p29) -- line: 501
    -- upvalues: Maid (copy), ReplicatedStorage (copy), Workspace (copy), getSpiritBaseScale (copy)
    local v65 = Maid.new()
    local v66 = p27:getSpiritSkin(p28:GetAttribute("PlacedByUserId"))

    if v66 ~= nil then
        v66 = v66.spirit
    end

    if v66 == nil then
        v66 = ReplicatedStorage.Assets.Misc.SpiritCatcherGhost
    end

    local clone = v66:Clone()

    if clone.PrimaryPart then
        clone.Name = "PossessionGhost"
        v65:GiveTask(clone)
        p29:GiveTask(v65)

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
        p27:startSpiritAnimations(clone, v65, function(p30) -- line: 532
            local run = p30.run

            if run ~= nil then
                run = run:Play(0.1)
            end

            return run
        end, true)

        return {
            model = clone,
            maid = v65
        }
    end

    clone:Destroy()

    return nil
end

function self.watchSpiritPossession(p31, p32, p33) -- line: 544
    -- upvalues: AudioCategory (copy), AudioManager (copy), Maid (copy), RunService (copy), TweenService (copy), Workspace (copy), SpiritCatcherBalance (copy), GameSound (copy)
    local t12 = {}
    local v67 = Maid.new()
    local v68 = v67

    p33:GiveTask(v67)

    local Highlight, Value
    local n1 = 0
    local remainingCount

    local function v69(p34) -- line: 558
        -- upvalues: p31 (copy), t12 (copy), v68 (ref), Highlight (ref), Value (ref), TweenService (copy)
        local v70 = p34 ~= nil and p34

        for _, v71 in t12 do
            if v70 then
                p31:fadeSpirit(v71.model, 0.2, v71.maid)
                task.delay(0.2, function() -- line: 554
                    -- upvalues: v71 (copy)
                    return v71.maid:DoCleaning()
                end)
            else
                v71.maid:DoCleaning()
            end
        end

        table.clear(t12)

        local v72 = v68

        if v70 then
            local v73 = Highlight

            if v73 ~= nil then
                v73 = v73.Parent
            end

            v70 = v73
        end

        if v70 then
            local v74 = TweenService:Create(Highlight, TweenInfo.new(0.2), {
                FillTransparency = 1,
                OutlineTransparency = 1
            })

            v74:Play()
            v72:GiveTask(function() -- line: 585
                -- upvalues: v74 (copy)
                v74:Cancel()
                v74:Destroy()
            end)
            task.delay(0.2, function() -- line: 589
                -- upvalues: v72 (copy)
                return v72:DoCleaning()
            end)
        else
            v72:DoCleaning()
        end

        Highlight = nil
        Value = nil
    end

    p33:GiveTask(function() -- line: 598
        -- upvalues: v69 (copy)
        return v69()
    end)

    local function v75(p35) -- line: 601
        local PrimaryPart = p35.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.Position
        end

        if PrimaryPart == nil then
            PrimaryPart = p35:GetPivot().Position
        end

        return PrimaryPart
    end

    local function v76(p36, p37) -- line: 612
        -- upvalues: Workspace (copy), SpiritCatcherBalance (copy)
        local v77 = Workspace:GetServerTimeNow() * SpiritCatcherBalance.PossessionOrbitSpeed + p37

        return p36 + Vector3.new(math.cos(v77) * SpiritCatcherBalance.PossessionOrbitRadius, SpiritCatcherBalance.PossessionOrbitHeight + math.sin(v77 * 2) * 0.25, math.sin(v77) * SpiritCatcherBalance.PossessionOrbitRadius)
    end

    local function v82(p38) -- line: 618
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

        local v83

        if #t12 > p38.remainingCount then
            local v84 = #t12

            v83 = t12[v84]
            t12[v84] = nil
        end

        local v85 = v83 or p31:createPossessionGhost(p32, p33)

        if not v85 then
            return nil
        end

        local v86 = if v83 == nil then v83 else v83.model:GetPivot().Position

        if v86 == nil then
            local position = p38.position
            local v89 = (p38.strike - 1) * 3.141592653589793 * 2 / math.max(1, p38.remainingCount + 1)
            local v90 = Workspace:GetServerTimeNow() * SpiritCatcherBalance.PossessionOrbitSpeed + v89

            v86 = position + Vector3.new(math.cos(v90) * SpiritCatcherBalance.PossessionOrbitRadius, SpiritCatcherBalance.PossessionOrbitHeight + math.sin(v90 * 2) * 0.25, math.sin(v90) * SpiritCatcherBalance.PossessionOrbitRadius)
        end

        v85.model.Name = "PossessionStrike"

        for _, descendant in v85.model:GetDescendants() do
            if descendant:IsA("BasePart") then
                descendant.LocalTransparencyModifier = 0
            end
        end

        v85.model:PivotTo(CFrame.new(v86))

        local v96 = math.clamp(p38.startedAt + SpiritCatcherBalance.PossessionStrikeSeconds - ServerTimeNow, 0.06, SpiritCatcherBalance.PossessionStrikeSeconds)
        local n2 = 0
        local v97 = false

        v85.maid:GiveTask(RunService.RenderStepped:Connect(function(p39) -- line: 665
            -- upvalues: p38 (copy), v85 (copy), v86 (ref), v96 (copy), n2 (ref), v97 (ref), p31 (copy), p32 (copy), AudioCategory (copy), AudioManager (copy), TweenService (copy), Workspace (copy), GameSound (copy)
            local State = p32:GetAttribute("State")
            local v98 = not p38.target:IsDescendantOf(Workspace) or not v85.model.Parent
            local v99

            if v98 then
                v99 = v98
            else
                local Humanoid = p38.target:FindFirstChildOfClass("Humanoid")

                if Humanoid ~= nil then
                    Humanoid = Humanoid.Health
                end

                if Humanoid == nil then
                    Humanoid = 1
                end

                local v100 = Humanoid <= 0

                v99 = v100 or State == 5 or State == 4
            end

            if v99 then
                v85.maid:DoCleaning()

                return nil
            end

            n2 += p39

            local v102 = math.clamp(n2 / v96, 0, 1)
            local target = p38.target
            local PrimaryPart = target.PrimaryPart

            if PrimaryPart ~= nil then
                PrimaryPart = PrimaryPart.Position
            end

            if PrimaryPart == nil then
                PrimaryPart = target:GetPivot().Position
            end

            local v106 = v86:Lerp(PrimaryPart, v102 * v102) + Vector3.new(0, math.sin(v102 * 3.141592653589793) * 0.7, 0)
            local v107 = PrimaryPart - v106

            v85.model:PivotTo(if v107.Magnitude > 0.01 then CFrame.lookAt(v106, PrimaryPart) else CFrame.new(v106))

            if v102 < 1 or v97 then
                return nil
            end

            v97 = true

            local v108 = p38.remainingCount == 0
            local v109 = if v108 then 0.16 else 0.1

            p31:fadeSpirit(v85.model, v109, v85.maid)

            local Part = Instance.new("Part")

            Part.Name = "PossessionBurst"
            Part.Shape = Enum.PartType.Ball
            Part.Anchored = true
            Part.CanCollide = false
            Part.CanTouch = false
            Part.CanQuery = false
            Part.Material = Enum.Material.Neon

            local Descendants = v85.model:GetDescendants()

            local function v110(p40) -- line: 710
                return p40:IsA("BasePart") and p40.Transparency < 0.9
            end

            local v111

            for v112, v113 in Descendants do
                local _ = v112 - 1

                if v110(v113) == true then
                    v111 = v113
                    break
                end

                v111 = nil
            end

            if v111 ~= nil then
                v111 = v111.Color
            end

            Part.Color = if v111 == nil then Color3.fromRGB(111, 238, 255) else v111
            Part.Transparency = v108 and 0.25 or 0.45
            Part.Size = Vector3.new(1, 1, 1)
            Part.Position = PrimaryPart
            Part.Parent = Workspace
            v85.maid:GiveTask(Part)

            local v114 = TweenInfo.new(v109)
            local t13 = {
                Size = Vector3.new(1, 1, 1) * (v108 and 3.5 or 2)
            }

            t13.Transparency = 1

            local v115 = TweenService:Create(Part, v114, t13)

            v115:Play()
            v85.maid:GiveTask(function() -- line: 747
                -- upvalues: v115 (copy)
                v115:Cancel()
                v115:Destroy()
            end)

            local v116 = p31:getSpiritSkin(p32:GetAttribute("PlacedByUserId"))

            if v116 ~= nil then
                v116 = v116.sounds

                if v116 ~= nil then
                    v116 = v116.explosion
                end
            end

            if v116 == nil then
                v116 = GameSound.SPIRIT_EXPLODE
            end

            AudioManager:playAudio(v116, {
                rollOffMaxDistance = 60,
                position = PrimaryPart,
                category = AudioCategory.EFFECTS,
                volumeMultiplier = v108 and 0.65 or 0.35
            })
            task.delay(v109, function() -- line: 769
                -- upvalues: v85 (copy)
                return v85.maid:DoCleaning()
            end)
        end))
    end

    p31.possessionStrikeHandlers[p32] = v82
    p33:GiveTask(function() -- line: 777
        -- upvalues: p31 (copy), p32 (copy)
        local possessionStrikeHandlers = p31.possessionStrikeHandlers
        local v117 = possessionStrikeHandlers[p32] ~= nil

        possessionStrikeHandlers[p32] = nil

        return v117
    end)
    p33:GiveTask(RunService.RenderStepped:Connect(function() -- line: 786
        -- upvalues: p31 (copy), p32 (copy), p33 (copy), t12 (copy), v68 (ref), Highlight (ref), Value (ref), remainingCount (ref), v69 (copy), Maid (copy), Workspace (copy), SpiritCatcherBalance (copy)
        local ServerTimeNow = Workspace:GetServerTimeNow()
        local ExpiresAt = p32:GetAttribute("ExpiresAt")
        local State = p32:GetAttribute("State")
        local PossessionTarget = p32:FindFirstChild("PossessionTarget")
        local v118 = if PossessionTarget == nil then PossessionTarget else PossessionTarget:IsA("ObjectValue")

        if v118 then
            local Value = PossessionTarget.Value

            if Value ~= nil then
                Value = Value:IsA("Model")
            end

            v118 = Value
        end

        local Value2 = if v118 then PossessionTarget.Value else nil
        local v119 = State ~= 7
        local v120

        if v119 then
            v120 = v119
        else
            local v121 = not (if Value2 == nil then Value2 else Value2:IsDescendantOf(Workspace))

            if v121 then
                v120 = v121
            else
                local v122 = ExpiresAt ~= nil and ExpiresAt <= ServerTimeNow

                if v122 then
                    v120 = v122
                else
                    local Humanoid = Value2:FindFirstChildOfClass("Humanoid")

                    if Humanoid ~= nil then
                        Humanoid = Humanoid.Health
                    end

                    if Humanoid == nil then
                        Humanoid = 1
                    end

                    v120 = Humanoid <= 0
                end
            end
        end

        if v120 then
            if Value then
                v69(State == 2 or ExpiresAt ~= nil and ExpiresAt <= ServerTimeNow)
            end

            return nil
        end

        if Value ~= Value2 then
            v69()
            Value = Value2
            v68 = Maid.new()
            p33:GiveTask(v68)
            Highlight = Instance.new("Highlight")
            Highlight.Name = "SpiritPossessionMarker"
            Highlight.Adornee = Value
            Highlight.FillColor = Color3.fromRGB(77, 223, 255)
            Highlight.OutlineColor = Color3.fromRGB(171, 249, 255)
            Highlight.DepthMode = Enum.HighlightDepthMode.Occluded
            Highlight.Parent = Value
            v68:GiveTask(Highlight)
        end

        local _math = math
        local _math2 = math
        local FusionCount = p32:GetAttribute("FusionCount")

        if FusionCount == nil then
            FusionCount = 0
        end

        local v126 = remainingCount

        if v126 == nil then
            v126 = 3
        end

        local v127 = _math2.min(FusionCount, v126)
        local v128 = _math.clamp(v127, 0, 3)

        while v128 < #t12 do
            local v129 = #t12
            local v130 = t12[v129]

            t12[v129] = nil

            if v130 ~= nil then
                v130.maid:DoCleaning()
            end
        end

        while true do
            if #t12 < v128 then
                local v131 = p31:createPossessionGhost(p32, p33)

                if v131 then
                    local t15 = {}

                    for v132, v133 in v131 do
                        t15[v132] = v133
                    end

                    t15.phase = #t12 * 3.141592653589793 * 2 / v128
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

        local v134 = ExpiresAt - ServerTimeNow
        local v135 = _math3.clamp(v134, 0, 1)
        local v136 = if v135 < 1 then (1 - v135) * (math.sin(ServerTimeNow * 18) * 0.2 + 0.6) else 0

        if Highlight then
            Highlight.FillTransparency = v136 * 0.15 + 0.85
            Highlight.OutlineTransparency = v136 * 0.8 + 0.2
        end

        local Value3 = Value
        local PrimaryPart = Value3.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.Position
        end

        if PrimaryPart == nil then
            PrimaryPart = Value3:GetPivot().Position
        end

        for _, v139 in t12 do
            local v141 = math.clamp((ServerTimeNow - v139.arrivedAt) / 0.25, 0, 1)
            local from, phase = v139.from, v139.phase
            local v142 = Workspace:GetServerTimeNow() * SpiritCatcherBalance.PossessionOrbitSpeed + phase
            local v147 = from:Lerp(PrimaryPart + Vector3.new(math.cos(v142) * SpiritCatcherBalance.PossessionOrbitRadius, SpiritCatcherBalance.PossessionOrbitHeight + math.sin(v142 * 2) * 0.25, math.sin(v142) * SpiritCatcherBalance.PossessionOrbitRadius), 1 - (1 - v141) * (1 - v141))
            local CurrentCamera = Workspace.CurrentCamera
            local v148 = if CurrentCamera then Vector3.new(CurrentCamera.CFrame.X, v147.Y, CurrentCamera.CFrame.Z) else PrimaryPart

            v139.model:PivotTo(if (v148 - v147).Magnitude > 0.01 then CFrame.lookAt(v147, v148) else CFrame.new(v147))

            for _, descendant in v139.model:GetDescendants() do
                if descendant:IsA("BasePart") then
                    descendant.LocalTransparencyModifier = v136 * 0.65
                end
            end
        end
    end))
end

function self.watchSpiritTeamMarker(_, p42, p43, p44, p45) -- line: 908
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

    local function v149() -- line: 936
        -- upvalues: p43 (copy), p45 (copy), BillboardGui (copy), Frame (copy), KnitClient (copy), Players (copy)
        local v150 = KnitClient.Controllers.TeamController:getPlayerTeam(p43)
        local v151 = p45

        if p45 ~= nil then
            v151 = p45:GetAttribute("State")
        end

        BillboardGui.Enabled = p43.Parent == Players and v150 ~= nil and v151 ~= 2 and v151 ~= 5 and v151 ~= 7 and v151 ~= 4

        if v150 ~= nil then
            v150 = v150.color
        end

        Frame.BackgroundColor3 = if v150 == nil then Color3.new(1, 1, 1) else v150
    end

    p44:GiveTask(p43:GetAttributeChangedSignal("Team"):Connect(v149))
    p44:GiveTask(p43.AncestryChanged:Connect(v149))

    if p45 then
        p44:GiveTask(p45:GetAttributeChangedSignal("State"):Connect(v149))
    end

    local v153 = ClientStore.changed:connect(function(p46, p47) -- line: 959
        -- upvalues: v149 (copy)
        if p46.Game.teams ~= p47.Game.teams then
            v149()
        end
    end)

    p44:GiveTask(function() -- line: 964
        -- upvalues: v153 (copy)
        return v153:disconnect()
    end)
    v149()
end

function self.startSpiritAnimations(p48, p49, p50, p51, p52) -- line: 969
    -- upvalues: RunService (copy), Workspace (copy)
    local v154 = p52
    local v155 = p52

    if p52 == nil then
        v154 = false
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
        p51(p48:setupSpiritAnimationTracks(p49, p50, v155))

        return nil
    end

    p50:GiveTask(RunService.Heartbeat:Once(function() -- line: 984
        -- upvalues: v154 (ref), p48 (copy), p49 (copy), p50 (copy), p51 (copy), Workspace (copy)
        if not p49:IsDescendantOf(Workspace) then
            return nil
        end

        p51(p48:setupSpiritAnimationTracks(p49, p50, v154))
    end))
end

function self.fadeIdleSpirit(_, p54, p55, p56) -- line: 991
    -- upvalues: RunService (copy), Workspace (copy), SpiritCatcherBalance (copy), getSpiritLifetimeTransparency (copy)
    local function v157() -- line: 992
        -- upvalues: p54 (copy), p55 (copy), Workspace (copy), SpiritCatcherBalance (copy), getSpiritLifetimeTransparency (copy)
        local ExpiresAt = p54:GetAttribute("ExpiresAt")

        if ExpiresAt == nil then
            return nil
        end

        local SpawnedAt = p54:GetAttribute("SpawnedAt")
        local v158 = if SpawnedAt == nil then SpiritCatcherBalance.SpiritLifespan else ExpiresAt - SpawnedAt
        local ServerTimeNow = Workspace:GetServerTimeNow()

        for v159, v160 in p55 do
            if v159.Parent then
                v159.Transparency = getSpiritLifetimeTransparency(v160, ExpiresAt, v158, ServerTimeNow)
            end
        end
    end

    local n3 = 0

    p56:GiveTask(RunService.Heartbeat:Connect(function(p57) -- line: 1008
        -- upvalues: v157 (copy), n3 (ref), SpiritCatcherBalance (copy)
        n3 += p57

        if n3 < SpiritCatcherBalance.PollInterval then
            return nil
        end

        n3 %= SpiritCatcherBalance.PollInterval
        v157()
    end))
    v157()
end

function self.setupSpiritAnimationTracks(_, p59, p60, p61) -- line: 1018
    -- upvalues: AnimationType (copy), GameAnimationUtil (copy)
    local v163 = p61 ~= nil and p61
    local AnimationController = p59:FindFirstChildOfClass("AnimationController")

    if not AnimationController then
        AnimationController = Instance.new("AnimationController")
        AnimationController.Parent = p59
        p60:GiveTask(AnimationController)
    end

    local Animator = AnimationController:FindFirstChildOfClass("Animator")
    local Animator2 = Animator

    if not Animator then
        local Animator = Instance.new("Animator")

        Animator2 = Animator
        Animator.Parent = AnimationController
        p60:GiveTask(Animator)
    end

    local function v164(p62, p63, p64) -- line: 1034
        -- upvalues: p60 (copy), Animator2 (ref), GameAnimationUtil (copy)
        local v165 = p63 == nil or p63
        local Animation = Instance.new("Animation")

        Animation.AnimationId = GameAnimationUtil:getAssetId(p62)
        p60:GiveTask(Animation)

        local function v166() -- line: 1041
            -- upvalues: Animation (copy), Animator2 (ref)
            return Animator2:LoadAnimation(Animation)
        end

        local ok, result = pcall(v166)

        if not ok then
            return nil
        end

        result.Looped = v165

        if p64 ~= nil then
            result.Priority = p64
        end

        p60:GiveTask(result)

        return result
    end

    local SpiritCatcherWispRig = p59:GetAttribute("SpiritCatcherWispRig")

    if SpiritCatcherWispRig ~= 0 and SpiritCatcherWispRig == SpiritCatcherWispRig and SpiritCatcherWispRig ~= "" and SpiritCatcherWispRig then
        return {
            idle = v164(AnimationType.SPIRIT_CATCHER_WISP_IDLE, true, Enum.AnimationPriority.Idle)
        }
    end

    local SpiritCatcherRig = p59:GetAttribute("SpiritCatcherRig")
    local t16, v167, v168

    if SpiritCatcherRig == 0 then
        v168 = true
    elseif SpiritCatcherRig ~= SpiritCatcherRig or SpiritCatcherRig == "" then
        v168 = true
    elseif SpiritCatcherRig then
        t16 = {}

        if not v163 then
            v167 = v164(AnimationType.SPIRIT_CATCHER_IDLE, true, Enum.AnimationPriority.Idle)
        end

        v168 = false
    else
        v168 = true
    end

    if v168 then
        return {
            idle = v164(AnimationType.ROBLOX_GHOST_FLOATING),
            run = v164(AnimationType.ROBLOX_GHOST_RUN)
        }
    end

    t16.idle = v167
    t16.run = v164(AnimationType.SPIRIT_CATCHER_FLIGHT, true, Enum.AnimationPriority.Movement)
    t16.launch = v164(AnimationType.SPIRIT_CATCHER_LAUNCH, false, Enum.AnimationPriority.Action)

    if v163 then
        t16.spin = nil
        t16.somersault = nil
    else
        t16.spin = v164(AnimationType.SPIRIT_CATCHER_IDLE_SPIN, false, Enum.AnimationPriority.Action)
        t16.somersault = v164(AnimationType.SPIRIT_CATCHER_IDLE_SOMERSAULT, false, Enum.AnimationPriority.Action)
    end

    return t16
end

function self.playSpiritIdleAnimation(_, p66, p67) -- line: 1075
    -- upvalues: RunService (copy)
    local idle = p66.idle

    if idle ~= nil then
        idle:Play(0.15)
    end

    if not p66.spin and not p66.somersault then
        return nil
    end

    local v169 = time() + math.random(6, 10)
    local v170
    local n4 = 0

    p67:GiveTask(RunService.Heartbeat:Connect(function() -- line: 1086
        -- upvalues: p66 (copy), v169 (ref), v170 (ref), n4 (ref)
        local v171 = time()

        if v170 then
            if not (v170.IsPlaying and v171 < n4) then
                v170:Stop(0.15)
                v170 = nil

                local idle = p66.idle

                if idle ~= nil then
                    idle:Play(0.15)
                end

                v169 = v171 + math.random(8, 14)
            end

            return nil
        end

        if v171 < v169 then
            return nil
        end

        v170 = if math.random(0, 1) == 0 then p66.spin or p66.somersault else p66.somersault or p66.spin

        if not v170 then
            return nil
        end

        local idle = p66.idle

        if idle ~= nil then
            idle:Stop(0.15)
        end

        v170:Play(0.15)
        n4 = v171 + math.max(v170.Length, 2) + 0.25
    end))
end

function self.playSpiritAttackAnimation(_, p69, p70) -- line: 1117
    -- upvalues: RunService (copy)
    if not p69.launch then
        local run = p69.run

        if run ~= nil then
            run:Play(0.1)
        end

        return nil
    end

    local launch = p69.launch

    launch:Play(0.05)

    local n5 = 0
    local connection

    connection = RunService.Heartbeat:Connect(function(p71) -- line: 1129
        -- upvalues: p69 (copy), launch (copy), n5 (ref), connection (ref)
        n5 += p71

        local IsPlaying = launch.IsPlaying
        local v172 = if IsPlaying then n5 < math.max(launch.Length, 0.6666666666666666) + 0.1 else nil

        if IsPlaying and v172 then
            return nil
        end

        connection:Disconnect()
        launch:Stop(0.1)

        local run = p69.run

        if run ~= nil then
            run:Play(0.1)
        end
    end)
    p70:GiveTask(connection)
end

function self.fadeSpirit(_, p73, p74, p75) -- line: 1143
    -- upvalues: TweenService (copy)
    for _, descendant in p73:GetDescendants() do
        if descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") or descendant:IsA("Beam") then
            descendant.Enabled = false
        end

        if descendant:IsA("BasePart") or descendant:IsA("Decal") or descendant:IsA("Texture") then
            local v174 = TweenService:Create(descendant, TweenInfo.new(p74, Enum.EasingStyle.Quad), {
                Transparency = 1
            })

            v174:Play()
            p75:GiveTask(function() -- line: 1155
                -- upvalues: v174 (copy)
                v174:Cancel()
                v174:Destroy()
            end)
        end
    end
end

function self.showWarning(_, p77, p78, p79) -- line: 1161
    -- upvalues: Workspace (copy), getSpiritBurstStats (copy)
    local v175 = p79
    local v176 = p79

    if p79 == nil then
        v175 = p77
        v176 = p77
    end

    local PrimaryPart = p77.PrimaryPart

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
    p78:GiveTask(Part)

    local CylinderHandleAdornment = Instance.new("CylinderHandleAdornment")

    CylinderHandleAdornment.Adornee = Part
    CylinderHandleAdornment.CFrame = CFrame.Angles(1.5707963267948966, 0, 0)
    CylinderHandleAdornment.Height = 0.08
    CylinderHandleAdornment.Color3 = Color3.fromRGB(255, 157, 86)
    CylinderHandleAdornment.AlwaysOnTop = false
    CylinderHandleAdornment.ZIndex = 1
    CylinderHandleAdornment.Parent = Part

    local Highlight = Instance.new("Highlight")

    Highlight.Adornee = v176
    Highlight.FillColor = CylinderHandleAdornment.Color3
    Highlight.OutlineColor = Color3.fromRGB(255, 223, 164)
    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded
    Highlight.Parent = v176
    p78:GiveTask(Highlight)

    local function v177() -- line: 1194
        -- upvalues: v175 (ref), p77 (copy), PrimaryPart (copy), Part (copy), CylinderHandleAdornment (copy), Highlight (copy), Workspace (copy), getSpiritBurstStats (copy)
        if not (p77.Parent and PrimaryPart.Parent) then
            return nil
        end

        local FusionCount = p77:GetAttribute("FusionCount")

        if FusionCount == nil then
            FusionCount = 1
        end

        local radius = getSpiritBurstStats(FusionCount).radius
        local v179 = (math.sin(Workspace:GetServerTimeNow() * 18) + 1) / 2
        local Position = v175:GetPivot().Position

        Part.CFrame = CFrame.new(Position - Vector3.new(0, 2.8, 0))
        CylinderHandleAdornment.Radius = radius
        CylinderHandleAdornment.InnerRadius = math.max(0, radius - 0.45 - v179 * 0.25)
        CylinderHandleAdornment.Transparency = v179 * 0.35 + 0.15
        Highlight.FillTransparency = v179 * 0.35 + 0.55
        Highlight.OutlineTransparency = v179 * 0.45
    end

    v177()

    return v177
end

function self.getSpiritSkin(_, p81) -- line: 1216
    -- upvalues: KnitClient (copy), Players (copy)
    local v181 = if type(p81) == "number" then Players:GetPlayerByUserId(p81) else nil

    if not v181 then
        return nil
    end

    local v182 = KnitClient.Controllers.KitSkinController:getPlayerKitSkinMeta(v181)

    if v182 ~= nil then
        v182 = v182.spiritCatcher
    end

    return v182
end

function self.watchWisp(p82, p83) -- line: 1231
    -- upvalues: Maid (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), SpiritCatcherBalance (copy), getSpiritLifetimeTransparency (copy), getSpiritWispPosition (copy)
    if not p83:IsA("BasePart") or p82.wispToMaid[p83] ~= nil or not p83:IsDescendantOf(Workspace) then
        return nil
    end

    local OwnerUserId = p83:GetAttribute("OwnerUserId")
    local OwnerUserId2 = OwnerUserId

    if OwnerUserId == Players.LocalPlayer.UserId then
        local v183 = p82:getSpiritSkin(OwnerUserId)

        if v183 ~= nil then
            v183 = v183.wisp
        end

        local clone = (v183 or ReplicatedStorage.Assets.Misc.SpiritCatcherWisp):Clone()

        if clone.PrimaryPart then
            local v184 = Maid.new()

            p82.wispToMaid[p83] = v184
            v184:GiveTask(clone)

            local function v185() -- line: 1263
                -- upvalues: p82 (copy), p83 (copy), v184 (copy)
                if p82.wispToMaid[p83] ~= v184 then
                    return nil
                end

                p82.wispToMaid[p83] = nil
                v184:DoCleaning()
            end

            v184:GiveTask(p83.Destroying:Connect(v185))
            v184:GiveTask(p83.AncestryChanged:Connect(function() -- line: 1275
                -- upvalues: p82 (copy), p83 (copy), v184 (copy), Workspace (copy)
                if p83:IsDescendantOf(Workspace) or p82.wispToMaid[p83] ~= v184 then
                    return
                end

                p82.wispToMaid[p83] = nil
                v184:DoCleaning()
            end))
            v184:GiveTask(clone.Destroying:Connect(v185))

            local LocalTransparencyModifier = p83.LocalTransparencyModifier

            p83.LocalTransparencyModifier = 1
            v184:GiveTask(function() -- line: 1284
                -- upvalues: p83 (copy), LocalTransparencyModifier (copy)
                if p83.Parent then
                    p83.LocalTransparencyModifier = LocalTransparencyModifier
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
            clone:PivotTo(CFrame.new(p83.Position))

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
            local v186 = if if Wisp_Outline == nil then Wisp_Outline else Wisp_Outline:IsA("BasePart") then Wisp_Outline.Color else Color3.fromRGB(41, 60, 236)

            Trail.Color = ColorSequence.new(v186:Lerp(Color3.new(1, 1, 1), 0.75), v186)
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

            PointLight.Color = v186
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

            local function v187(p84, p85, p86) -- line: 1369
                -- upvalues: BillboardGui (copy), ParticleEmitter (ref)
                local ImageLabel = Instance.new("ImageLabel")

                ImageLabel.Name = p84
                ImageLabel.BackgroundTransparency = 1
                ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
                ImageLabel.Position = UDim2.fromScale(0.5, 0.5)
                ImageLabel.Size = UDim2.fromScale(p85, p85)
                ImageLabel.Image = ParticleEmitter
                ImageLabel.ImageColor3 = p86
                ImageLabel.Parent = BillboardGui

                return ImageLabel
            end

            local v188 = v187("Halo", 1, v186:Lerp(Color3.new(1, 1, 1), 0.2))
            local v189 = v187("PaleCore", 0.45, v186:Lerp(Color3.new(1, 1, 1), 0.85))

            clone.Parent = Workspace

            local Position = p83.Position
            local WispSpawnedAt, ExpiresAt
            local n6 = 0
            local t19
            local v190 = true
            local v191 = true

            local function v192() -- line: 1391
                -- upvalues: p83 (copy), OwnerUserId2 (ref), WispSpawnedAt (ref), ExpiresAt (ref), n6 (ref), t19 (ref), v190 (ref), v191 (ref)
                local WispSpawnPosition = p83:GetAttribute("WispSpawnPosition")
                local WispSpawnedAt2 = p83:GetAttribute("WispSpawnedAt")
                local WispSeed = p83:GetAttribute("WispSeed")
                local ExpiresAt2 = p83:GetAttribute("ExpiresAt")

                OwnerUserId2 = p83:GetAttribute("OwnerUserId")

                if type(WispSpawnedAt2) ~= "number" then
                    WispSpawnedAt2 = nil
                end

                WispSpawnedAt = WispSpawnedAt2

                if type(ExpiresAt2) ~= "number" then
                    ExpiresAt2 = nil
                end

                ExpiresAt = ExpiresAt2
                n6 = if type(WispSeed) == "number" then WispSeed else 0

                if typeof(WispSpawnPosition) == "Vector3" and WispSpawnedAt ~= nil and type(WispSeed) == "number" then
                    t19 = {
                        origin = WispSpawnPosition,
                        seed = WispSeed
                    }
                else
                    t19 = nil
                end

                v190 = true
                v191 = true
            end

            for _, v193 in { "WispSpawnPosition", "WispSpawnedAt", "WispSeed", "ExpiresAt", "OwnerUserId" } do
                v184:GiveTask(p83:GetAttributeChangedSignal(v193):Connect(v192))
            end

            v184:GiveTask(p83:GetPropertyChangedSignal("Position"):Connect(function() -- line: 1410
                -- upvalues: p83 (copy), Position (ref), v190 (ref), v191 (ref)
                Position = p83.Position
                v190 = true
                v191 = true
            end))
            v192()

            local n7 = 1
            local n8 = 0
            local n9 = 0
            local v195, idle

            p82:startSpiritAnimations(clone, v184, function(p87) -- line: 1421
                -- upvalues: v195 (ref), idle (ref)
                idle = p87.idle

                local idle2 = idle

                if idle2 ~= nil then
                    idle2:Play(0.15, 1, v195 == false and 0 or 1)
                end
            end)

            local function v196(p88) -- line: 1428
                -- upvalues: p83 (copy), OwnerUserId2 (ref), clone (copy), t17 (copy), t18 (copy), Trail (copy), PointLight (copy), BillboardGui (copy), v188 (copy), v189 (copy), Position (ref), WispSpawnedAt (ref), ExpiresAt (ref), n6 (ref), t19 (ref), v190 (ref), v191 (ref), n7 (ref), n8 (ref), n9 (ref), v195 (ref), idle (ref), Players (copy), Workspace (copy), SpiritCatcherBalance (copy), getSpiritLifetimeTransparency (copy), getSpiritWispPosition (copy)
                local v197 = if p88 == nil then 0 else p88

                if not p83.Parent then
                    return nil
                end

                local CurrentCamera = Workspace.CurrentCamera
                local v198 = not CurrentCamera or (CurrentCamera.CFrame.Position - Position).Magnitude <= BillboardGui.MaxDistance

                if v195 ~= v198 then
                    v195 = v198

                    local idle2 = idle

                    if idle2 ~= nil then
                        idle2:AdjustSpeed(v198 and 1 or 0)
                    end

                    v190 = true
                    v191 = true
                end

                n8 += v197
                n9 += v197

                if not v198 and not v190 and n9 < 0.2 then
                    return nil
                end

                n9 %= 0.2

                local ServerTimeNow = Workspace:GetServerTimeNow()
                local v199 = if WispSpawnedAt == nil then 0 else math.max(0, ServerTimeNow - WispSpawnedAt)
                local v201 = if t19 then getSpiritWispPosition(t19.origin, Position, v199, t19.seed) else Position

                CurrentCamera = CurrentCamera and Vector3.new(CurrentCamera.CFrame.X, v201.Y, CurrentCamera.CFrame.Z) - v201
                clone:PivotTo((if not (CurrentCamera and CurrentCamera.Magnitude > 0.01) then CFrame.new(v201) else CFrame.lookAt(v201, v201 + CurrentCamera)) * CFrame.Angles(0, 0, math.sin(v199 * 3 + n6) * 0.1))

                if v191 then
                    Trail:Clear()
                    v191 = false
                end

                if n8 >= 0.1 or v190 then
                    n8 %= 0.1

                    if ExpiresAt ~= nil then
                        for v204, v205 in t17 do
                            v204.Transparency = getSpiritLifetimeTransparency(v205, ExpiresAt, SpiritCatcherBalance.WispLifetime, ServerTimeNow)
                        end

                        n7 = 1 - getSpiritLifetimeTransparency(0, ExpiresAt, SpiritCatcherBalance.WispLifetime, ServerTimeNow)
                    end

                    if v198 then
                        Trail.Transparency = NumberSequence.new({
                            NumberSequenceKeypoint.new(0, 1 - n7 * 0.55),
                            NumberSequenceKeypoint.new(1, 1)
                        })
                    end
                end

                v190 = false
                Trail.Enabled = v198 and n7 > 0.02
                BillboardGui.Enabled = v198 and n7 > 0.02

                local v206

                if v198 then
                    if n7 > 0.02 then
                        local OwnerUserId = OwnerUserId2

                        v206 = OwnerUserId == Players.LocalPlayer.UserId
                    else
                        v206 = false
                    end
                else
                    v206 = v198
                end

                PointLight.Enabled = v206

                for v207, v208 in t18 do
                    v207.Enabled = v208 and v198 and n7 > 0.02
                end

                if not v198 then
                    return nil
                end

                local v210 = (math.sin(ServerTimeNow * 4 + n6) + 1) / 2

                v188.ImageTransparency = 1 - (v210 * 0.12 + 0.45) * n7
                v189.ImageTransparency = 1 - (v210 * 0.08 + 0.2) * n7
                PointLight.Brightness = (v210 * 0.4 + 0.6) * n7
            end

            v184:GiveTask(RunService.Heartbeat:Connect(v196))
            v196()

            return
        end

        clone:Destroy()
    end

    return nil
end

KnitClient.CreateController(self.new())

return nil
