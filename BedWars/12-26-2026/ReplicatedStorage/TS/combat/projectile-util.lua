-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, ConstantManager, GameQueryUtil, AudioManager = out.AudioCategory, out.ConstantManager, out.GameQueryUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitServer = src.KnitClient, src.KnitServer
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Debris, Players, ReplicatedStorage = services.CollectionService, services.Debris, services.Players, services.ReplicatedStorage
local RunService, Workspace = services.RunService, services.Workspace
local PlayerEntity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entities", "player-entity").PlayerEntity
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local GrapplingHookFunctions = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "grappling-hook", "grappling-hook-util").GrapplingHookFunctions
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ProjectileMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "projectile", "projectile-meta").ProjectileMeta
local getProjectileSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "projectile", "projectile-skin-meta").getProjectileSkinMeta
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local SharedSyncEvents = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-sync-events").SharedSyncEvents
local ProjectileAllyHit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "combat", "projectile-ally-hit", "projectile-ally-hit").ProjectileAllyHit
local draw = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "draw")
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local IdUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "id-util").IdUtil
local MathUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "math-util").MathUtil
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local getPlayerTeamId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "team-util").getPlayerTeamId
local v1 = ConstantManager.registerConstants(script, {
    RelX = 0.8,
    RelY = -0.6,
    RelZ = 0,
    DebugLagCompensation = false,
    LagCompensation = true,
    DebugProjectileTiming = false
})
local v2 = ReplicatedStorage:WaitForChild("Assets", 10)

if v2 ~= nil then
    v2 = v2:WaitForChild("Projectiles", 10)
end

local function withDebugProfile(p1, p2) -- line: 55
    -- upvalues: v1 (copy)
    if not v1.DebugProjectileTiming then
        return p2()
    end

    debug.profilebegin(p1)

    local ok, result = pcall(p2)

    debug.profileend()

    if not ok then
        error(result)
    end

    return result
end

local t1 = {}

function t1.isValidProjectileLaunch(p3, p4) -- line: 76
    -- upvalues: MathUtil (copy)
    if not MathUtil.isFiniteVector3(p3) or not MathUtil.isFiniteVector3(p4) then
        return false
    end

    local X = p3.X

    if not (math.abs(X) > 1E+06) and not (math.abs(p3.Y) > 1E+06) and not (math.abs(p3.Z) > 1E+06) then
        local Magnitude = p4.Magnitude

        return Magnitude >= 0.001 and Magnitude <= 10000
    end

    return false
end

function t1.getInvalidLaunchReason(p5) -- line: 87
    local Magnitude = p5.Magnitude

    if Magnitude > 10000 then
        return "too fast"
    end

    if Magnitude < 0.001 then
        return "too slow"
    end

    return "bad position"
end

function t1.generateRefId() -- line: 95
    -- upvalues: IdUtil (copy)
    return IdUtil.generateId(8)
end

function t1.isProjectileItemsSetupReady() -- line: 99
    -- upvalues: ReplicatedStorage (copy)
    return ReplicatedStorage:FindFirstChild("ProjectilesReady").Value
end

function t1.waitForProjectileItemsSetupAsync() -- line: 104
    -- upvalues: RuntimeLib (copy), default (copy), ReplicatedStorage (copy)
    return RuntimeLib.Promise.new(function(p6) -- line: 105
        -- upvalues: default (copy), ReplicatedStorage (copy)
        local v4 = ReplicatedStorage:WaitForChild("ProjectilesReady", 10)

        if not v4 then
            default.Warn("[ProjectileUtil] Timed out waiting for ReplicatedStorage.ProjectilesReady")
            p6(false)

            return nil
        end

        if v4.Value then
            p6(v4.Value)
        else
            p6((v4.Changed:Wait()))
        end
    end)
end

function t1.fireProjectile(p7, p8, p9, p10, p11, p12, p13, p14, p15, p16, p17, p18) -- line: 120
    -- upvalues: RuntimeLib (copy), AudioCategory (copy), GameQueryUtil (copy), AudioManager (copy), KnitServer (copy), Maid (copy), make (copy), CollectionService (copy), Debris (copy), Players (copy), RunService (copy), Workspace (copy), PlayerEntity (copy), EntityUtil (copy), GrapplingHookFunctions (copy), ProjectileMeta (copy), default2 (copy), SharedSyncEvents (copy), ProjectileAllyHit (copy), draw (copy), MathUtil (copy), PlaceUtil (copy), getPlayerTeamId (copy), v1 (copy), withDebugProfile (copy), t1 (copy)
    local v5 = p9
    local v6 = p17 == nil or p17

    if not (t1.isValidProjectileLaunch(p10, p11) and MathUtil.isFiniteNumber(p12)) then
        p8:Destroy()

        return nil
    end

    v5 = if p9 ~= nil then p9 else t1.generateRefId()

    if not p8.PrimaryPart then
        error("Projectile " .. p8.Name .. " has no primary part.")
    end

    local Descendants = p8:GetDescendants()

    local function v7(p19) -- line: 137
        if p19:IsA("BasePart") then
            p19.CollisionGroup = "DisablePlayerCollisions"
        end
    end

    for v8, v9 in Descendants do
        local _ = v8 - 1

        if v9:IsA("BasePart") then
            v9.CollisionGroup = "DisablePlayerCollisions"
        end
    end

    local v10 = if (if p16 == nil then p16 else p16.relative) == nil then v1.RelX else p16.relative.relX
    local v11 = if (if p16 == nil then p16 else p16.relative) == nil then v1.RelY elseif p16 == nil then p16 else p16.relative.relY
    local v12 = if (if p16 == nil then p16 else p16.relative) == nil then v1.RelZ elseif p16 == nil then p16 else p16.relative.relZ

    p8:PivotTo(CFrame.new(p10, p10 + p11) * CFrame.new((Vector3.new(v10, v11, v12))))
    p8.Parent = Workspace
    make("BodyForce", {
        Parent = p8.PrimaryPart,
        Force = Vector3.new(0, (Workspace.Gravity - p12) * p8.PrimaryPart.AssemblyMass, 0)
    })

    if v6 then
        p8.PrimaryPart:ApplyImpulse(p11 * p8.PrimaryPart.AssemblyMass)
    end

    local Name = p8.Name

    if not Name then
        Name = p18 or "block_kicker_block"
    end

    local v14 = ProjectileMeta[Name]
    local v15 = Maid.new()

    v15:GiveTask(p8.PrimaryPart.AncestryChanged:Connect(function() -- line: 206
        -- upvalues: v15 (copy)
        v15:DoCleaning()
    end))
    v15:GiveTask(p8.Destroying:Connect(function() -- line: 209
        -- upvalues: v15 (copy)
        v15:DoCleaning()
    end))

    local v16 = (if p16 == nil then p16 else p16.playerCollisionDisabled) == true

    if not v16 then
        v16 = (if v14 == nil then v14 else v14.playerCollisionDisabled) == true
    end

    if v16 then
        p8.PrimaryPart.CollisionGroup = "DisablePlayerCollisions"
    end

    local v17 = (if p16 == nil then p16 else p16.collisionDisabled) == true

    if not v17 then
        v17 = (if v14 == nil then v14 else v14.collisionDisabled) == true
    end

    if v17 then
        return nil
    end

    local v18 = if RuntimeLib.instanceof(p7, PlayerEntity) then p7 else nil
    local v19 = if v14 == nil then v14 else v14.travelSound

    if v19 ~= "" and v19 then
        AudioManager:playAudio(v19, {
            fadeOutTime = 1,
            parent = p8,
            category = AudioCategory.GAMEPLAY
        })
    end

    local v20 = if v18 == nil then v18 else v18:getPlayer()
    local Character

    if v20 then
        Character = v20.Character

        if Character ~= nil then
            Character = Character:FindFirstChild("RightHand")
        end
    end

    local v21 = if if v14 == nil then v14 else v14.getProjectileOverridesFunction then v14.getProjectileOverridesFunction(v20) else nil
    local v22 = if v21 == nil then v21 else v21.launchVelocityOverride
    local v23 = if v22 ~= nil then v22 elseif v14 == nil then v14 else v14.launchVelocity
    local v24 = if v21 == nil then v21 else v21.returnDistanceOverride
    local v25 = if v24 ~= nil then v24 elseif v14 == nil then v14 else v14.returnDistance
    local n1 = 0
    local v26 = p10
    local v27 = false
    local n2 = -1
    local v28 = if v14 == nil then v14 else v14.returnDuration

    if v28 == nil then
        v28 = 0.2
    end

    local v29 = v28
    local PrimaryPartPosition = p8.PrimaryPart.Position
    local v30 = if v14 == nil then v14 else v14.returnDestroyDistance

    if v30 == nil then
        v30 = 10
    end

    local v31 = if v14 == nil then v14 else v14.returnConstantVelocityOverride

    if v31 ~= nil then
        v23 = v31
    end

    local v32 = true
    local v33 = false
    local v34 = false
    local n3 = 0

    v15:GiveTask(function() -- line: 342
        -- upvalues: v32 (ref)
        v32 = false
    end)
    v15:GiveTask(RunService.Heartbeat:Connect(function(p20) -- line: 345
        -- upvalues: v5 (ref), p7 (copy), p8 (copy), p10 (copy), p11 (copy), p13 (copy), p14 (copy), p15 (copy), p16 (copy), Name (ref), v14 (copy), v15 (copy), v20 (copy), Character (ref), v21 (copy), v23 (ref), v25 (copy), n1 (ref), v26 (ref), v27 (ref), n2 (ref), v29 (ref), PrimaryPartPosition (ref), v30 (ref), v32 (ref), v33 (ref), v34 (ref), n3 (ref), v18 (copy), RuntimeLib (copy), GameQueryUtil (copy), KnitServer (copy), CollectionService (copy), Debris (copy), Players (copy), RunService (copy), Workspace (copy), PlayerEntity (copy), EntityUtil (copy), GrapplingHookFunctions (copy), ProjectileMeta (copy), default2 (copy), SharedSyncEvents (copy), ProjectileAllyHit (copy), draw (copy), getPlayerTeamId (copy), v1 (copy), withDebugProfile (copy)
        withDebugProfile("projectile-step", function() -- line: 347
            -- upvalues: p20 (copy), v5 (ref), p7 (copy), p8 (copy), p10 (copy), p11 (copy), p13 (copy), p14 (copy), p15 (copy), p16 (copy), Name (ref), v14 (copy), v15 (copy), v20 (copy), Character (ref), v21 (copy), v23 (ref), v25 (copy), n1 (ref), v26 (ref), v27 (ref), n2 (ref), v29 (ref), PrimaryPartPosition (ref), v30 (ref), v32 (ref), v33 (ref), v34 (ref), n3 (ref), v18 (copy), RuntimeLib (copy), GameQueryUtil (copy), KnitServer (copy), CollectionService (copy), Debris (copy), Players (copy), RunService (copy), Workspace (copy), PlayerEntity (copy), EntityUtil (copy), GrapplingHookFunctions (copy), ProjectileMeta (copy), default2 (copy), SharedSyncEvents (copy), ProjectileAllyHit (copy), draw (copy), getPlayerTeamId (copy), v1 (copy), withDebugProfile (copy)
            n1 += p20

            local _CFrame = p8

            if p8 ~= nil then
                _CFrame = p8.PrimaryPart
            end

            if not _CFrame then
                return nil
            end

            _CFrame = p8.PrimaryPart.CFrame

            local v35 = RunService:IsServer()
            local Character2, Magnitude, v36, Position, v37, v38, v39, v40

            if v25 ~= 0 and v25 == v25 and v25 then
                if v20 == nil then
                    return nil
                end

                Character2 = v20.Character

                if Character2 ~= nil then
                    Character2 = Character2.PrimaryPart

                    if Character2 ~= nil then
                        Character2 = Character2.CFrame
                    end
                end

                local v41 = false
                local v42 = false
                local v43 = false
                local v44 = false
                local v45 = false

                if Character2 ~= nil then
                    v41 = true
                else
                    v45 = true
                end

                if v41 then
                    Magnitude = (Character2 - _CFrame.Position).Position.Magnitude

                    if v25 < Magnitude then
                        v43 = true
                    else
                        v42 = true
                    end
                end

                v41 = false

                if v42 then
                    if v33 then
                        v43 = true
                    else
                        v41 = true
                    end
                end

                v42 = false

                if v43 then
                    if v27 then
                        v41 = true
                    else
                        v42 = true
                    end
                end

                v43 = false

                local v46, v47

                if v42 then
                    v46 = v14

                    if v14 ~= nil then
                        v43 = true
                    else
                        v47 = v14
                        v44 = true
                    end
                end

                v42 = false

                if v43 then
                    v47 = v46.returnWithConstantVelocity
                    v44 = true
                end

                v43 = false

                if v44 then
                    if v47 then
                        v43 = true
                    else
                        v42 = true
                    end
                end

                v44 = false

                if v43 then
                    v29 = (Character2 - _CFrame.Position).Position.Magnitude / v23
                    v29 *= 2
                    v42 = true
                end

                v43 = false

                if v42 then
                    v27 = true
                    n2 = tick()
                    PrimaryPartPosition = p8.PrimaryPart.Position

                    if p14 == true then
                        v43 = true
                    else
                        v45 = false
                    end
                end

                v42 = false

                if v43 then
                    v45 = false
                    SharedSyncEvents.HookFunctionSwapEvent:fire(Players.LocalPlayer, GrapplingHookFunctions.HOOK_BACKWARD_TRANSIT)
                end

                v43 = false

                local v48

                if v41 then
                    if Magnitude < v30 then
                        v43 = true
                    else
                        v48 = false
                        v42 = true
                    end
                end

                v41 = false

                if v43 then
                    v48 = v27
                    v42 = true
                end

                v43 = false

                local v49

                if v42 then
                    if v48 then
                        v43 = true
                    else
                        v49 = v48
                        v41 = true
                    end
                end

                v42 = false

                local v50, v51

                if v43 then
                    v50 = v14

                    if v14 ~= nil then
                        v42 = true
                    else
                        v51 = v14
                        v44 = true
                    end
                end

                if v42 then
                    v51 = v50.destroyOnReturnLerpFinished
                    v44 = true
                end

                if v44 then
                    v49 = not v51
                    v41 = true
                end

                v44 = false

                if v41 then
                    if v49 then
                        v44 = true
                    else
                        v45 = false
                    end
                end

                if v44 then
                    v34 = true
                    v45 = false
                end

                if v45 then
                    return nil
                end

                if v27 and not v34 then
                    v36 = (tick() - n2) / v29

                    local v52 = v14

                    if v14 ~= nil then
                        v52 = v14.returnWithConstantVelocity
                    end

                    if v52 then
                        Position = v20.Character.PrimaryPart.Position

                        if v14.returnToRightHand and Character then
                            Position = Character.Position
                        end

                        v38 = PrimaryPartPosition:Lerp(Position, v36)
                        v40 = CFrame.new(v38, Position)
                        v38 = p16

                        if p16 ~= nil then
                            v38 = p16.flightRotation
                        end

                        if v38 == nil then
                            v38 = v14.flightRotation
                        end

                        if v38 then
                            v40 *= CFrame.Angles(v38.X, v38.Y, v38.Z)
                        end

                        p8:PivotTo(v40)
                    else
                        local LocalPlayer = p16

                        if p16 ~= nil then
                            LocalPlayer = p16.flightRotation
                        end

                        if LocalPlayer ~= nil then
                            v40 = LocalPlayer
                        else
                            v38 = v14

                            if v14 ~= nil then
                                v38 = v14.flightRotation
                            end

                            v40 = v38
                        end

                        if v40 then
                            Character2 *= CFrame.Angles(v40.X, v40.Y, v40.Z)
                        end

                        v37 = _CFrame:Lerp(Character2, v36)
                        p8:PivotTo(v37)
                    end

                    Magnitude = v14

                    if v14 ~= nil then
                        Magnitude = v14.destroyOnReturnLerpFinished
                    end

                    if Magnitude and v36 >= 1 then
                        v34 = true
                    end
                end

                if v34 then
                    v27 = false

                    if p14 == true then
                        SharedSyncEvents.HookFunctionSwapEvent:fire(Players.LocalPlayer, GrapplingHookFunctions.HOOK_CHAMBERED)
                    end

                    p8:Destroy()

                    local v53 = v14

                    if v14 ~= nil then
                        v53 = v14.equipItemOnReturn
                    end

                    if v53 and v18 then
                        KnitServer.Services.InventoryService:giveItem(v18:getPlayer(), v14.equipItemOnReturn, 1, {
                            maxAmount = 1
                        })
                    end

                    if p14 and v18 then
                        local ProjectileReturned = default2.Server:Get("ProjectileReturned")
                        local v54 = p15

                        if p15 ~= nil then
                            v54 = p15.shotId
                        end

                        v37 = Name
                        ProjectileReturned:SendToAllPlayers(v54, v37, v18:getPlayer())
                        Position = SharedSyncEvents.ProjectileReturned
                        v37 = Name
                        v39 = v5
                        Position:fire(v20, v37, v39)
                    end

                    v15:DoCleaning()

                    return nil
                end
            end

            if v35 then
                Magnitude = p16

                if p16 ~= nil then
                    Magnitude = p16.serverTime
                end

                if Magnitude ~= 0 and Magnitude == Magnitude then
                    Magnitude = Magnitude and v1.LagCompensation
                end
            else
                Magnitude = v35
            end

            if Magnitude ~= 0 and Magnitude == Magnitude and Magnitude then
                KnitServer.Services.LagCompensationService:pushToPointInTime(p16.serverTime + n1)
            end

            local v55, v56

            if v1.DebugLagCompensation then
                for _, player in Players:GetPlayers() do
                    if RunService:IsServer() and player.Character then
                        local v57 = KnitServer.Services.LagCompensationService:getHitbox(player.Character)

                        if v57 then
                            v39 = CFrame.new(v57.Position)
                            v55 = CFrame.new(0, 1, 0)
                            v56 = draw.box(v39 * v55, Vector3.new(2, 4, 2), Color3.fromRGB(255, 0, 0))
                            v56.Transparency = 0.9
                            GameQueryUtil:setQueryIgnored(v56, true)
                            Debris:AddItem(v56, 5)
                        end
                    else
                        v37 = RunService:IsClient()

                        if v37 then
                            v37 = player.Character

                            if v37 then
                                v37 = draw.box(CFrame.new(player.Character:GetPrimaryPartCFrame().Position), Vector3.new(1.8, 3.6, 1.8), Color3.fromRGB(0, 255, 0))
                                v37.Transparency = 0.9
                                GameQueryUtil:setQueryIgnored(v37, true)
                                Debris:AddItem(v37, 5)
                            end
                        end
                    end
                end
            end

            v36 = _CFrame.Position

            local _CFrame2 = {}

            if v26 == p10 then
                Position = v26
                table.insert(_CFrame2, Position)
            end

            v38 = math.clamp(math.ceil(p11.Magnitude / 170), 1, 16)
            v40 = v36 - v26
            Position = 0
            v37 = false

            local v58

            while true do
                if v37 then
                    Position += 1
                else
                    v37 = true
                end

                if Position < v38 - 1 then
                    v58 = v26 + v40 * ((Position + 1) / v38)
                    table.insert(_CFrame2, v58)
                    continue
                end

                break
            end

            v26 = v36
            table.insert(_CFrame2, v36)
            v40 = v14

            if v14 ~= nil then
                v40 = v14.hitscanRegionMultiplier
            end

            if v40 == nil then
                v40 = 1
            end

            for _, v60 in _CFrame2 do
                v38 = p16

                if p16 ~= nil then
                    v38 = p16.getSuggestedTarget
                end

                local v61, v62, v63, v64

                if v38 then
                    v61 = p16.getSuggestedTarget()

                    if v61 then
                        v58 = v60 - Vector3.new(6, 3, 6) * v40

                        local v65 = Vector3.new(6, 3, 6) * v40

                        v63 = Region3.new(v58, v60 + v65)
                        v62 = OverlapParams.new()
                        v62.FilterType = Enum.RaycastFilterType.Whitelist
                        v62.FilterDescendantsInstances = { v61 }

                        for _, v66 in (Workspace:GetPartBoundsInBox(v63.CFrame, v63.Size, v62)) do
                            local v67 = v66
                            local v68 = false

                            if withDebugProfile("projectile-hit-detection", function() -- line: 560
                                -- upvalues: v67 (ref), v68 (copy), v60 (copy), v5 (ref), p7 (copy), p8 (copy), p10 (copy), p13 (copy), p15 (copy), p16 (copy), Name (ref), v14 (copy), v15 (copy), v20 (copy), v21 (copy), v27 (ref), v32 (ref), v33 (ref), v18 (copy), RuntimeLib (copy), GameQueryUtil (copy), CollectionService (copy), PlayerEntity (copy), EntityUtil (copy), ProjectileMeta (copy), SharedSyncEvents (copy), ProjectileAllyHit (copy), getPlayerTeamId (copy)
                                if not v32 then
                                    return false
                                end

                                local v69 = p8

                                if p8 ~= nil then
                                    v69 = p8.PrimaryPart

                                    if v69 ~= nil then
                                        v69 = v69.Parent
                                    end
                                end

                                if not v69 or not p8.Parent or v67:IsDescendantOf(p8) then
                                    return false
                                end

                                local v70 = p16

                                if p16 ~= nil then
                                    v70 = p16.projectileSource
                                end

                                if v70 and (v67 == v70 or v67:IsDescendantOf(v70)) or GameQueryUtil:isQueryIgnored(v67) and not CollectionService:HasTag(v67, "Hitbox") or CollectionService:HasTag(v67, "ProjectilesIgnore") or v67:GetAttribute("IgnoreProjectileCollision") == true then
                                    return false
                                end

                                local Parent = v67.Parent

                                if Parent ~= nil then
                                    Parent = Parent.Name
                                end

                                if Parent == "ArcParticles" then
                                    return false
                                end

                                local v71 = EntityUtil:getEntityFromDescendant(v67)

                                if CollectionService:HasTag(v67, "Hitbox") then
                                    local EntityValue = v67:FindFirstChild("EntityValue")

                                    if EntityValue and EntityValue.Value then
                                        v71 = EntityUtil:getEntity(EntityValue.Value)
                                    end
                                end

                                local v72 = not v71

                                if v72 then
                                    v72 = p16

                                    if p16 ~= nil then
                                        v72 = p16.ignoreNonEntity
                                    end
                                end

                                if v72 then
                                    return false
                                end

                                if v71 then
                                    if v71:isDead() or v67:FindFirstAncestorWhichIsA("Accessory") or v67:IsA("Accessory") then
                                        return false
                                    end

                                    v67 = v71:getInstance().PrimaryPart or v67

                                    local v73

                                    if v18 ~= nil then
                                        v73 = v18
                                    else
                                        local v74 = p16

                                        if p16 ~= nil then
                                            v74 = p16.npcShooterEntity
                                        end

                                        v73 = if v74 ~= nil then v74 else p7
                                    end

                                    local v75 = RuntimeLib.instanceof(v71, PlayerEntity) and RuntimeLib.instanceof(v73, PlayerEntity)

                                    v75 = v75 and v71:getPlayer() == (if v73 == nil then v73 else v73:getPlayer())

                                    if v75 then
                                        return false
                                    end

                                    local v76 = v71:getInstance()
                                    local v77 = v18

                                    if v18 ~= nil then
                                        v77 = v18:getInstance()
                                    end

                                    if v76 == v77 then
                                        return false
                                    end

                                    local v78 = p16

                                    if p16 ~= nil then
                                        v78 = p16.npcShooterEntity
                                    end

                                    if v78 and v71:getInstance() == p16.npcShooterEntity:getInstance() then
                                        return false
                                    end

                                    local v79 = v21

                                    if v21 ~= nil then
                                        v79 = v21.canHitAlliesOverride
                                    end

                                    local v80

                                    if v79 ~= nil then
                                        v80 = v79
                                    else
                                        local v81 = v14

                                        if v14 ~= nil then
                                            v81 = v14.canHitAllyPlayers
                                        end

                                        v80 = v81 ~= nil and v81
                                    end

                                    if not v80 and ProjectileAllyHit.canHit(Name, v71) then
                                        v80 = true
                                    end

                                    if v73 and not v73:canAttack(v71, {
                                        friendlyFire = v80
                                    }) then
                                        return false
                                    end
                                end

                                if v68 and not v71 and table.find(CollectionService:GetTags(v67), "falling-block") == nil then
                                    return false
                                end

                                local Model = v67:FindFirstAncestorOfClass("Model")

                                if Model and ProjectileMeta[Model.Name] ~= nil then
                                    return false
                                end

                                if v67:HasTag("ProjectileShield") then
                                    local v82 = v67:GetAttribute("ShieldCenter") or Vector3.new()
                                    local ShieldRadius = v67:GetAttribute("ShieldRadius")

                                    if ShieldRadius == nil then
                                        ShieldRadius = 0
                                    end

                                    if ShieldRadius / 2 > math.abs((p10 - v82).Magnitude) then
                                        return false
                                    end

                                    local ShieldTeamId = v67:GetAttribute("ShieldTeamId")

                                    if ShieldTeamId ~= "" and ShieldTeamId then
                                        local v84 = if v20 then getPlayerTeamId(v20) else ""

                                        if v84 == ShieldTeamId then
                                            return false
                                        end
                                    end
                                end

                                local v85 = p16

                                if p16 ~= nil then
                                    v85 = p16.npcShooterEntity
                                end

                                local ProjectileHit = SharedSyncEvents.ProjectileHit
                                local v86 = v18 or v85 or p7
                                local Name2 = p8.Name
                                local v87 = v5
                                local v88 = p16

                                if p16 ~= nil then
                                    v88 = p16.projectileSource
                                end

                                local t3 = {
                                    hitCFrame = CFrame.new(v60) * (p8:GetPivot() - p8:GetPivot().Position),
                                    velocity = p8.PrimaryPart.AssemblyLinearVelocity
                                }

                                t3.part = v67

                                local v89 = p16

                                if p16 ~= nil then
                                    v89 = p16.drawPercent
                                end

                                if v89 == nil then
                                    v89 = 1
                                end

                                local v90 = p16

                                if p16 ~= nil then
                                    v90 = p16.projectileDamageMult
                                end

                                if v90 == nil then
                                    v90 = 1
                                end

                                local v91 = p16

                                if p16 ~= nil then
                                    v91 = p16.projectileKnockbackMult
                                end

                                local v92 = p16

                                if p16 ~= nil then
                                    v92 = p16.metadata
                                end

                                local v93 = v27
                                local v94 = p16

                                if p16 ~= nil then
                                    v94 = p16.customAbilityId
                                end

                                if ProjectileHit:fire(v86, Name2, p8, v87, v88, t3, v71, v89, v90, p15, v91, v92, nil, v93, v94):isCancelled() then
                                    return false
                                end

                                p13(v60, v67)

                                local v95 = v14

                                if v14 ~= nil then
                                    v95 = v14.returnOnHit
                                end

                                if v95 and not v71 then
                                    v33 = true
                                else
                                    local v96 = v14

                                    if v14 ~= nil then
                                        v96 = v14.keepProjectileOnHit
                                    end

                                    if not v96 then
                                        v15:DoCleaning()
                                    end
                                end

                                return true
                            end) then
                                if v35 then
                                    v64 = p16

                                    if p16 ~= nil then
                                        v64 = p16.serverTime
                                    end

                                    if v64 ~= 0 and v64 == v64 then
                                        v64 = v64 and v1.LagCompensation
                                    end
                                else
                                    v64 = v35
                                end

                                if v64 ~= 0 and v64 == v64 and v64 then
                                    KnitServer.Services.LagCompensationService:pop()
                                end

                                return nil
                            end
                        end
                    end
                end

                v61 = v60 - Vector3.new(1.5, 0.5, 1.5) * v40
                v38 = Vector3.new(1.5, 0.5, 1.5) * v40
                v58 = Region3.new(v61, v60 + v38)

                local v97

                for _, v98 in (Workspace:GetPartBoundsInBox(v58.CFrame, v58.Size)) do
                    if v98:IsA("BasePart") then
                        local v99 = v98
                        local v100 = true

                        if withDebugProfile("projectile-hit-detection", function() -- line: 560
                            -- upvalues: v99 (ref), v100 (copy), v60 (copy), v5 (ref), p7 (copy), p8 (copy), p10 (copy), p13 (copy), p15 (copy), p16 (copy), Name (ref), v14 (copy), v15 (copy), v20 (copy), v21 (copy), v27 (ref), v32 (ref), v33 (ref), v18 (copy), RuntimeLib (copy), GameQueryUtil (copy), CollectionService (copy), PlayerEntity (copy), EntityUtil (copy), ProjectileMeta (copy), SharedSyncEvents (copy), ProjectileAllyHit (copy), getPlayerTeamId (copy)
                            if not v32 then
                                return false
                            end

                            local v101 = p8

                            if p8 ~= nil then
                                v101 = p8.PrimaryPart

                                if v101 ~= nil then
                                    v101 = v101.Parent
                                end
                            end

                            if not v101 or not p8.Parent or v99:IsDescendantOf(p8) then
                                return false
                            end

                            local v102 = p16

                            if p16 ~= nil then
                                v102 = p16.projectileSource
                            end

                            if v102 and (v99 == v102 or v99:IsDescendantOf(v102)) or GameQueryUtil:isQueryIgnored(v99) and not CollectionService:HasTag(v99, "Hitbox") or CollectionService:HasTag(v99, "ProjectilesIgnore") or v99:GetAttribute("IgnoreProjectileCollision") == true then
                                return false
                            end

                            local Parent = v99.Parent

                            if Parent ~= nil then
                                Parent = Parent.Name
                            end

                            if Parent == "ArcParticles" then
                                return false
                            end

                            local v103 = EntityUtil:getEntityFromDescendant(v99)

                            if CollectionService:HasTag(v99, "Hitbox") then
                                local EntityValue = v99:FindFirstChild("EntityValue")

                                if EntityValue and EntityValue.Value then
                                    v103 = EntityUtil:getEntity(EntityValue.Value)
                                end
                            end

                            local v104 = not v103

                            if v104 then
                                v104 = p16

                                if p16 ~= nil then
                                    v104 = p16.ignoreNonEntity
                                end
                            end

                            if v104 then
                                return false
                            end

                            if v103 then
                                if v103:isDead() or v99:FindFirstAncestorWhichIsA("Accessory") or v99:IsA("Accessory") then
                                    return false
                                end

                                v99 = v103:getInstance().PrimaryPart or v99

                                local v105

                                if v18 ~= nil then
                                    v105 = v18
                                else
                                    local v106 = p16

                                    if p16 ~= nil then
                                        v106 = p16.npcShooterEntity
                                    end

                                    v105 = if v106 ~= nil then v106 else p7
                                end

                                local v107 = RuntimeLib.instanceof(v103, PlayerEntity) and RuntimeLib.instanceof(v105, PlayerEntity)

                                v107 = v107 and v103:getPlayer() == (if v105 == nil then v105 else v105:getPlayer())

                                if v107 then
                                    return false
                                end

                                local v108 = v103:getInstance()
                                local v109 = v18

                                if v18 ~= nil then
                                    v109 = v18:getInstance()
                                end

                                if v108 == v109 then
                                    return false
                                end

                                local v110 = p16

                                if p16 ~= nil then
                                    v110 = p16.npcShooterEntity
                                end

                                if v110 and v103:getInstance() == p16.npcShooterEntity:getInstance() then
                                    return false
                                end

                                local v111 = v21

                                if v21 ~= nil then
                                    v111 = v21.canHitAlliesOverride
                                end

                                local v112

                                if v111 ~= nil then
                                    v112 = v111
                                else
                                    local v113 = v14

                                    if v14 ~= nil then
                                        v113 = v14.canHitAllyPlayers
                                    end

                                    v112 = v113 ~= nil and v113
                                end

                                if not v112 and ProjectileAllyHit.canHit(Name, v103) then
                                    v112 = true
                                end

                                if v105 and not v105:canAttack(v103, {
                                    friendlyFire = v112
                                }) then
                                    return false
                                end
                            end

                            if v100 and not v103 and table.find(CollectionService:GetTags(v99), "falling-block") == nil then
                                return false
                            end

                            local Model = v99:FindFirstAncestorOfClass("Model")

                            if Model and ProjectileMeta[Model.Name] ~= nil then
                                return false
                            end

                            if v99:HasTag("ProjectileShield") then
                                local v114 = v99:GetAttribute("ShieldCenter") or Vector3.new()
                                local ShieldRadius = v99:GetAttribute("ShieldRadius")

                                if ShieldRadius == nil then
                                    ShieldRadius = 0
                                end

                                if ShieldRadius / 2 > math.abs((p10 - v114).Magnitude) then
                                    return false
                                end

                                local ShieldTeamId = v99:GetAttribute("ShieldTeamId")

                                if ShieldTeamId ~= "" and ShieldTeamId then
                                    local v116 = if v20 then getPlayerTeamId(v20) else ""

                                    if v116 == ShieldTeamId then
                                        return false
                                    end
                                end
                            end

                            local v117 = p16

                            if p16 ~= nil then
                                v117 = p16.npcShooterEntity
                            end

                            local ProjectileHit = SharedSyncEvents.ProjectileHit
                            local v118 = v18 or v117 or p7
                            local Name2 = p8.Name
                            local v119 = v5
                            local v120 = p16

                            if p16 ~= nil then
                                v120 = p16.projectileSource
                            end

                            local t4 = {
                                hitCFrame = CFrame.new(v60) * (p8:GetPivot() - p8:GetPivot().Position),
                                velocity = p8.PrimaryPart.AssemblyLinearVelocity
                            }

                            t4.part = v99

                            local v121 = p16

                            if p16 ~= nil then
                                v121 = p16.drawPercent
                            end

                            if v121 == nil then
                                v121 = 1
                            end

                            local v122 = p16

                            if p16 ~= nil then
                                v122 = p16.projectileDamageMult
                            end

                            if v122 == nil then
                                v122 = 1
                            end

                            local v123 = p16

                            if p16 ~= nil then
                                v123 = p16.projectileKnockbackMult
                            end

                            local v124 = p16

                            if p16 ~= nil then
                                v124 = p16.metadata
                            end

                            local v125 = v27
                            local v126 = p16

                            if p16 ~= nil then
                                v126 = p16.customAbilityId
                            end

                            if ProjectileHit:fire(v118, Name2, p8, v119, v120, t4, v103, v121, v122, p15, v123, v124, nil, v125, v126):isCancelled() then
                                return false
                            end

                            p13(v60, v99)

                            local v127 = v14

                            if v14 ~= nil then
                                v127 = v14.returnOnHit
                            end

                            if v127 and not v103 then
                                v33 = true
                            else
                                local v128 = v14

                                if v14 ~= nil then
                                    v128 = v14.keepProjectileOnHit
                                end

                                if not v128 then
                                    v15:DoCleaning()
                                end
                            end

                            return true
                        end) then
                            if v35 then
                                v97 = p16

                                if p16 ~= nil then
                                    v97 = p16.serverTime
                                end

                                if v97 ~= 0 and v97 == v97 then
                                    v97 = v97 and v1.LagCompensation
                                end
                            else
                                v97 = v35
                            end

                            if v97 ~= 0 and v97 == v97 and v97 then
                                KnitServer.Services.LagCompensationService:pop()
                            end

                            return nil
                        end
                    end
                end

                v58 = v14

                if v14 ~= nil then
                    v58 = v14.wallHitscanRegionMultiplier
                end

                if v58 == nil then
                    v58 = v40
                end

                v63 = v60 - Vector3.new(0.5, 0.25, 0.5) * v58
                v61 = Vector3.new(0.5, 0.25, 0.5) * v58
                v62 = Region3.new(v63, v60 + v61)

                for _, v129 in (Workspace:GetPartBoundsInBox(v62.CFrame, v62.Size)) do
                    if v129:IsA("BasePart") then
                        local v130 = v129
                        local v131 = false

                        if withDebugProfile("projectile-hit-detection", function() -- line: 560
                            -- upvalues: v130 (ref), v131 (copy), v60 (copy), v5 (ref), p7 (copy), p8 (copy), p10 (copy), p13 (copy), p15 (copy), p16 (copy), Name (ref), v14 (copy), v15 (copy), v20 (copy), v21 (copy), v27 (ref), v32 (ref), v33 (ref), v18 (copy), RuntimeLib (copy), GameQueryUtil (copy), CollectionService (copy), PlayerEntity (copy), EntityUtil (copy), ProjectileMeta (copy), SharedSyncEvents (copy), ProjectileAllyHit (copy), getPlayerTeamId (copy)
                            if not v32 then
                                return false
                            end

                            local v132 = p8

                            if p8 ~= nil then
                                v132 = p8.PrimaryPart

                                if v132 ~= nil then
                                    v132 = v132.Parent
                                end
                            end

                            if not v132 or not p8.Parent or v130:IsDescendantOf(p8) then
                                return false
                            end

                            local v133 = p16

                            if p16 ~= nil then
                                v133 = p16.projectileSource
                            end

                            if v133 and (v130 == v133 or v130:IsDescendantOf(v133)) or GameQueryUtil:isQueryIgnored(v130) and not CollectionService:HasTag(v130, "Hitbox") or CollectionService:HasTag(v130, "ProjectilesIgnore") or v130:GetAttribute("IgnoreProjectileCollision") == true then
                                return false
                            end

                            local Parent = v130.Parent

                            if Parent ~= nil then
                                Parent = Parent.Name
                            end

                            if Parent == "ArcParticles" then
                                return false
                            end

                            local v134 = EntityUtil:getEntityFromDescendant(v130)

                            if CollectionService:HasTag(v130, "Hitbox") then
                                local EntityValue = v130:FindFirstChild("EntityValue")

                                if EntityValue and EntityValue.Value then
                                    v134 = EntityUtil:getEntity(EntityValue.Value)
                                end
                            end

                            local v135 = not v134

                            if v135 then
                                v135 = p16

                                if p16 ~= nil then
                                    v135 = p16.ignoreNonEntity
                                end
                            end

                            if v135 then
                                return false
                            end

                            if v134 then
                                if v134:isDead() or v130:FindFirstAncestorWhichIsA("Accessory") or v130:IsA("Accessory") then
                                    return false
                                end

                                v130 = v134:getInstance().PrimaryPart or v130

                                local v136

                                if v18 ~= nil then
                                    v136 = v18
                                else
                                    local v137 = p16

                                    if p16 ~= nil then
                                        v137 = p16.npcShooterEntity
                                    end

                                    v136 = if v137 ~= nil then v137 else p7
                                end

                                local v138 = RuntimeLib.instanceof(v134, PlayerEntity) and RuntimeLib.instanceof(v136, PlayerEntity)

                                v138 = v138 and v134:getPlayer() == (if v136 == nil then v136 else v136:getPlayer())

                                if v138 then
                                    return false
                                end

                                local v139 = v134:getInstance()
                                local v140 = v18

                                if v18 ~= nil then
                                    v140 = v18:getInstance()
                                end

                                if v139 == v140 then
                                    return false
                                end

                                local v141 = p16

                                if p16 ~= nil then
                                    v141 = p16.npcShooterEntity
                                end

                                if v141 and v134:getInstance() == p16.npcShooterEntity:getInstance() then
                                    return false
                                end

                                local v142 = v21

                                if v21 ~= nil then
                                    v142 = v21.canHitAlliesOverride
                                end

                                local v143

                                if v142 ~= nil then
                                    v143 = v142
                                else
                                    local v144 = v14

                                    if v14 ~= nil then
                                        v144 = v14.canHitAllyPlayers
                                    end

                                    v143 = v144 ~= nil and v144
                                end

                                if not v143 and ProjectileAllyHit.canHit(Name, v134) then
                                    v143 = true
                                end

                                if v136 and not v136:canAttack(v134, {
                                    friendlyFire = v143
                                }) then
                                    return false
                                end
                            end

                            if v131 and not v134 and table.find(CollectionService:GetTags(v130), "falling-block") == nil then
                                return false
                            end

                            local Model = v130:FindFirstAncestorOfClass("Model")

                            if Model and ProjectileMeta[Model.Name] ~= nil then
                                return false
                            end

                            if v130:HasTag("ProjectileShield") then
                                local v145 = v130:GetAttribute("ShieldCenter") or Vector3.new()
                                local ShieldRadius = v130:GetAttribute("ShieldRadius")

                                if ShieldRadius == nil then
                                    ShieldRadius = 0
                                end

                                if ShieldRadius / 2 > math.abs((p10 - v145).Magnitude) then
                                    return false
                                end

                                local ShieldTeamId = v130:GetAttribute("ShieldTeamId")

                                if ShieldTeamId ~= "" and ShieldTeamId then
                                    local v147 = if v20 then getPlayerTeamId(v20) else ""

                                    if v147 == ShieldTeamId then
                                        return false
                                    end
                                end
                            end

                            local v148 = p16

                            if p16 ~= nil then
                                v148 = p16.npcShooterEntity
                            end

                            local ProjectileHit = SharedSyncEvents.ProjectileHit
                            local v149 = v18 or v148 or p7
                            local Name2 = p8.Name
                            local v150 = v5
                            local v151 = p16

                            if p16 ~= nil then
                                v151 = p16.projectileSource
                            end

                            local t5 = {
                                hitCFrame = CFrame.new(v60) * (p8:GetPivot() - p8:GetPivot().Position),
                                velocity = p8.PrimaryPart.AssemblyLinearVelocity
                            }

                            t5.part = v130

                            local v152 = p16

                            if p16 ~= nil then
                                v152 = p16.drawPercent
                            end

                            if v152 == nil then
                                v152 = 1
                            end

                            local v153 = p16

                            if p16 ~= nil then
                                v153 = p16.projectileDamageMult
                            end

                            if v153 == nil then
                                v153 = 1
                            end

                            local v154 = p16

                            if p16 ~= nil then
                                v154 = p16.projectileKnockbackMult
                            end

                            local v155 = p16

                            if p16 ~= nil then
                                v155 = p16.metadata
                            end

                            local v156 = v27
                            local v157 = p16

                            if p16 ~= nil then
                                v157 = p16.customAbilityId
                            end

                            if ProjectileHit:fire(v149, Name2, p8, v150, v151, t5, v134, v152, v153, p15, v154, v155, nil, v156, v157):isCancelled() then
                                return false
                            end

                            p13(v60, v130)

                            local v158 = v14

                            if v14 ~= nil then
                                v158 = v14.returnOnHit
                            end

                            if v158 and not v134 then
                                v33 = true
                            else
                                local v159 = v14

                                if v14 ~= nil then
                                    v159 = v14.keepProjectileOnHit
                                end

                                if not v159 then
                                    v15:DoCleaning()
                                end
                            end

                            return true
                        end) then
                            if v35 then
                                v64 = p16

                                if p16 ~= nil then
                                    v64 = p16.serverTime
                                end

                                if v64 ~= 0 and v64 == v64 then
                                    v64 = v64 and v1.LagCompensation
                                end
                            else
                                v64 = v35
                            end

                            if v64 ~= 0 and v64 == v64 and v64 then
                                KnitServer.Services.LagCompensationService:pop()
                            end

                            return nil
                        end
                    end
                end

                v63 = Workspace.Terrain:ReadVoxels(v62:ExpandToGrid(4), 4)

                local n4 = 0
                local v160 = false

                while true do
                    if v160 then
                        n4 += 1
                    else
                        v160 = true
                    end

                    if n4 < #v63 then
                        local n5 = 0
                        local v161 = false

                        while true do
                            if v161 then
                                n5 += 1
                            else
                                v161 = true
                            end

                            if n5 < #v63[n4 + 1] then
                                local v162 = v63[n4 + 1][n5 + 1]

                                v64 = function(p21) -- line: 1029
                                    if p21 == Enum.Material.Air then
                                        return false
                                    end

                                    return p21 ~= Enum.Material.Water
                                end

                                local v163 = false

                                for v164, v165 in v162 do
                                    local _ = v164 - 1

                                    if v165 ~= Enum.Material.Air and v165 ~= Enum.Material.Water then
                                        v163 = true
                                        break
                                    end
                                end

                                if v163 then
                                    local v166 = Workspace.Terrain

                                    v62:ExpandToGrid(4)

                                    local v167 = false

                                    if withDebugProfile("projectile-hit-detection", function() -- line: 560
                                        -- upvalues: v166 (ref), v167 (copy), v60 (copy), v5 (ref), p7 (copy), p8 (copy), p10 (copy), p13 (copy), p15 (copy), p16 (copy), Name (ref), v14 (copy), v15 (copy), v20 (copy), v21 (copy), v27 (ref), v32 (ref), v33 (ref), v18 (copy), RuntimeLib (copy), GameQueryUtil (copy), CollectionService (copy), PlayerEntity (copy), EntityUtil (copy), ProjectileMeta (copy), SharedSyncEvents (copy), ProjectileAllyHit (copy), getPlayerTeamId (copy)
                                        if not v32 then
                                            return false
                                        end

                                        local v168 = p8

                                        if p8 ~= nil then
                                            v168 = p8.PrimaryPart

                                            if v168 ~= nil then
                                                v168 = v168.Parent
                                            end
                                        end

                                        if not v168 or not p8.Parent or v166:IsDescendantOf(p8) then
                                            return false
                                        end

                                        local v169 = p16

                                        if p16 ~= nil then
                                            v169 = p16.projectileSource
                                        end

                                        if v169 and (v166 == v169 or v166:IsDescendantOf(v169)) or GameQueryUtil:isQueryIgnored(v166) and not CollectionService:HasTag(v166, "Hitbox") or CollectionService:HasTag(v166, "ProjectilesIgnore") or v166:GetAttribute("IgnoreProjectileCollision") == true then
                                            return false
                                        end

                                        local Parent = v166.Parent

                                        if Parent ~= nil then
                                            Parent = Parent.Name
                                        end

                                        if Parent == "ArcParticles" then
                                            return false
                                        end

                                        local v170 = EntityUtil:getEntityFromDescendant(v166)

                                        if CollectionService:HasTag(v166, "Hitbox") then
                                            local EntityValue = v166:FindFirstChild("EntityValue")

                                            if EntityValue and EntityValue.Value then
                                                v170 = EntityUtil:getEntity(EntityValue.Value)
                                            end
                                        end

                                        local v171 = not v170

                                        if v171 then
                                            v171 = p16

                                            if p16 ~= nil then
                                                v171 = p16.ignoreNonEntity
                                            end
                                        end

                                        if v171 then
                                            return false
                                        end

                                        if v170 then
                                            if v170:isDead() or v166:FindFirstAncestorWhichIsA("Accessory") or v166:IsA("Accessory") then
                                                return false
                                            end

                                            v166 = v170:getInstance().PrimaryPart or v166

                                            local v172

                                            if v18 ~= nil then
                                                v172 = v18
                                            else
                                                local v173 = p16

                                                if p16 ~= nil then
                                                    v173 = p16.npcShooterEntity
                                                end

                                                v172 = if v173 ~= nil then v173 else p7
                                            end

                                            local v174 = RuntimeLib.instanceof(v170, PlayerEntity) and RuntimeLib.instanceof(v172, PlayerEntity)

                                            v174 = v174 and v170:getPlayer() == (if v172 == nil then v172 else v172:getPlayer())

                                            if v174 then
                                                return false
                                            end

                                            local v175 = v170:getInstance()
                                            local v176 = v18

                                            if v18 ~= nil then
                                                v176 = v18:getInstance()
                                            end

                                            if v175 == v176 then
                                                return false
                                            end

                                            local v177 = p16

                                            if p16 ~= nil then
                                                v177 = p16.npcShooterEntity
                                            end

                                            if v177 and v170:getInstance() == p16.npcShooterEntity:getInstance() then
                                                return false
                                            end

                                            local v178 = v21

                                            if v21 ~= nil then
                                                v178 = v21.canHitAlliesOverride
                                            end

                                            local v179

                                            if v178 ~= nil then
                                                v179 = v178
                                            else
                                                local v180 = v14

                                                if v14 ~= nil then
                                                    v180 = v14.canHitAllyPlayers
                                                end

                                                v179 = v180 ~= nil and v180
                                            end

                                            if not v179 and ProjectileAllyHit.canHit(Name, v170) then
                                                v179 = true
                                            end

                                            if v172 and not v172:canAttack(v170, {
                                                friendlyFire = v179
                                            }) then
                                                return false
                                            end
                                        end

                                        if v167 and not v170 and table.find(CollectionService:GetTags(v166), "falling-block") == nil then
                                            return false
                                        end

                                        local Model = v166:FindFirstAncestorOfClass("Model")

                                        if Model and ProjectileMeta[Model.Name] ~= nil then
                                            return false
                                        end

                                        if v166:HasTag("ProjectileShield") then
                                            local v181 = v166:GetAttribute("ShieldCenter") or Vector3.new()
                                            local ShieldRadius = v166:GetAttribute("ShieldRadius")

                                            if ShieldRadius == nil then
                                                ShieldRadius = 0
                                            end

                                            if ShieldRadius / 2 > math.abs((p10 - v181).Magnitude) then
                                                return false
                                            end

                                            local ShieldTeamId = v166:GetAttribute("ShieldTeamId")

                                            if ShieldTeamId ~= "" and ShieldTeamId then
                                                local v183 = if v20 then getPlayerTeamId(v20) else ""

                                                if v183 == ShieldTeamId then
                                                    return false
                                                end
                                            end
                                        end

                                        local v184 = p16

                                        if p16 ~= nil then
                                            v184 = p16.npcShooterEntity
                                        end

                                        local ProjectileHit = SharedSyncEvents.ProjectileHit
                                        local v185 = v18 or v184 or p7
                                        local Name2 = p8.Name
                                        local v186 = v5
                                        local v187 = p16

                                        if p16 ~= nil then
                                            v187 = p16.projectileSource
                                        end

                                        local t6 = {
                                            hitCFrame = CFrame.new(v60) * (p8:GetPivot() - p8:GetPivot().Position),
                                            velocity = p8.PrimaryPart.AssemblyLinearVelocity
                                        }

                                        t6.part = v166

                                        local v188 = p16

                                        if p16 ~= nil then
                                            v188 = p16.drawPercent
                                        end

                                        if v188 == nil then
                                            v188 = 1
                                        end

                                        local v189 = p16

                                        if p16 ~= nil then
                                            v189 = p16.projectileDamageMult
                                        end

                                        if v189 == nil then
                                            v189 = 1
                                        end

                                        local v190 = p16

                                        if p16 ~= nil then
                                            v190 = p16.projectileKnockbackMult
                                        end

                                        local v191 = p16

                                        if p16 ~= nil then
                                            v191 = p16.metadata
                                        end

                                        local v192 = v27
                                        local v193 = p16

                                        if p16 ~= nil then
                                            v193 = p16.customAbilityId
                                        end

                                        if ProjectileHit:fire(v185, Name2, p8, v186, v187, t6, v170, v188, v189, p15, v190, v191, nil, v192, v193):isCancelled() then
                                            return false
                                        end

                                        p13(v60, v166)

                                        local v194 = v14

                                        if v14 ~= nil then
                                            v194 = v14.returnOnHit
                                        end

                                        if v194 and not v170 then
                                            v33 = true
                                        else
                                            local v195 = v14

                                            if v14 ~= nil then
                                                v195 = v14.keepProjectileOnHit
                                            end

                                            if not v195 then
                                                v15:DoCleaning()
                                            end
                                        end

                                        return true
                                    end) then
                                        if v35 then
                                            v97 = p16

                                            if p16 ~= nil then
                                                v97 = p16.serverTime
                                            end

                                            if v97 ~= 0 and v97 == v97 and v97 then
                                                v97 = v1.LagCompensation
                                            end
                                        else
                                            v97 = v35
                                        end

                                        if v97 ~= 0 and v97 == v97 and v97 then
                                            KnitServer.Services.LagCompensationService:pop()
                                        end

                                        return nil
                                    end
                                end

                                continue
                            end

                            break
                        end

                        continue
                    end

                    break
                end
            end

            v40 = v14

            if v14 ~= nil then
                v40 = v14.spinAxis
            end

            if v40 then
                Character2 = v14

                if v14 ~= nil then
                    Character2 = v14.spinSpeed
                end

                if Character2 == nil then
                    Character2 = 1
                end

                n3 += Character2 * p20
                Character2 = p8.PrimaryPart.CFrame
                _CFrame2 = CFrame
                v37 = v14

                if v14 ~= nil then
                    v37 = v14.spinAxis.X
                end

                v39 = v37 * n3
                v37 = v14

                if v14 ~= nil then
                    v37 = v14.spinAxis.Y
                end

                v55 = v37 * n3
                v37 = v14

                if v14 ~= nil then
                    v37 = v14.spinAxis.Z
                end

                v56 = _CFrame2.Angles(v39, v55, v37 * n3)
                p8.PrimaryPart.CFrame = Character2 * v56
            end

            if v35 then
                v37 = p16

                if p16 ~= nil then
                    v37 = p16.serverTime
                end

                if v37 ~= 0 and v37 == v37 then
                    v37 = v37 and v1.LagCompensation
                end
            else
                v37 = v35
            end

            if v37 ~= 0 and v37 == v37 and v37 then
                KnitServer.Services.LagCompensationService:pop()
            end
        end)
    end))

    if not (if p16 == nil then p16 else p16.detectHitTerrain) and not PlaceUtil.isLobbyServer() then
        return
    end

    local v197 = false

    v15:GiveTask(p8.PrimaryPart.Touched:Connect(function(p22) -- line: 1101
        -- upvalues: v5 (ref), p8 (copy), p13 (copy), p15 (copy), p16 (copy), v15 (copy), v27 (ref), v197 (ref), v18 (copy), SharedSyncEvents (copy)
        if p22.Name ~= "Terrain" or not p8.PrimaryPart then
            return
        end

        v197 = true

        local v198 = p16

        if p16 ~= nil then
            v198 = p16.npcShooterEntity
        end

        local ProjectileHit = SharedSyncEvents.ProjectileHit
        local v199 = v18 or v198
        local Name = p8.Name
        local v200 = v5
        local v201 = p16

        if p16 ~= nil then
            v201 = p16.projectileSource
        end

        local t7 = {
            hitCFrame = CFrame.new(p8.PrimaryPart.Position) * (p8:GetPivot() - p8:GetPivot().Position),
            velocity = p8.PrimaryPart.AssemblyLinearVelocity
        }

        t7.part = p22

        local v202 = p16

        if p16 ~= nil then
            v202 = p16.drawPercent
        end

        if v202 == nil then
            v202 = 1
        end

        local v203 = p16

        if p16 ~= nil then
            v203 = p16.projectileDamageMult
        end

        if v203 == nil then
            v203 = 1
        end

        local v204 = p16

        if p16 ~= nil then
            v204 = p16.projectileKnockbackMult
        end

        local v205 = p16

        if p16 ~= nil then
            v205 = p16.metadata
        end

        local v206 = v27
        local v207 = p16

        if p16 ~= nil then
            v207 = p16.customAbilityId
        end

        if ProjectileHit:fire(v199, Name, p8, v200, v201, t7, nil, v202, v203, p15, v204, v205, nil, v206, v207):isCancelled() then
            v197 = false

            return nil
        end

        v15:DoCleaning()
        p13(p8.PrimaryPart.Position, p22)
    end))
end

local getProjectileCST

function t1.createProjectile(p23, p24, _, p26, p27) -- line: 1170
    -- upvalues: RuntimeLib (copy), default (copy), KnitClient (copy), KnitServer (copy), CollectionService (copy), RunService (copy), Workspace (copy), PlayerEntity (copy), BedwarsKitSkin (copy), BedwarsKitSkinMeta (copy), ProjectileMeta (copy), getProjectileSkinMeta (copy), EffectUtil (copy), v2 (ref), getProjectileCST (ref)
    local v208 = if p24 then ProjectileMeta[p24] else nil
    local projectileModel

    if p27 ~= nil then
        projectileModel = p27.projectileModel

        if projectileModel ~= nil then
            projectileModel = projectileModel.Name
        end
    else
        projectileModel = p27
    end

    local v209

    if projectileModel ~= nil then
        v209 = projectileModel
    else
        local v210 = if v208 == nil then v208 else v208.projectileModel

        v209 = if v210 ~= nil then v210 else p24
    end

    local v211 = if p27 == nil then p27 else p27.projectileModel
    local v212 = not v211 and v209
    local v213

    if v212 ~= "" and v212 then
        if not v2 then
            default.Warn("[ProjectileUtil] Timed out waiting for ReplicatedStorage.Assets.Projectiles")

            return nil
        end

        local v214 = if p23 == nil then p23 else p23:getInstance()
        local DEFAULT = BedwarsKitSkin.DEFAULT

        if v214 then
            DEFAULT = if RunService:IsServer() then KnitServer.Services.KitService:getDisplayedKitSkin(v214) else KnitClient.Controllers.KitController:getKitSkin(v214)
        end

        local projectileSkins = BedwarsKitSkinMeta[DEFAULT].projectileSkins

        if projectileSkins ~= nil then
            local v215

            for v216, v217 in projectileSkins do
                local _ = v216 - 1

                if getProjectileSkinMeta(v217).projectileType == p24 == true then
                    v215 = v217
                    break
                end

                v215 = nil
            end

            projectileSkins = v215
        end

        if projectileSkins then
            v213 = getProjectileSkinMeta(projectileSkins)
            v209 = v213.modelName
        else
            v213 = nil
        end

        if if p27 == nil then p27 else p27.projectileName then
            v209 = p27.projectileName
        end

        v211 = v2:WaitForChild(v209, 5)

        if not v211 then
            default.Warn("[ProjectileUtil] Timed out waiting for projectile model \"" .. v209 .. "\"")

            return nil
        end
    end

    assert(v211, "Projectile model for projectile " .. tostring(p24) .. " can't be found.")

    local clone = v211:Clone()

    if if v213 == nil then v213 else v213.particlesThemeColor then
        EffectUtil:colorEffect({
            clone
        }, v213.particlesThemeColor)
    end

    local v219 = if p27 == nil then p27 else p27.projectileModelScale

    if v219 ~= 0 and v219 == v219 and v219 then
        clone:ScaleTo(p27.projectileModelScale)
    end

    if p24 then
        clone.Name = p24
    end

    if p26 == nil then
        return nil
    end

    clone:PivotTo(p26)
    clone.Parent = Workspace

    if RuntimeLib.instanceof(p23, PlayerEntity) then
        clone:SetAttribute("ProjectileShooter", p23:getPlayer().UserId)
        clone:SetAttribute("ServerProjectile", RunService:IsServer())
        CollectionService:AddTag(clone, getProjectileCST(p23:getPlayer().UserId))
    end

    return clone
end

function getProjectileCST(p28) -- line: 1285
    return "projectile:" .. tostring(p28)
end

t1.getProjectileCST = getProjectileCST

function t1.getProjectileSource(p29, p30) -- line: 1289
    -- upvalues: getItemMeta (copy)
    local v220 = getItemMeta(p30.Name)

    if v220 == nil then
        return nil
    end

    local projectileSource = v220.projectileSource

    if projectileSource == nil then
        local block = v220.block

        if block ~= nil then
            block = block.projectileSource
        end

        projectileSource = block
    end

    if not projectileSource and p29 and v220.multiProjectileSource then
        projectileSource = v220.multiProjectileSource[p29]
    end

    return projectileSource
end

local getProjectileSkin

function t1.setupProjectileConstantOrientation(p31, p32, p33) -- line: 1310
    -- upvalues: Maid (copy), Players (copy), RunService (copy), GrapplingHookFunctions (copy), ProjectileMeta (copy), getProjectileSkinMeta (copy), default2 (copy), SharedSyncEvents (copy), withDebugProfile (copy), getProjectileSkin (ref)
    local v221 = Maid.new()
    local v222 = ProjectileMeta[p31.Name]
    local v223 = v222
    local v224 = v222

    if p32 then
        local v225 = getProjectileSkin(p31.Name, p32)

        if v225 then
            v224 = {}

            if type(v222) == "table" then
                for v226, v227 in v222 do
                    v224[v226] = v227
                end
            end

            local projectileMetaOverrides = getProjectileSkinMeta(v225).projectileMetaOverrides

            if type(projectileMetaOverrides) == "table" then
                for v228, v229 in projectileMetaOverrides do
                    v224[v228] = v229
                end
            end

            v223 = v224
        end
    end

    if not (if v224 == nil then v224 else v224.useServerModel) or p32 == Players.LocalPlayer then
        local v230 = math.random() * 2 * 3.141592653589793
        local v231 = if if v224 == nil then v224 else v224.getProjectileOverridesFunction then v224.getProjectileOverridesFunction(p32) else nil
        local v232 = if v231 == nil then v231 else v231.returnDistanceOverride
        local v233 = if v232 ~= nil then v232 elseif v224 == nil then v224 else v224.returnDistance

        if v231 ~= nil then
            v231 = v231.lifetimeOverride
        end

        local v234 = if v231 ~= nil then v231 elseif v224 == nil then v224 else v224.lifetimeSec

        task.delay(0, function() -- line: 1377
            -- upvalues: p31 (copy), p32 (copy), p33 (copy), v221 (copy), v223 (ref), v230 (copy), v233 (copy), v234 (copy), Players (copy), RunService (copy), GrapplingHookFunctions (copy), default2 (copy), SharedSyncEvents (copy), withDebugProfile (copy)
            local n6 = 0
            local v235

            v221:GiveTask(RunService.Heartbeat:Connect(function(p34) -- line: 1380
                -- upvalues: n6 (ref), v235 (ref), p31 (copy), p32 (copy), p33 (copy), v221 (copy), v223 (ref), v230 (copy), v233 (copy), v234 (copy), Players (copy), GrapplingHookFunctions (copy), SharedSyncEvents (copy), withDebugProfile (copy)
                withDebugProfile("setupProjectileConstantOrientation", function() -- line: 1381
                    -- upvalues: p34 (copy), n6 (ref), v235 (ref), p31 (copy), p32 (copy), p33 (copy), v221 (copy), v223 (ref), v230 (copy), v233 (copy), v234 (copy), Players (copy), GrapplingHookFunctions (copy), SharedSyncEvents (copy)
                    if not p31.Parent then
                        v221:DoCleaning()

                        return nil
                    end

                    v235 = v235 or p31:GetPrimaryPartCFrame()
                    n6 += p34

                    local v236 = n6
                    local v237 = v234

                    if v234 == nil then
                        v237 = 10
                    end

                    if v237 < v236 then
                        if v233 ~= 0 and v233 == v233 and v233 then
                            SharedSyncEvents.HookFunctionSwapEvent:fire(Players.LocalPlayer, GrapplingHookFunctions.HOOK_CHAMBERED)
                        end

                        local v238 = p32 and p33

                        if v238 ~= "" and v238 then
                            SharedSyncEvents.ProjectileExpired:fire(p32, p31.Name, p31, p33)
                        end

                        p31:Destroy()
                        v221:DoCleaning()

                        return nil
                    end

                    local Position = p31:GetPrimaryPartCFrame().Position
                    local v239 = v223

                    if v239 ~= nil then
                        v239 = v239.flightRotation
                    end

                    if v239 == nil then
                        v239 = Vector3.new()
                    end

                    local v240 = CFrame.Angles(v239.X, v239.Y, v239.Z)
                    local Velocity = p31.PrimaryPart.Velocity
                    local v241 = CFrame.new(Position, Position + Velocity)
                    local v242 = v223

                    if v242 ~= nil then
                        v242 = v242.orbit
                    end

                    if v242 then
                        local v243 = v230 + n6 * 3.141592653589793 * 6
                        local v244 = v223

                        if v244 ~= nil then
                            v244 = v244.orbit.radius
                        end

                        if v244 == nil then
                            v244 = 0.5
                        end

                        local _math = math
                        local v245 = n6
                        local v246 = v223

                        if v246 ~= nil then
                            v246 = v246.orbit.timeTillMaxOrbit
                        end

                        if v246 == nil then
                            v246 = 1
                        end

                        local v247 = v245 / v246
                        local v248 = v244 * _math.min(v247, 1)
                        local v251 = Vector3.new(v248 * math.sin(v243), v248 * math.cos(v243), 0)

                        v241 = CFrame.new(v241 * v251) * (v241 - v241.Position)
                    end

                    local v252 = v223

                    if v252 ~= nil then
                        v252 = v252.noArc
                    end

                    if not v252 then
                        v241 *= v240
                    end

                    p31:PivotTo(SharedSyncEvents.ProjectileRender:fire(p31, v223, v241, n6, p34).cframe)
                end)
            end))
            v221:GiveTask(RunService.Stepped:Connect(function(_) -- line: 1466
                -- upvalues: v235 (ref), p31 (copy), v221 (copy), withDebugProfile (copy)
                withDebugProfile("setupProjectileConstantOrientation2", function() -- line: 1467
                    -- upvalues: v235 (ref), p31 (copy), v221 (copy)
                    if not p31.Parent then
                        v221:DoCleaning()

                        return nil
                    end

                    if not v235 then
                        return
                    end

                    p31:PivotTo(v235)
                    v235 = nil
                end)
            end))
            v221:GiveTask(default2.Client:Get("ProjectileReturned"):Connect(function(p36) -- line: 1478
                -- upvalues: p31 (copy), p33 (copy), v221 (copy), v233 (copy), Players (copy), GrapplingHookFunctions (copy), SharedSyncEvents (copy)
                local v254 = true

                if p36 == "" then
                elseif p36 and p36 == p33 then
                    if v233 ~= 0 and v233 == v233 and v233 then
                        SharedSyncEvents.HookFunctionSwapEvent:fire(Players.LocalPlayer, GrapplingHookFunctions.HOOK_CHAMBERED)
                    end

                    v254 = false
                end

                if v254 then
                    return nil
                end

                p31:Destroy()
                v221:DoCleaning()
            end))
        end)
    end

    return v221
end

function getProjectileSkin(p37, p38) -- line: 1492
    -- upvalues: KnitClient (copy), KnitServer (copy), RunService (copy), BedwarsKitSkinMeta (copy), getProjectileSkinMeta (copy)
    local Character = p38.Character

    if not Character then
        return nil
    end

    local projectileSkins = BedwarsKitSkinMeta[if RunService:IsServer() then KnitServer.Services.KitService:getDisplayedKitSkin(Character) else KnitClient.Controllers.KitSkinController:getKitSkin(Character)].projectileSkins

    if projectileSkins ~= nil then
        local v256

        for v257, v258 in projectileSkins do
            local _ = v257 - 1

            if getProjectileSkinMeta(v258).projectileType == p37 == true then
                v256 = v258
                break
            end

            v256 = nil
        end

        projectileSkins = v256
    end

    return projectileSkins
end

return {
    ProjectileUtil = t1
}
