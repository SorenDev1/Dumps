-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local SyncEventPriority = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "sync-event", "out").SyncEventPriority
local InQuad = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").InQuad
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, Workspace = services.Players, services.ReplicatedStorage, services.RunService, services.Workspace
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "string-utils")
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local CFrameUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cframe", "cframe-util").CFrameUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local SkeletonKitBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "skeleton", "skeleton-kit-balance").SkeletonKitBalance
local SkeletonKitUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "skeleton", "skeleton-kit-util").SkeletonKitUtil
local ArmorSlot = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "armor-slot").ArmorSlot
local default3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local isUsingKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "kit-util").isUsingKit
local MathUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "math-util").MathUtil
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local SkeletonKitReviveBarGUI = RuntimeLib.import(script, script.Parent, "skeleton-kit-revive-bar-gui").SkeletonKitReviveBarGUI
local SkeletonKitReviveCooldownBarGUI = RuntimeLib.import(script, script.Parent, "skeleton-kit-revive-cooldown-bar-gui").SkeletonKitReviveCooldownBarGUI
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.Leather = 0
t1[0] = "Leather"
self.Iron = 1
t1[1] = "Iron"
self.Diamond = 2
t1[2] = "Diamond"
self.Emerald = 3
t1[3] = "Emerald"

local t4 = {
    [self.Leather] = images.kits.skeleton.skeleton_leather_armor_texture,
    [self.Iron] = images.kits.skeleton.skeleton_iron_armor_texture,
    [self.Diamond] = images.kits.skeleton.skeleton_diamond_armor_texture,
    [self.Emerald] = images.kits.skeleton.skeleton_emerald_armor_texture
}
local self2 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 61
        return "SkeletonKitController"
    end,
    __index = BaseKitController
})

self2.__index = self2

function self2.new(...) -- line: 67
    -- upvalues: self2 (copy)
    local self = setmetatable({}, self2)

    return self:constructor(...) or self
end

function self2.constructor(p1) -- line: 71
    -- upvalues: Maid (copy), BedwarsKit (copy), GameSound (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.SKELETON, {
        sounds = {
            GameSound.SKELETON_KIT_DISASSEMBLE,
            GameSound.SKELETON_KIT_REASSEMBLE,
            GameSound.SKELETON_KIT_SMOKE_LOOP
        }
    })
    p1.Name = "SkeletonKitController"
    p1.playerReviveStateData = {}
    p1.playerReviveMeterMaids = {}
    p1.localReviveCooldownMaid = Maid.new()
    p1.poisonStatusMaid = Maid.new()
end

function self2.KnitStart(p2) -- line: 81
    -- upvalues: BaseKitController (copy)
    BaseKitController.KnitStart(p2)
end

function self2.onKitLocalActivated(_, _) -- line: 84
end

function self2.onKitLocalDeactivated(_) -- line: 86
end

function self2.onKitReplicationActivated(p6, p7) -- line: 88
    -- upvalues: Flamework (copy), AudioManager (copy), KnitClient (copy), KnitClient2 (copy), SyncEventPriority (copy), InQuad (copy), Maid (copy), src2 (copy), default (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), default2 (copy), ClientSyncEvents (copy), AbilityId (copy), CFrameUtil (copy), EntityUtil (copy), BedwarsKit (copy), SkeletonKitBalance (copy), SkeletonKitUtil (copy), ArmorSlot (copy), default3 (copy), GameSound (copy), isUsingKit (copy), MathUtil (copy), SkeletonKitReviveBarGUI (copy), SkeletonKitReviveCooldownBarGUI (copy)
    default3.Client:Get("SkeletonKit_StartReviveState"):Connect(function(p8) -- line: 89
        -- upvalues: p6 (copy), p7 (copy), Flamework (copy), AudioManager (copy), KnitClient (copy), Maid (copy), src2 (copy), default (copy), Players (copy), RunService (copy), Workspace (copy), CFrameUtil (copy), SkeletonKitBalance (copy), GameSound (copy), MathUtil (copy), SkeletonKitReviveBarGUI (copy)
        local Character = p8.player.Character

        if not Character then
            return nil
        end

        local v5 = p6.playerReviveStateData[p8.player]

        if v5 then
            local transparencyMaid = v5.transparencyMaid

            if transparencyMaid ~= nil then
                transparencyMaid:DoCleaning()
            end

            local headFollowMaid = v5.headFollowMaid

            if headFollowMaid ~= nil then
                headFollowMaid:DoCleaning()
            end
        end

        local t8 = {}

        p6.playerReviveStateData[p8.player] = t8

        if SkeletonKitBalance.FreezeMovementDuration > 0 and p8.player == Players.LocalPlayer and Workspace:GetServerTimeNow() < p8.stoppedMovementEndTime then
            local v6 = KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
                moveSpeedMultiplier = 0,
                blockSprint = true
            })

            task.delay(p8.stoppedMovementEndTime - Workspace:GetServerTimeNow(), function() -- line: 119
                -- upvalues: v6 (copy)
                v6.Destroy()
            end)
        end

        if p8.player == Players.LocalPlayer and (SkeletonKitBalance.DisableSprintDuringReviveState == true or SkeletonKitBalance.SpeedMultiplierDuringReviveState ~= 1 or not false) then
            local v7 = KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
                blockSprint = SkeletonKitBalance.DisableSprintDuringReviveState,
                moveSpeedMultiplier = SkeletonKitBalance.SpeedMultiplierDuringReviveState
            })
            local v8 = Maid.new()

            v8:GiveTask(function() -- line: 132
                -- upvalues: v7 (copy)
                v7.Destroy()
            end)
            t8.disableSprintMaid = v8
        end

        AudioManager:playAudio(GameSound.SKELETON_KIT_DISASSEMBLE, {
            position = Character:GetPivot().Position,
            parent = Character
        })
        Character.Archivable = true

        local Children = Character:GetChildren()

        local function v9(p9) -- line: 145
            return p9:IsA("BasePart")
        end

        local t9 = {}
        local n1 = 0

        for v10, v11 in Children do
            local _ = v10 - 1

            if v11:IsA("BasePart") == true then
                n1 += 1
                t9[n1] = v11
            end
        end

        local v12 = Character:FindFirstChild("3DClothing")

        if v12 ~= nil then
            local Children = v12:GetChildren()

            local function v13(p10) -- line: 162
                return p10:IsA("BasePart")
            end

            v12 = {}

            local n2 = 0

            for v14, v15 in Children do
                local _ = v14 - 1

                if v15:IsA("BasePart") == true then
                    n2 += 1
                    v12[n2] = v15
                end
            end
        end

        local t10 = {}
        local t11 = {}
        local t12 = {}

        if v12 ~= nil then
            for v16, v17 in v12 do
                local _ = v16 - 1

                if v17.Name ~= "Head" then
                    local clone = v17:Clone()

                    clone:SetAttribute("NoSuffocation", true)
                    table.insert(t11, clone)
                    clone:ClearAllChildren()
                    clone.Parent = Workspace
                    clone.Anchored = false
                    clone.CanCollide = true
                    clone.CollisionGroup = "DisablePlayerCollisions"
                end
            end
        end

        local function v18(p11) -- line: 200
            -- upvalues: t10 (copy), t11 (copy), t12 (copy), Workspace (copy), MathUtil (copy)
            if p11.Name == "HumanoidRootPart" or p11.Name == "Head" then
                return nil
            end

            local clone = p11:Clone()

            clone:SetAttribute("NoSuffocation", true)
            table.insert(t10, clone)
            t12[clone] = p11
            clone:ClearAllChildren()
            clone.Parent = Workspace
            clone.Anchored = false
            clone.CanCollide = true
            clone.CollisionGroup = "DisablePlayerCollisions"

            local v19

            for v20, v21 in t11 do
                local _ = v20 - 1

                if v21.Name == p11.Name == true then
                    v19 = v21
                    break
                end

                v19 = nil
            end

            if v19 then
                local WeldConstraint = Instance.new("WeldConstraint")

                WeldConstraint.Part0 = v19
                WeldConstraint.Part1 = clone
                WeldConstraint.Parent = v19
            end

            clone:ApplyImpulse(Vector3.new(MathUtil.randomFloatMaxInclusive(-1, 1), MathUtil.randomFloatMaxInclusive(0, 1), MathUtil.randomFloatMaxInclusive(-1, 1)).Unit * MathUtil.randomFloatMaxInclusive(5, 8) * clone.Mass)
        end

        for v24, v25 in t9 do
            v18(v25, v24 - 1, t9)
        end

        t8.clonedBodyParts = t10
        t8.clonedClothingParts = t11
        t8.clonedBodyPartToOriginalMap = t12

        local Head = Character:FindFirstChild("Head")
        local v26 = if Character == nil then Character else Character:FindFirstChild("HumanoidRootPart")

        if Head and v26 then
            local clone = Head:Clone()

            clone.Anchored = false
            clone.CanCollide = false
            clone.CanTouch = false
            clone.CanQuery = false
            clone:SetAttribute("NoSuffocation", true)
            clone.Name = "SkeletonKit_HeadClone"

            local Children = clone:GetChildren()

            local function v27(p12) -- line: 272
                if p12:IsA("SpecialMesh") then
                    return nil
                end

                p12:Destroy()
            end

            for v28, v29 in Children do
                local _ = v28 - 1

                if not v29:IsA("SpecialMesh") then
                    v29:Destroy()
                end
            end

            clone.Parent = Workspace
            t8.head = clone

            local v30 = Character:FindFirstChild("3DClothing")

            if v30 ~= nil then
                v30 = v30:FindFirstChild("Head")
            end

            if v30 then
                local clone2 = v30:Clone()

                clone2.CanCollide = false
                clone2.CanTouch = false
                clone2.CanQuery = false
                clone2.Parent = clone
                clone2.Name = "SkeletonKit_HeadClothingClone"
                t8.headClothing = clone2

                local WeldConstraint = Instance.new("WeldConstraint")

                WeldConstraint.Part0 = clone2
                WeldConstraint.Part1 = clone
                WeldConstraint.Parent = clone2
            end

            local n3 = 0
            local v31 = false
            local connection

            connection = RunService.Heartbeat:Connect(function(p13) -- line: 308
                -- upvalues: p8 (copy), Character (copy), v26 (copy), clone (copy), n3 (ref), v31 (ref), connection (ref), KnitClient (copy), Players (copy), CFrameUtil (copy)
                local v32 = Character

                if Character ~= nil then
                    v32 = Character.Parent
                end

                local v33 = v32 == nil

                if not v33 then
                    local v34 = v26

                    if v26 ~= nil then
                        v34 = v26.Parent
                    end

                    v33 = v34 == nil
                end

                if v33 then
                    connection:Disconnect()

                    return nil
                end

                clone:PivotTo(v26.CFrame)

                local v38 = v26:GetPivot().Position - Vector3.new(0, 1.6, 0) + Vector3.new(0, (math.sin(n3 * 13) + 1) / 2 * 2 + 0.5, 0)

                CFrameUtil.setPosition(clone, v38)
                n3 += p13

                if p8.player == Players.LocalPlayer then
                    if KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective() == 0 and not v31 then
                        v31 = true

                        local Descendants = clone:GetDescendants()

                        local function v39(p14) -- line: 342
                            if p14:IsA("BasePart") then
                                p14.Transparency = 1
                            end
                        end

                        for v40, v41 in Descendants do
                            local _ = v40 - 1

                            if v41:IsA("BasePart") then
                                v41.Transparency = 1
                            end
                        end
                    elseif KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective() ~= 0 and v31 then
                        v31 = false

                        local Descendants = clone:GetDescendants()

                        local function v42(p15) -- line: 353
                            if p15:IsA("BasePart") then
                                p15.Transparency = 0
                            end
                        end

                        for v43, v44 in Descendants do
                            local _ = v43 - 1

                            if v44:IsA("BasePart") then
                                v44.Transparency = 0
                            end
                        end
                    end
                end
            end)
            t8.headFollowMaid = Maid.new()
            t8.headFollowMaid:GiveTask(function() -- line: 366
                -- upvalues: connection (ref)
                connection:Disconnect()
            end)
        end

        Character.Archivable = false

        local t13 = {
            transparency = 1
        }

        KnitClient.Controllers.CharacterTransparencyController:getTransparencyModifier(Character):addModifier(t13)

        if Character ~= nil then
            Character:SetAttribute("DisableInvisibilityFootstepParticles", true)
        end

        local v45 = Maid.new()

        v45:GiveTask(function() -- line: 383
            -- upvalues: Character (copy), t13 (copy), KnitClient (copy)
            KnitClient.Controllers.CharacterTransparencyController:getTransparencyModifier(Character):removeModifier(t13)

            if Character ~= nil then
                Character:SetAttribute("DisableInvisibilityFootstepParticles", false)
            end
        end)
        t8.transparencyMaid = v45

        if p8.player == Players.LocalPlayer then
            KnitClient.Controllers.ViewmodelController:setHandItemVisibilityMode(false)
            v45:GiveTask(function() -- line: 394
                -- upvalues: KnitClient (copy)
                KnitClient.Controllers.ViewmodelController:setHandItemVisibilityMode(true)
            end)
        end

        if p6.playerReviveMeterMaids[p8.player] ~= nil then
            local v46 = p6.playerReviveMeterMaids[p8.player]

            if v46 ~= nil then
                v46:DoCleaning()
            end

            p6.playerReviveMeterMaids[p8.player] = nil
        end

        if p8.player == Players.LocalPlayer then
            local v47 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src2.createElement(SkeletonKitReviveBarGUI, {
                IsOnActionBar = true,
                Target = Character:FindFirstChild("HumanoidRootPart"),
                StartServerTime = p8.startServerTime,
                EndServerTime = p8.reviveEndServerTime
            }))
            local v48 = Maid.new()

            v48:GiveTask(v47)
            p6.playerReviveMeterMaids[p8.player] = v48
        else
            local v49 = p8.reviveEndServerTime - Workspace:GetServerTimeNow()
            local _ = Workspace:GetServerTimeNow() + v49
            local v50 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

            if not v50 then
                default.Warn("Timed out waiting for " .. Players.LocalPlayer:GetFullName() .. ".PlayerGui")

                return nil
            end

            local SkeletonKitReviveBarGUI2 = src2.mount(src2.createElement(SkeletonKitReviveBarGUI, {
                IsOnActionBar = false,
                Target = Character:FindFirstChild("HumanoidRootPart"),
                StartServerTime = p8.startServerTime,
                EndServerTime = p8.reviveEndServerTime
            }), v50, "SkeletonKitReviveBarGUI")
            local v51 = Maid.new()

            v51:GiveTask(function() -- line: 428
                -- upvalues: SkeletonKitReviveBarGUI2 (copy), src2 (copy)
                src2.unmount(SkeletonKitReviveBarGUI2)
            end)
            p6.playerReviveMeterMaids[p8.player] = v51
        end

        p7:GiveTask(function() -- line: 448
            -- upvalues: t8 (copy)
            local transparencyMaid = t8.transparencyMaid

            if transparencyMaid ~= nil then
                transparencyMaid:DoCleaning()
            end

            local headFollowMaid = t8.headFollowMaid

            if headFollowMaid ~= nil then
                headFollowMaid:DoCleaning()
            end

            local disableSprintMaid = t8.disableSprintMaid

            if disableSprintMaid ~= nil then
                disableSprintMaid:DoCleaning()
            end

            local clonedBodyParts = t8.clonedBodyParts

            if clonedBodyParts ~= nil then
                local function v52(p16) -- line: 463
                    return p16:Destroy()
                end

                for v53, v54 in clonedBodyParts do
                    local _ = v53 - 1

                    v54:Destroy()
                end
            end

            local clonedClothingParts = t8.clonedClothingParts

            if clonedClothingParts ~= nil then
                local function v55(p17) -- line: 472
                    return p17:Destroy()
                end

                for v56, v57 in clonedClothingParts do
                    local _ = v56 - 1

                    v57:Destroy()
                end
            end
        end)
        task.delay(SkeletonKitBalance.ReviveStateDuration + 5, function() -- line: 481
            -- upvalues: p8 (copy), t8 (copy), p6 (copy)
            if p6.playerReviveStateData[p8.player] ~= t8 then
                return
            end

            local transparencyMaid = t8.transparencyMaid

            if transparencyMaid ~= nil then
                transparencyMaid:DoCleaning()
            end

            local headFollowMaid = t8.headFollowMaid

            if headFollowMaid ~= nil then
                headFollowMaid:DoCleaning()
            end

            local disableSprintMaid = t8.disableSprintMaid

            if disableSprintMaid ~= nil then
                disableSprintMaid:DoCleaning()
            end

            local clonedBodyParts = t8.clonedBodyParts

            if clonedBodyParts ~= nil then
                local function v58(p18) -- line: 500
                    return p18:Destroy()
                end

                for v59, v60 in clonedBodyParts do
                    local _ = v59 - 1

                    v60:Destroy()
                end
            end

            local clonedClothingParts = t8.clonedClothingParts

            if clonedClothingParts ~= nil then
                local function v61(p19) -- line: 509
                    return p19:Destroy()
                end

                for v62, v63 in clonedClothingParts do
                    local _ = v62 - 1

                    v63:Destroy()
                end
            end
        end)
    end)
    default3.Client:Get("SkeletonKit_EndReviveState"):Connect(function(p20) -- line: 520
        -- upvalues: p6 (copy), Flamework (copy), AudioManager (copy), KnitClient (copy), InQuad (copy), src2 (copy), Players (copy), Workspace (copy), default2 (copy), ClientSyncEvents (copy), SkeletonKitBalance (copy), GameSound (copy), SkeletonKitReviveCooldownBarGUI (copy)
        task.spawn(function() -- line: 521
            -- upvalues: p20 (copy), p6 (copy), Flamework (copy), AudioManager (copy), KnitClient (copy), InQuad (copy), src2 (copy), Players (copy), Workspace (copy), default2 (copy), ClientSyncEvents (copy), SkeletonKitBalance (copy), GameSound (copy), SkeletonKitReviveCooldownBarGUI (copy)
            if p6.playerReviveMeterMaids[p20.player] ~= nil then
                local v64 = p6.playerReviveMeterMaids[p20.player]

                if v64 ~= nil then
                    v64:DoCleaning()
                end

                p6.playerReviveMeterMaids[p20.player] = nil
            end

            local v65 = p6.playerReviveStateData[p20.player]

            if not v65 then
                return nil
            end

            if p20.successfulRevive then
                if p20.player == Players.LocalPlayer then
                    local v66 = KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
                        moveSpeedMultiplier = 0,
                        blockSprint = true
                    })

                    task.delay(SkeletonKitBalance.ReviveReassembleDuration + 0.1, function() -- line: 551
                        -- upvalues: v66 (copy)
                        v66.Destroy()
                    end)

                    local cooldown = ClientSyncEvents.AbilityCooldownModifierCheck:fire(SkeletonKitBalance.ReviveCooldown).cooldown
                    local v67 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src2.createElement(SkeletonKitReviveCooldownBarGUI, {
                        StartServerTime = p20.serverStartTime,
                        EndServerTime = p20.serverStartTime + cooldown
                    }))

                    p6.localReviveCooldownMaid:GiveTask(v67)

                    local v68 = p20.serverStartTime + cooldown - Workspace:GetServerTimeNow()

                    task.delay(v68, function() -- line: 563
                        -- upvalues: p6 (copy)
                        p6.localReviveCooldownMaid:DoCleaning()
                    end)
                end

                local v69 = p20.serverStartTime + SkeletonKitBalance.ReviveReassembleDuration - Workspace:GetServerTimeNow()
                local headFollowMaid = v65.headFollowMaid

                if headFollowMaid ~= nil then
                    headFollowMaid:DoCleaning()
                end

                if v65.head then
                    v65.head.CanCollide = false
                    v65.head.CanTouch = false
                    v65.head.CanQuery = false
                    v65.head.Anchored = true
                end

                local clonedBodyParts = v65.clonedBodyParts

                if clonedBodyParts ~= nil then
                    local function v70(p21) -- line: 584
                        p21.CanCollide = false
                        p21.CanTouch = false
                        p21.CanQuery = false
                        p21.Anchored = true
                    end

                    for v71, v72 in clonedBodyParts do
                        local _ = v71 - 1

                        v72.CanCollide = false
                        v72.CanTouch = false
                        v72.CanQuery = false
                        v72.Anchored = true
                    end
                end

                if v69 < 1 then
                    local _ = Workspace:GetServerTimeNow() + 1

                    v69 = 1
                end

                local headFollowMaid2 = v65.headFollowMaid

                if headFollowMaid2 ~= nil then
                    headFollowMaid2:DoCleaning()
                end

                local Character = p20.player.Character

                if Character then
                    AudioManager:playAudio(GameSound.SKELETON_KIT_REASSEMBLE, {
                        position = Character:GetPivot().Position,
                        parent = Character
                    })
                end

                local Character2 = p20.player.Character

                if Character2 ~= nil then
                    Character2 = Character2:FindFirstChild("Head")
                end

                local t14 = {}

                if v65.head then
                    t14[v65.head] = v65.head:GetPivot()
                end

                local clonedBodyParts2 = v65.clonedBodyParts

                if clonedBodyParts2 ~= nil then
                    for v73, v74 in clonedBodyParts2 do
                        local _ = v73 - 1

                        t14[v74] = v74:GetPivot()
                    end
                end

                default2(v69, InQuad, function(p22) -- line: 635
                    -- upvalues: v65 (copy), Character2 (ref), t14 (copy)
                    if v65.head and Character2 then
                        v65.head:PivotTo(t14[v65.head]:Lerp(Character2:GetPivot(), p22))
                    end

                    local clonedBodyParts = v65.clonedBodyParts

                    if clonedBodyParts ~= nil then
                        for v75, v76 in clonedBodyParts do
                            local _ = v75 - 1
                            local clonedBodyPartToOriginalMap = v65.clonedBodyPartToOriginalMap

                            if clonedBodyPartToOriginalMap ~= nil then
                                clonedBodyPartToOriginalMap = clonedBodyPartToOriginalMap[v76]
                            end

                            if clonedBodyPartToOriginalMap then
                                v76:PivotTo(t14[v76]:Lerp(clonedBodyPartToOriginalMap:GetPivot(), p22))
                            end
                        end
                    end
                end, 0, 1):Play()
                task.wait(v69 + 0.1)

                local transparencyMaid = v65.transparencyMaid

                if transparencyMaid ~= nil then
                    transparencyMaid:DoCleaning()
                end

                local disableSprintMaid = v65.disableSprintMaid

                if disableSprintMaid ~= nil then
                    disableSprintMaid:DoCleaning()
                end

                local head = v65.head

                if head ~= nil then
                    head:Destroy()
                end

                local clonedBodyParts3 = v65.clonedBodyParts

                if clonedBodyParts3 ~= nil then
                    local function v77(p23) -- line: 679
                        return p23:Destroy()
                    end

                    for v78, v79 in clonedBodyParts3 do
                        local _ = v78 - 1

                        v79:Destroy()
                    end
                end

                local clonedClothingParts = v65.clonedClothingParts

                if clonedClothingParts ~= nil then
                    local function v80(p24) -- line: 688
                        return p24:Destroy()
                    end

                    for v81, v82 in clonedClothingParts do
                        local _ = v81 - 1

                        v82:Destroy()
                    end
                end
            else
                local transparencyMaid = v65.transparencyMaid

                if transparencyMaid ~= nil then
                    transparencyMaid:DoCleaning()
                end

                local headFollowMaid = v65.headFollowMaid

                if headFollowMaid ~= nil then
                    headFollowMaid:DoCleaning()
                end

                local disableSprintMaid = v65.disableSprintMaid

                if disableSprintMaid ~= nil then
                    disableSprintMaid:DoCleaning()
                end

                local clonedBodyParts = v65.clonedBodyParts

                if clonedBodyParts ~= nil then
                    local function v83(p25) -- line: 711
                        return p25:Destroy()
                    end

                    for v84, v85 in clonedBodyParts do
                        local _ = v84 - 1

                        v85:Destroy()
                    end
                end

                local clonedClothingParts = v65.clonedClothingParts

                if clonedClothingParts ~= nil then
                    local function v86(p26) -- line: 720
                        return p26:Destroy()
                    end

                    for v87, v88 in clonedClothingParts do
                        local _ = v87 - 1

                        v88:Destroy()
                    end
                end

                local head = v65.head

                if head ~= nil then
                    head:Destroy()
                end
            end

            p6.playerReviveStateData[p20.player] = nil
        end)
    end)
    default3.Client:Get("SkeletonKit_SpawnPoisonCloud"):Connect(function(p27) -- line: 739
        -- upvalues: ReplicatedStorage (copy), Workspace (copy)
        local v89 = p27.endServerTime - Workspace:GetServerTimeNow()

        if v89 <= 0 then
            return nil
        end

        local clone = ReplicatedStorage.Assets.Effects.SkeletonKit_Smoke:Clone()

        clone:PivotTo(CFrame.new(p27.position))
        clone.Parent = Workspace
        clone.Smoke:Emit(10)
        task.delay(v89, function() -- line: 748
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
    end)
    default3.Client:Get("SkeletonKit_PlayerEnteredPoisonCloud"):Connect(function(p28) -- line: 753
        -- upvalues: p6 (copy), KnitClient2 (copy), Players (copy), SkeletonKitBalance (copy)
        if p28.player ~= Players.LocalPlayer then
            return nil
        end

        p6.poisonStatusMaid:DoCleaning()

        if SkeletonKitBalance.PoisonDisablesJump then
            p6.poisonStatusMaid:GiveTask(KnitClient2.Controllers.JumpHeightController:getJumpModifier():addModifier({
                jumpHeightMultiplier = 0,
                airJumps = 0
            }))
        end

        if SkeletonKitBalance.PoisonDisablesSprint or SkeletonKitBalance.PoisonMoveSpeedMultiplier ~= 1 then
            p6.poisonStatusMaid:GiveTask(KnitClient2.Controllers.SprintController:getMovementStatusModifier():addModifier({
                blockSprint = SkeletonKitBalance.PoisonDisablesSprint,
                moveSpeedMultiplier = SkeletonKitBalance.PoisonMoveSpeedMultiplier
            }))
        end
    end)
    default3.Client:Get("SkeletonKit_PlayerExitedPoisonCloud"):Connect(function(p29) -- line: 773
        -- upvalues: p6 (copy), Players (copy)
        if p29.player ~= Players.LocalPlayer then
            return nil
        end

        p6.poisonStatusMaid:DoCleaning()
    end)
    ClientSyncEvents.CanUseLocalAbility:connect(function(p30) -- line: 779
        -- upvalues: Players (copy), AbilityId (copy), SkeletonKitUtil (copy)
        if p30.userCharacter ~= Players.LocalPlayer.Character or p30.ability ~= AbilityId.SKELETON_ABILITY then
            return nil
        end

        if p30.userCharacter:GetAttribute(SkeletonKitUtil.ReviveStateAttribute) == true or SkeletonKitUtil.isReassembling(p30.userCharacter) then
            p30:setCancelled(true)
        end
    end)
    ClientSyncEvents.PlaceBlock:connect(function(p31) -- line: 792
        -- upvalues: p6 (copy), Players (copy)
        if not p6:isPlayerInReviveState(Players.LocalPlayer) then
            return nil
        end

        p31:setCancelled(true)
    end)
    ClientSyncEvents.EntityEquipArmorVisuals:connect(function(p32) -- line: 799
        -- upvalues: EntityUtil (copy), BedwarsKit (copy), isUsingKit (copy)
        local v90 = p32.entity:getInstance()

        if not v90 then
            return nil
        end

        local v91 = EntityUtil:getPlayerFromEntityInstance(v90)

        if not v91 or not isUsingKit(v91, BedwarsKit.SKELETON) or v91:GetAttribute("UsingKitSkinModel") ~= true then
            return nil
        end

        p32.hideArmor = true
    end)
    KnitClient.Controllers.CombatController:onEntityDeath(function(p33) -- line: 819
        -- upvalues: p6 (copy), Players (copy)
        if not Players:GetPlayerFromCharacter(p33.entityInstance) then
            return nil
        end

        p6.localReviveCooldownMaid:DoCleaning()
    end)
    ClientSyncEvents.EntityChangeArmorSlotItem:connect(function(p34) -- line: 826
        -- upvalues: p6 (copy), EntityUtil (copy), BedwarsKit (copy), ArmorSlot (copy), isUsingKit (copy)
        if p34.item == nil or p34.armorSlot ~= ArmorSlot.CHESTPLATE then
            return nil
        end

        local v92 = p34.entity:getInstance()

        if not v92 then
            return nil
        end

        local v93 = EntityUtil:getPlayerFromEntityInstance(v92)

        if not v93 or not isUsingKit(v93, BedwarsKit.SKELETON) then
            return nil
        end

        local v94 = p6:getArmorTypeFromItemName(p34.item.Name)

        if v94 == nil or v93:GetAttribute("UsingKitSkinModel") ~= true then
            return nil
        end

        p6:setCharacterArmorTexture(v92, v94)
    end)
    p7:GiveTask(ClientSyncEvents.SwordSwing:setPriority(SyncEventPriority.HIGHEST):connect(function(p35) -- line: 854
        -- upvalues: p6 (copy), Players (copy)
        p6:cancelEventIfPlayerIsInReviveState(Players.LocalPlayer, p35, true)
    end))
    p7:GiveTask(ClientSyncEvents.BeginProjectileTargeting:connect(function(p36) -- line: 857
        -- upvalues: p6 (copy), Players (copy)
        p6:cancelEventIfPlayerIsInReviveState(Players.LocalPlayer, p36, true)
    end))
    p7:GiveTask(ClientSyncEvents.ProjectileTargetingEnded:connect(function(p37) -- line: 860
        -- upvalues: p6 (copy), Players (copy)
        p6:cancelEventIfPlayerIsInReviveState(Players.LocalPlayer, p37, true)
    end))
    p7:GiveTask(ClientSyncEvents.ProjectileLaunched:connect(function(p38) -- line: 863
        -- upvalues: p6 (copy), EntityUtil (copy)
        if not p38.shooter then
            return nil
        end

        local v96 = EntityUtil:getPlayerFromEntityInstance(p38.shooter)

        if not v96 then
            return nil
        end

        p6:cancelEventIfPlayerIsInReviveState(v96, p38, true)
    end))
    p7:GiveTask(ClientSyncEvents.StartLaunchProjectile:connect(function(p39) -- line: 873
        -- upvalues: p6 (copy), Players (copy)
        p6:cancelEventIfPlayerIsInReviveState(Players.LocalPlayer, p39, true)
    end))
    p7:GiveTask(ClientSyncEvents.StartConsuming:connect(function(p40) -- line: 876
        -- upvalues: p6 (copy), Players (copy)
        p6:cancelEventIfPlayerIsInReviveState(Players.LocalPlayer, p40)
    end))
end

function self2.onKitReplicationDeactivated(_) -- line: 880
end

function self2.onInnateAbilityEnabled(_, _, _) -- line: 882
end

function self2.onAbilityUsed(_, _, _) -- line: 884
end

function self2.isPlayerInReviveState(p48, p49) -- line: 886
    return p48.playerReviveStateData[p49] ~= nil
end

function self2.setCharacterArmorTexture(_, p51, p52) -- line: 891
    -- upvalues: t4 (copy)
    local v97 = p51:FindFirstChild("3DClothing")

    if v97 ~= nil then
        v97 = v97:FindFirstChild("UpperTorso")
    end

    local v98 = t4[p52]
    local v99 = v97 and v98

    if v99 ~= "" and v99 then
        v97.TextureID = v98
    end
end

function self2.getArmorTypeFromItemName(_, p54) -- line: 904
    -- upvalues: v1 (copy), self (copy)
    local v100 = string.lower(p54)

    if v1.includes(v100, "leather") then
        return self.Leather
    end

    if v1.includes(v100, "iron") then
        return self.Iron
    end

    if v1.includes(v100, "diamond") then
        return self.Diamond
    end

    if v1.includes(v100, "emerald") then
        return self.Emerald
    end
end

function self2.cancelEventIfPlayerIsInReviveState(p55, p56, p57, p58) -- line: 919
    -- upvalues: Players (copy), BedwarsKit (copy), SkeletonKitUtil (copy), isUsingKit (copy)
    local v101 = p58 ~= nil and p58

    if not p56 or Players.LocalPlayer ~= p56 or not isUsingKit(p56, BedwarsKit.SKELETON) then
        return nil
    end

    if p55:isPlayerInReviveState(p56) or v101 and SkeletonKitUtil.isReassembling(p56.Character) then
        p57:setCancelled(true)
    end
end

KnitClient.CreateController(self2.new())

return nil
