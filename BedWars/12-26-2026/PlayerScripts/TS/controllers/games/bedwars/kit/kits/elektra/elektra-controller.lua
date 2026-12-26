-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AbilityState, AudioManager, WatchCharacter = out.AbilityState, out.AudioManager, out.WatchCharacter
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local SyncEventPriority = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "sync-event", "out").SyncEventPriority
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, RunService = services.CollectionService, services.Players, services.ReplicatedStorage, services.RunService
local Workspace = services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local BalanceFile = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "balance-file").BalanceFile
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local v1 = RunService:IsStudio() and false
local v2 = make("Folder", {
    Name = "ElektraEffectFolder",
    Parent = Workspace
})
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 44
        return "ElektraController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 50
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 54
    -- upvalues: AnimationType (copy), BedwarsKit (copy), BedwarsImageId (copy), GameSound (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.ELEKTRA, {
        imageIds = { BedwarsImageId.ELECTRIC_DASH_ICON },
        sounds = {
            GameSound.ELECTRIC_DASH,
            GameSound.ELECTRIC_DASH_DAMAGE,
            GameSound.ELECTRIC_DASH_READY,
            GameSound.ELECTRIC_DASH_FOOTSTEP_1,
            GameSound.ELECTRIC_DASH_FOOTSTEP_2,
            GameSound.ELECTRIC_DASH_FOOTSTEP_3,
            GameSound.ELECTRIC_DASH_FOOTSTEP_4
        },
        animations = { AnimationType.ELEKTRA_DASH }
    })
    p1.Name = "ElektraController"
    p1.crownMap = {}
    p1.hairMap = {}
    p1.lastDash = -1
    p1.dashReadyTime = -1
end

function self.onKitLocalActivated(p2, p3) -- line: 66
    -- upvalues: AudioManager (copy), KnitClient2 (copy), SyncEventPriority (copy), Players (copy), Workspace (copy), ClientSyncEvents (copy), AbilityId (copy), BalanceFile (copy), EntityUtil (copy), default2 (copy), GameSound (copy)
    KnitClient2.Controllers.FootstepsController.footstepModifier:addModifier({
        soundConfig = {
            overlay = {
                GameSound.ELECTRIC_DASH_FOOTSTEP_1,
                GameSound.ELECTRIC_DASH_FOOTSTEP_2,
                GameSound.ELECTRIC_DASH_FOOTSTEP_3,
                GameSound.ELECTRIC_DASH_FOOTSTEP_4
            }
        }
    })
    p3:GiveTask(ClientSyncEvents.CanUseLocalAbility:connect(function(p4) -- line: 72
        -- upvalues: AbilityId (copy), EntityUtil (copy)
        if p4.ability ~= AbilityId.ELECTRIC_DASH then
            return nil
        end

        local v5 = EntityUtil:getEntity(p4.userCharacter)

        if v5 ~= nil then
            v5 = v5:isAlive()
        end

        if not v5 then
            p4:setCancelled(true)
        end
    end))
    p3:GiveTask(ClientSyncEvents.CanUseLocalAbility:connect(function(p5) -- line: 85
        -- upvalues: p2 (copy), Players (copy), Workspace (copy), AbilityId (copy)
        if p5.ability ~= AbilityId.ELECTRIC_DASH or not Players:GetPlayerFromCharacter(p5.userCharacter) then
            return nil
        end

        if Workspace:GetServerTimeNow() < p2.dashReadyTime then
            p5:setCancelled(true)

            return nil
        end
    end))
    p3:GiveTask(ClientSyncEvents.AbilityUsed:setPriority(SyncEventPriority.LOWEST):connect(function(p6) -- line: 98
        -- upvalues: p2 (copy), AudioManager (copy), Players (copy), Workspace (copy), ClientSyncEvents (copy), AbilityId (copy), BalanceFile (copy), EntityUtil (copy), default2 (copy), GameSound (copy)
        if p6:isCancelled() or p6.ability ~= AbilityId.ELECTRIC_DASH then
            return nil
        end

        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p6.userCharacter)

        if not PlayerFromCharacter or PlayerFromCharacter ~= Players.LocalPlayer then
            return nil
        end

        local v6 = EntityUtil:getEntity(p6.userCharacter)

        if not v6 then
            return nil
        end

        local Pivot = v6:getInstance():GetPivot()

        if not p6.userCharacter.PrimaryPart then
            return nil
        end

        local CurrentCamera = Workspace.CurrentCamera

        if not CurrentCamera then
            return nil
        end

        local cooldown = ClientSyncEvents.AbilityCooldownModifierCheck:fire(BalanceFile.ELEKTRA.ELECTRIC_DASH_COOLDOWN).cooldown

        if Workspace:GetServerTimeNow() - p2.lastDash < 1 then
            p2.dashReadyTime = Workspace:GetServerTimeNow() + 1
        else
            p2.dashReadyTime = Workspace:GetServerTimeNow() + BalanceFile.ELEKTRA.ELECTRIC_DASH_DURATION + cooldown
        end

        p2.lastDash = Workspace:GetServerTimeNow()

        local LookVector = CurrentCamera.CFrame.LookVector
        local Unit = Vector3.new(LookVector.X, 0, LookVector.Z).Unit
        local v7 = CFrame.lookAt(Vector3.new(0, 0, 0), Unit)
        local v8 = p2:getDashInfo(v6:getInstance(), v7)
        local v9 = CFrame.new(Pivot.Position + v8) * (v7 * CFrame.Angles(0, 6.283185307179586, 0))

        task.spawn(function() -- line: 142
            -- upvalues: p6 (copy), PlayerFromCharacter (copy), v6 (copy), Pivot (copy), CurrentCamera (copy), v9 (copy), p2 (copy), AudioManager (copy), BalanceFile (copy), default2 (copy), GameSound (copy)
            p2:createDashEndpointVFX(PlayerFromCharacter, Pivot, v9)

            local v10 = p2:addVFXToCharacter(PlayerFromCharacter, p6.userCharacter)

            task.delay(BalanceFile.ELEKTRA.ELECTRIC_DASH_DURATION, function() -- line: 145
                -- upvalues: v10 (copy)
                local function v11(p7) -- line: 146
                    return p7:Destroy()
                end

                for v12, v13 in v10 do
                    local _ = v12 - 1

                    v13:Destroy()
                end
            end)
            AudioManager:playAudio(GameSound.ELECTRIC_DASH, {
                playbackSpeedMultiplier = 1.27
            })
            default2.Client:Get("ElectricDash"):CallServer({
                electricDasher = v6:getInstance(),
                cameraCFrame = CurrentCamera.CFrame,
                startCFrame = Pivot,
                destCFrame = v9
            })
        end)
    end))
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 165
end

function self.onKitLocalDeactivated(_) -- line: 167
end

function self.onKitReplicationActivated(p12, p13) -- line: 169
    -- upvalues: AbilityState (copy), AudioManager (copy), WatchCharacter (copy), KnitClient (copy), default (copy), CollectionService (copy), Players (copy), Workspace (copy), ClientSyncEvents (copy), AbilityId (copy), BalanceFile (copy), BedwarsKit (copy), default2 (copy), GameSound (copy)
    p13:GiveTask(WatchCharacter(function(p14, p15) -- line: 170
        -- upvalues: p12 (copy), KnitClient (copy), default (copy), CollectionService (copy), Workspace (copy), BedwarsKit (copy)
        if KnitClient.Controllers.KitController:isUsingKit(p14, BedwarsKit.ELEKTRA) then
            task.spawn(function() -- line: 172
                -- upvalues: p14 (copy), p15 (copy), p12 (copy), default (copy), CollectionService (copy), Workspace (copy)
                local v14 = p15:WaitForChild("3DClothing", 3)

                if v14 then
                    local v15 = v14:WaitForChild("LeftShoe", 3)

                    if v15 then
                        local v16 = v15:WaitForChild("ElectricDashEffect", 3)

                        if v16 then
                            local v17 = p15:WaitForChild("3DClothing", 3)

                            if v17 then
                                local v18 = v17:WaitForChild("RightShoe", 3)

                                if v18 then
                                    local v19 = v18:WaitForChild("ElectricDashEffect", 3)

                                    if v19 then
                                        local t4 = {
                                            v16,
                                            v19
                                        }

                                        local function v20(p16) -- line: 222
                                            -- upvalues: CollectionService (copy)
                                            return CollectionService:AddTag(p16, "FirstPersonHidden")
                                        end

                                        for v21, v22 in t4 do
                                            local _ = v21 - 1

                                            CollectionService:AddTag(v22, "FirstPersonHidden")
                                        end

                                        local v23 = p15:WaitForChild("3DClothing", 3)

                                        if v23 then
                                            local v24 = v23:WaitForChild("Head", 3)

                                            if v24 then
                                                local v25 = v24:WaitForChild("crown1", 3)

                                                if v25 then
                                                    local v26 = p15:WaitForChild("3DClothing", 3)

                                                    if v26 then
                                                        local v27 = v26:WaitForChild("Head", 3)

                                                        if v27 then
                                                            local v28 = v27:WaitForChild("crown", 3)

                                                            if v28 then
                                                                local t5 = {
                                                                    v25,
                                                                    v28
                                                                }
                                                                local v29 = p15:WaitForChild("3DClothing", 3)

                                                                if v29 then
                                                                    local v30 = v29:WaitForChild("Head", 3)

                                                                    if v30 then
                                                                        local v31 = v30:WaitForChild("hair", 3)

                                                                        if v31 then
                                                                            p12.crownMap[p14.UserId] = t5
                                                                            p12.hairMap[p14.UserId] = v31

                                                                            return
                                                                        end

                                                                        if p14.Character == p15 and p15:IsDescendantOf(Workspace) then
                                                                            default.Warn("Timed out waiting for " .. v30:GetFullName() .. ".hair")
                                                                        end
                                                                    elseif p14.Character == p15 and p15:IsDescendantOf(Workspace) then
                                                                        default.Warn("Timed out waiting for " .. v29:GetFullName() .. ".Head")
                                                                    end
                                                                elseif p14.Character == p15 and p15:IsDescendantOf(Workspace) then
                                                                    default.Warn("Timed out waiting for " .. p15:GetFullName() .. ".3DClothing")
                                                                end
                                                            elseif p14.Character == p15 and p15:IsDescendantOf(Workspace) then
                                                                default.Warn("Timed out waiting for " .. v27:GetFullName() .. ".crown")
                                                            end
                                                        elseif p14.Character == p15 and p15:IsDescendantOf(Workspace) then
                                                            default.Warn("Timed out waiting for " .. v26:GetFullName() .. ".Head")
                                                        end
                                                    elseif p14.Character == p15 and p15:IsDescendantOf(Workspace) then
                                                        default.Warn("Timed out waiting for " .. p15:GetFullName() .. ".3DClothing")
                                                    end
                                                elseif p14.Character == p15 and p15:IsDescendantOf(Workspace) then
                                                    default.Warn("Timed out waiting for " .. v24:GetFullName() .. ".crown1")
                                                end
                                            elseif p14.Character == p15 and p15:IsDescendantOf(Workspace) then
                                                default.Warn("Timed out waiting for " .. v23:GetFullName() .. ".Head")
                                            end
                                        elseif p14.Character == p15 and p15:IsDescendantOf(Workspace) then
                                            default.Warn("Timed out waiting for " .. p15:GetFullName() .. ".3DClothing")
                                        end
                                    elseif p14.Character == p15 and p15:IsDescendantOf(Workspace) then
                                        default.Warn("Timed out waiting for " .. v18:GetFullName() .. ".ElectricDashEffect")
                                    end
                                elseif p14.Character == p15 and p15:IsDescendantOf(Workspace) then
                                    default.Warn("Timed out waiting for " .. v17:GetFullName() .. ".RightShoe")
                                end
                            elseif p14.Character == p15 and p15:IsDescendantOf(Workspace) then
                                default.Warn("Timed out waiting for " .. p15:GetFullName() .. ".3DClothing")
                            end
                        elseif p14.Character == p15 and p15:IsDescendantOf(Workspace) then
                            default.Warn("Timed out waiting for " .. v15:GetFullName() .. ".ElectricDashEffect")
                        end
                    elseif p14.Character == p15 and p15:IsDescendantOf(Workspace) then
                        default.Warn("Timed out waiting for " .. v14:GetFullName() .. ".LeftShoe")
                    end
                elseif p14.Character == p15 and p15:IsDescendantOf(Workspace) then
                    default.Warn("Timed out waiting for " .. p15:GetFullName() .. ".3DClothing")
                end

                return nil
            end)
        end
    end))
    p13:GiveTask(ClientSyncEvents.AbilityEnabled:connect(function(p17) -- line: 311
        -- upvalues: p12 (copy), AbilityState (copy), AudioManager (copy), Players (copy), AbilityId (copy), GameSound (copy)
        if p17.ability.abilityId ~= AbilityId.ELECTRIC_DASH then
            return nil
        end

        p17.ability.stateChangeSignal:Connect(function(p18) -- line: 315
            -- upvalues: p12 (copy), AbilityState (copy), AudioManager (copy), Players (copy), GameSound (copy)
            if p18 == AbilityState.PARTIALLY_CHARGED or p18 == AbilityState.READY then
                local ELECTRIC_DASH_READY = GameSound.ELECTRIC_DASH_READY
                local t6 = {}

                for v32, v33 in {} do
                    t6[v32] = v33
                end

                AudioManager:playAudio(ELECTRIC_DASH_READY, t6)

                local v34 = p12.crownMap[Players.LocalPlayer.UserId]

                if v34 then
                    local function v35(p19) -- line: 332
                        p19.Color = Color3.fromRGB(106, 132, 172)
                    end

                    for v36, v37 in v34 do
                        local _ = v36 - 1

                        v37.Color = Color3.fromRGB(106, 132, 172)
                    end
                end

                local v38 = p12.hairMap[Players.LocalPlayer.UserId]

                if v38 then
                    v38.Material = Enum.Material.Neon
                end
            else
                local v39 = p12.crownMap[Players.LocalPlayer.UserId]

                if v39 then
                    local function v40(p20) -- line: 350
                        p20.Color = Color3.fromRGB(25, 33, 38)
                    end

                    for v41, v42 in v39 do
                        local _ = v41 - 1

                        v42.Color = Color3.fromRGB(25, 33, 38)
                    end
                end

                local v43 = p12.hairMap[Players.LocalPlayer.UserId]

                if v43 then
                    v43.Material = Enum.Material.SmoothPlastic
                end
            end
        end)
    end))
    default2.Client:OnEvent("ValidatedElectricDash", function(p21) -- line: 367
        -- upvalues: p12 (copy), AudioManager (copy), BalanceFile (copy), GameSound (copy)
        p12:createDashEndpointVFX(p21.player, p21.startCFrame, p21.destCFrame)

        if p21.player.Character then
            local v44 = p12:addVFXToCharacter(p21.player, p21.player.Character)

            task.delay(BalanceFile.ELEKTRA.ELECTRIC_DASH_DURATION, function() -- line: 371
                -- upvalues: v44 (copy)
                local function v45(p22) -- line: 372
                    return p22:Destroy()
                end

                for v46, v47 in v44 do
                    local _ = v46 - 1

                    v47:Destroy()
                end
            end)
        end

        AudioManager:playAudio(GameSound.ELECTRIC_DASH, {
            rollOffMaxDistance = 45,
            rollOffMinDistance = 20,
            playbackSpeedMultiplier = 1.27,
            position = p21.destCFrame.Position
        })
    end):andThen(function(p23) -- line: 386
        -- upvalues: p13 (copy)
        p13:GiveTask(p23)
    end)
end

function self.onKitReplicationDeactivated(_) -- line: 390
end

function self.onAbilityUsed(_, _, _) -- line: 392
end

function self.getDashInfo(p28, p29, p30) -- line: 394
    -- upvalues: BalanceFile (copy), BLOCK_SIZE (copy)
    local PrimaryPart = p29.PrimaryPart
    local v48 = PrimaryPart.Size + Vector3.new(1, 2.5, 1)
    local v49 = PrimaryPart.CFrame + Vector3.new(0, -0.75, 0)
    local ELECTRIC_DASH_DEPTH_GOAL, ELECTRIC_DASH_HEIGHT_LIMIT = BalanceFile.ELEKTRA.ELECTRIC_DASH_DEPTH_GOAL, BalanceFile.ELEKTRA.ELECTRIC_DASH_HEIGHT_LIMIT
    local v50 = p28:performHorizontalRaycast(v49, p30, ELECTRIC_DASH_DEPTH_GOAL, v48)
    local n1 = 0
    local n2 = 0

    while math.ceil(v50) < ELECTRIC_DASH_DEPTH_GOAL and math.ceil(n1) < ELECTRIC_DASH_HEIGHT_LIMIT and n2 < 6 do
        n2 += 1

        local n3 = 0
        local n4 = 0
        local n5 = 0
        local v51 = false

        while true do
            if v51 then
                n5 += 1
            else
                v51 = true
            end

            if not (n5 < 3) then
                break
            end

            local v52 = n3
            local v53 = n4

            if p28:performVerticalRaycast(v49, v48, n5) then
                v52 = p28:performHorizontalRaycast(v49 + Vector3.new(0, n5 * BLOCK_SIZE, 0), p30, ELECTRIC_DASH_DEPTH_GOAL, v48)

                if n3 < math.ceil(v52) then
                    v53 = n5 * BLOCK_SIZE
                else
                    v52 = n3
                end
            end

            n4 = v53
            n3 = v52
        end

        if v50 < n3 then
            v50 = n3
            n1 += n4
        end
    end

    local v57 = Vector3.new(0, n1, (math.min(-v50 + 1, 0)))
    local Position = v49.Position

    return p30 * v57 + Position - v49.Position
end

function self.performHorizontalRaycast(_, p32, p33, p34, p35) -- line: 452
    -- upvalues: make (copy), Workspace (copy), v1 (copy)
    local Z, Y = p35.Z, p35.Y
    local n6 = 0
    local v58 = p34
    local n7 = 0
    local v59 = false

    while true do
        if v59 then
            n7 += 1
        else
            v59 = true
        end

        if not (n7 < 10) then
            break
        end

        local v60 = (n6 + v58) / 2
        local v63 = Vector3.new(Z * 0.9, Y * 0.9, v60)
        local v65 = Vector3.new(0, 0, -v60 / 2)
        local Position = p32.Position
        local v66 = make("Part", {
            Anchored = true,
            CanCollide = false,
            CanQuery = false,
            Name = "HorizontalDashDirection",
            Size = v63,
            CFrame = CFrame.new(p33 * v65 + Position) * p33,
            Transparency = v1 and 0.5 or 1,
            Parent = Workspace
        })
        local v67 = OverlapParams.new()

        v67.CollisionGroup = "Players"
        v67.MaxParts = 0

        local PartsInPart = Workspace:GetPartsInPart(v66, v67)

        local function v68(p36) -- line: 491
            return p36:IsA("BasePart") and p36.CanCollide
        end

        local t8 = {}
        local n8 = 0

        for v69, v70 in PartsInPart do
            local _ = v69 - 1

            if v68(v70) == true then
                n8 += 1
                t8[n8] = v70
            end
        end

        v66:Destroy()

        if #t8 == 0 then
            n6 = v60
        else
            v58 = v60
        end
    end

    return n6
end

function self.performVerticalRaycast(_, p38, p39, p40) -- line: 515
    -- upvalues: make (copy), Workspace (copy), BLOCK_SIZE (copy), Theme (copy), v1 (copy)
    local v72 = p38 + Vector3.new(0, p40 * BLOCK_SIZE, 0)
    local v76 = make("Part", {
        Anchored = true,
        CanCollide = false,
        CanQuery = false,
        Name = "VerticalDashDirection",
        Size = Vector3.new(p39.Z * 0.9, p39.Y * 0.9, p39.Z * 0.9),
        CFrame = v72,
        Transparency = v1 and 0.5 or 1,
        Color = if v1 then Theme.mcRed else nil,
        Parent = Workspace
    })
    local v77 = OverlapParams.new()

    v77.CollisionGroup = "Players"

    local PartsInPart = Workspace:GetPartsInPart(v76, v77)

    local function v78(p41) -- line: 534
        return p41:IsA("BasePart") and p41.CanCollide
    end

    local t10 = {}
    local n9 = 0

    for v79, v80 in PartsInPart do
        local _ = v79 - 1

        if v78(v80) == true then
            n9 += 1
            t10[n9] = v80
        end
    end

    v76:Destroy()

    return #t10 == 0
end

function self.createDashEndpointVFX(_, p43, p44, p45) -- line: 555
    -- upvalues: ReplicatedStorage (copy), Workspace (copy), BalanceFile (copy), EntityUtil (copy), EffectUtil (copy)
    local v81 = EntityUtil:getEntity(p43)

    if not v81 then
        return nil
    end

    task.spawn(function() -- line: 561
        -- upvalues: p44 (copy), v81 (copy), ReplicatedStorage (copy), Workspace (copy), EffectUtil (copy)
        local clone = ReplicatedStorage.Assets.Effects.ElectricDashStart:Clone()

        clone.Parent = Workspace
        clone.CFrame = p44

        local t11 = {}
        local v82 = #t11
        local Descendants = clone:GetDescendants()

        table.move(Descendants, 1, #Descendants, v82 + 1, t11)
        EffectUtil:playEffects(t11, v81:getInstance(), {
            destroyAfterSec = 2
        })
        task.wait(2)
        clone:Destroy()
    end)
    task.delay(BalanceFile.ELEKTRA.ELECTRIC_DASH_DURATION * 0.75, function() -- line: 577
        -- upvalues: p45 (copy), v81 (copy), ReplicatedStorage (copy), Workspace (copy), EffectUtil (copy)
        local clone = ReplicatedStorage.Assets.Effects.ElectricDashBurst:Clone()

        clone.Parent = Workspace
        clone.CFrame = p45

        local t12 = {}
        local v83 = #t12
        local Descendants = clone:GetDescendants()

        table.move(Descendants, 1, #Descendants, v83 + 1, t12)
        EffectUtil:playEffects(t12, v81:getInstance(), {
            destroyAfterSec = 2
        })
        task.wait(2)
        clone:Destroy()
    end)
end

function self.addVFXToCharacter(_, p47, p48) -- line: 593
    -- upvalues: default (copy), ReplicatedStorage (copy), Workspace (copy), v2 (copy)
    local t13 = {}

    task.spawn(function() -- line: 595
        -- upvalues: p47 (copy), p48 (copy), t13 (copy), default (copy), ReplicatedStorage (copy), Workspace (copy), v2 (copy)
        local ElectricDashTrail, ElectricFillerTrail = ReplicatedStorage.Assets.Effects.ElectricDashTrail, ReplicatedStorage.Assets.Effects.ElectricFillerTrail

        if p48:WaitForChild("LeftLowerArm", 5) then
            local clone = ElectricDashTrail:Clone()
            local clone2 = ElectricFillerTrail:Clone()

            clone.Parent = v2
            clone.Attachment0 = p48.LeftLowerArm.LeftElbowRigAttachment
            clone.Attachment1 = p48.LeftLowerArm.LeftWristRigAttachment
            clone2.Parent = v2
            clone2.Attachment0 = p48.LeftLowerArm.LeftElbowRigAttachment
            clone2.Attachment1 = p48.LeftLowerArm.LeftWristRigAttachment
            table.insert(t13, clone)
            table.insert(t13, clone2)

            if p48:WaitForChild("RightLowerArm", 5) then
                local clone = ElectricDashTrail:Clone()
                local clone2 = ElectricFillerTrail:Clone()

                clone.Parent = v2
                clone.Attachment0 = p48.RightLowerArm.RightElbowRigAttachment
                clone.Attachment1 = p48.RightLowerArm.RightWristRigAttachment
                clone2.Parent = v2
                clone2.Attachment0 = p48.RightLowerArm.RightElbowRigAttachment
                clone2.Attachment1 = p48.RightLowerArm.RightWristRigAttachment
                table.insert(t13, clone)
                table.insert(t13, clone2)

                if p48:WaitForChild("LeftLowerLeg", 5) then
                    local clone = ElectricDashTrail:Clone()
                    local clone2 = ElectricFillerTrail:Clone()

                    clone.Parent = v2
                    clone.Attachment0 = p48.LeftLowerLeg.LeftKneeRigAttachment
                    clone.Attachment1 = p48.LeftLowerLeg.LeftAnkleRigAttachment
                    clone2.Parent = v2
                    clone2.Attachment0 = p48.LeftLowerLeg.LeftKneeRigAttachment
                    clone2.Attachment1 = p48.LeftLowerLeg.LeftAnkleRigAttachment
                    table.insert(t13, clone)
                    table.insert(t13, clone2)

                    if p48:WaitForChild("RightLowerLeg", 5) then
                        local clone = ElectricDashTrail:Clone()
                        local clone2 = ElectricFillerTrail:Clone()

                        clone.Parent = v2
                        clone.Attachment0 = p48.RightLowerLeg.RightKneeRigAttachment
                        clone.Attachment1 = p48.RightLowerLeg.RightAnkleRigAttachment
                        clone2.Parent = v2
                        clone2.Attachment0 = p48.RightLowerLeg.RightKneeRigAttachment
                        clone2.Attachment1 = p48.RightLowerLeg.RightAnkleRigAttachment
                        table.insert(t13, clone)
                        table.insert(t13, clone2)

                        return
                    end

                    if p47.Character == p48 and p48:IsDescendantOf(Workspace) then
                        default.Warn("Timed out waiting for " .. p48:GetFullName() .. ".RightLowerLeg")
                    end
                elseif p47.Character == p48 and p48:IsDescendantOf(Workspace) then
                    default.Warn("Timed out waiting for " .. p48:GetFullName() .. ".LeftLowerLeg")
                end
            elseif p47.Character == p48 and p48:IsDescendantOf(Workspace) then
                default.Warn("Timed out waiting for " .. p48:GetFullName() .. ".RightLowerArm")
            end
        elseif p47.Character == p48 and p48:IsDescendantOf(Workspace) then
            default.Warn("Timed out waiting for " .. p48:GetFullName() .. ".LeftLowerArm")
        end

        return nil
    end)

    return t13
end

KnitClient.CreateController(self.new())

return nil
