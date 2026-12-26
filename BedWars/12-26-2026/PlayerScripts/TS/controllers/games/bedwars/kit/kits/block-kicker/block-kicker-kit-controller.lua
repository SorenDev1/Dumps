-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AnimationUtil, GameQueryUtil, AudioManager = out.AudioCategory, out.AnimationUtil, out.GameQueryUtil, out.AudioManager
local WatchCollectionTag = out.WatchCollectionTag
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, TweenService = services.Players, services.ReplicatedStorage, services.RunService, services.TweenService
local Workspace = services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local ProjectileUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "combat", "projectile-util").ProjectileUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local BlockKickerKitAttributes = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "block-kicker", "block-kicker-kit-attributes").BlockKickerKitAttributes
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local StatusEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-util").StatusEffectUtil
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local GetAttribute = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "typesafe-attributes").GetAttribute
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local t1 = {
    AnimationType.KICK_1,
    AnimationType.KICK_2,
    AnimationType.KICK_3,
    AnimationType.KICK_4,
    AnimationType.KICK_5
}
local t2 = {
    GameSound.BLOCK_KICKER_KIT_BLOCK_IMPACT_1,
    GameSound.BLOCK_KICKER_KIT_BLOCK_IMPACT_2,
    GameSound.BLOCK_KICKER_KIT_BLOCK_IMPACT_3,
    GameSound.BLOCK_KICKER_KIT_BLOCK_IMPACT_4
}
local t3 = {
    GameSound.BLOCK_KICKER_KIT_BLOCK_KICK_1,
    GameSound.BLOCK_KICKER_KIT_BLOCK_KICK_2,
    GameSound.BLOCK_KICKER_KIT_BLOCK_KICK_3,
    GameSound.BLOCK_KICKER_KIT_BLOCK_KICK_4,
    GameSound.BLOCK_KICKER_KIT_BLOCK_KICK_5
}
local t4 = {
    GameSound.BLOCK_KICKER_KIT_MITIGATE_DAMAGE_1,
    GameSound.BLOCK_KICKER_KIT_MITIGATE_DAMAGE_2,
    GameSound.BLOCK_KICKER_KIT_MITIGATE_DAMAGE_3,
    GameSound.BLOCK_KICKER_KIT_MITIGATE_DAMAGE_4,
    GameSound.BLOCK_KICKER_KIT_MITIGATE_DAMAGE_5
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 46
        return "BlockKickerKitController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 52
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 56
    -- upvalues: make (copy), Workspace (copy), AnimationType (copy), BedwarsKit (copy), GameSound (copy), BaseKitController (copy), t1 (copy), t2 (copy), t3 (copy), t4 (copy)
    local BLOCK_KICKER = BedwarsKit.BLOCK_KICKER
    local t8 = {}
    local t9 = {}
    local v3 = #t9
    local v4 = #t1

    table.move(t1, 1, v4, v3 + 1, t9)
    t9[v3 + v4 + 1] = AnimationType.KICKER_STOMP
    t8.animations = t9

    local t10 = {}
    local v5 = #t10
    local v6 = #t2

    table.move(t2, 1, v6, v5 + 1, t10)

    local v7 = v5 + v6
    local v8 = #t3

    table.move(t3, 1, v8, v7 + 1, t10)

    local v9 = v7 + v8
    local v10 = #t4

    table.move(t4, 1, v10, v9 + 1, t10)

    local v11 = v9 + v10

    t10[v11 + 1] = GameSound.BLOCK_KICKER_KIT_STOMP
    t10[v11 + 2] = GameSound.BLOCK_KICKER_KIT_BLOCKS_ORBITING
    t8.sounds = t10
    BaseKitController.constructor(p1, BLOCK_KICKER, t8)
    p1.Name = "BlockKickerKitController"
    p1.blocks = {}
    p1.blockProjectiles = {}
    p1.camera = Workspace.CurrentCamera
    p1.blockModelFolder = make("Folder", {
        Name = "BlockKickerBlocks",
        Parent = Workspace
    })
    p1.projectileModelSet = {}
end

function self.KnitStart(p2) -- line: 93
    -- upvalues: BaseKitController (copy)
    BaseKitController.KnitStart(p2)
end

function self.onKitLocalActivated(_, _) -- line: 96
end

function self.onKitLocalDeactivated(p5) -- line: 98
    -- upvalues: Players (copy)
    p5:removeAllBlocksFromPlayer(Players.LocalPlayer)
end

function self.onKitReplicationActivated(p6, p7) -- line: 101
    -- upvalues: WatchCollectionTag (copy), KnitClient (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), ClientSyncEvents (copy), AbilityId (copy), EntityUtil (copy), default2 (copy)
    p7:GiveTask(ClientSyncEvents.CanUseLocalAbility:connect(function(p8) -- line: 103
        -- upvalues: p6 (copy), Players (copy), AbilityId (copy), EntityUtil (copy)
        if p8.userCharacter ~= Players.LocalPlayer.Character or p8.ability ~= AbilityId.BLOCK_KICK and p8.ability ~= AbilityId.BLOCK_STOMP then
            return nil
        end

        local v12 = EntityUtil:getLocalPlayerEntity()

        if v12 ~= nil then
            v12 = v12:isAlive()
        end

        if v12 then
            local v13 = p8.ability == AbilityId.BLOCK_KICK

            if v13 then
                local v14 = p6.blocks[Players.LocalPlayer]

                if v14 ~= nil then
                    v14 = #v14
                end

                if v14 == nil then
                    v14 = 0
                end

                v13 = v14 == 0
            end

            if v13 then
                p8:setCancelled(true)
            end

            return
        end

        p8:setCancelled(true)

        return nil
    end))
    p7:GiveTask(default2.Client:Get("BlockStomp"):Connect(function(p9) -- line: 137
        -- upvalues: p6 (copy), Players (copy)
        if Players.LocalPlayer ~= p9.player then
            p6:playStompEffect(p9.player)
        end

        p6:createBlocksForPlayer(p9.player, p9.blocks)
    end))
    p7:GiveTask(KnitClient.Controllers.CombatController:onEntityDeath(function(p10) -- line: 147
        -- upvalues: p6 (copy), Players (copy)
        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p10.entityInstance)

        if PlayerFromCharacter and p6.blocks[PlayerFromCharacter] ~= nil then
            p6:removeAllBlocksFromPlayer(PlayerFromCharacter)
        end
    end))
    p7:GiveTask(default2.Client:Get("BlockKick"):Connect(function(p11) -- line: 156
        -- upvalues: p6 (copy), Players (copy)
        if p11.player ~= Players.LocalPlayer then
            p6:playKickAnimation(p11.player, p11.kickCombo, p11.originPosition, p11.direction)
            p6:launchLocalBlockProjectile(p11.player, p11.originPosition, p11.direction, p11.projectileRefId)
        end
    end))
    p7:GiveTask(default2.Client:Get("BlockKickHit"):Connect(function(p12) -- line: 168
        -- upvalues: p6 (copy)
        p6:blockHit(p12.user, p12.hitPosition, p12.projectileRefId, p12.directHit)
    end))
    p7:GiveTask(default2.Client:Get("ConsumeBlock"):Connect(function(p13) -- line: 172
        -- upvalues: p6 (copy)
        p6:removeBlockFromDamageMitigation(p13.player)
    end))
    p7:GiveTask(WatchCollectionTag("VoidTerraBlock", function(p14) -- line: 175
        -- upvalues: p6 (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy)
        if p6.projectileModelSet[p14] ~= nil then
            return nil
        end

        p6.projectileModelSet[p14] = true

        local clone = ReplicatedStorage.Assets.Effects.Terra.VoidBlock:Clone()

        clone.Anchored = true
        clone.CanCollide = false
        clone.CanTouch = false
        clone.CanQuery = false
        clone:PivotTo(p14.CFrame)
        clone.Parent = p14

        local connection

        connection = RunService.Heartbeat:Connect(function(_) -- line: 192
            -- upvalues: p14 (copy), clone (copy), connection (ref), p6 (copy), Workspace (copy)
            if not p14:IsDescendantOf(Workspace) then
                p6.projectileModelSet[p14] = nil
                connection:Disconnect()

                return nil
            end

            clone:PivotTo(p14.CFrame)
        end)
    end))
end

function self.onKitReplicationDeactivated(_) -- line: 204
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 206
end

function self.onAbilityUsed(p20, p21, p22) -- line: 208
    -- upvalues: KnitClient (copy), KnitClient2 (copy), Players (copy), Workspace (copy), AbilityId (copy), ProjectileUtil (copy), EntityUtil (copy), BlockKickerKitAttributes (copy), default2 (copy), GetAttribute (copy)
    if p21 ~= Players.LocalPlayer.Character then
        return nil
    end

    local PlayerFromCharacter = Players:GetPlayerFromCharacter(p21)

    if not PlayerFromCharacter or not EntityUtil:getEntity(p21) then
        return nil
    end

    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character then
        return nil
    end

    if p22.ability == AbilityId.BLOCK_STOMP then
        local v15 = KnitClient2.Controllers.SprintController:getMovementStatusModifier():addModifier({
            moveSpeedMultiplier = 0,
            blockSprint = true
        })

        task.delay(0.7, function() -- line: 236
            -- upvalues: v15 (copy)
            v15.Destroy()
        end)
        p20:playStompEffect(PlayerFromCharacter)
    elseif p22.ability == AbilityId.BLOCK_KICK then
        local LookVector = Workspace.CurrentCamera.CFrame.LookVector

        if KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective() == 1 then
            LookVector = Vector3.new(LookVector.X, LookVector.Y + 0.35, LookVector.Z)
        end

        local v17 = p20:getKickBlockProjectileOriginPosition(Players.LocalPlayer.Character.PrimaryPart.Position, LookVector)
        local v18 = GetAttribute(PlayerFromCharacter, BlockKickerKitAttributes.BlockKickerKit_CurrentKickCombo)

        if v18 == nil then
            v18 = 0
        end

        p20:playKickAnimation(PlayerFromCharacter, v18, v17, LookVector)

        local v19 = KnitClient2.Controllers.SprintController:getMovementStatusModifier():addModifier({
            moveSpeedMultiplier = 0.5,
            blockSprint = true
        })

        task.delay(0.25, function() -- line: 261
            -- upvalues: v19 (copy)
            v19.Destroy()
        end)

        local v20 = ProjectileUtil.generateRefId()
        local v21 = p20:launchLocalBlockProjectile(PlayerFromCharacter, v17, LookVector, v20)

        default2.Client:Get("TryBlockKick"):SendToServer({
            originPosition = v17,
            direction = LookVector,
            projectileRefId = v20,
            blockType = v21
        })
    end
end

function self.playStompEffect(_, p24) -- line: 277
    -- upvalues: AudioCategory (copy), AnimationUtil (copy), AudioManager (copy), KnitClient (copy), KnitClient2 (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), BedwarsKitSkinMeta (copy), GameSound (copy), EffectUtil (copy)
    AnimationUtil:playAnimation(p24, GameAnimationUtil:getAssetId(AnimationType.KICKER_STOMP))
    task.wait(0.2)

    local Character = p24.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.CFrame
        end
    end

    if not Character then
        return nil
    end

    local clone = ReplicatedStorage.Assets.Effects.BlockStompShockwave:Clone()
    local CharacterPosition = Character.Position

    clone:PivotTo(CFrame.new(CharacterPosition + Vector3.new(0, -3, 0)))
    clone.Parent = Workspace
    EffectUtil:playEffects({
        clone
    }, nil)

    local BLOCK_KICKER_KIT_STOMP = GameSound.BLOCK_KICKER_KIT_STOMP
    local Character2 = p24.Character
    local v22 = BLOCK_KICKER_KIT_STOMP

    if Character2 then
        local terra = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(Character2)].terra
        local v24 = if terra == nil then terra else terra.stompSound

        if v24 == "" then
        elseif v24 then
            v22 = terra.stompSound
        end
    end

    AudioManager:playAudio(v22, {
        volumeMultiplier = 1,
        position = Character.Position,
        category = AudioCategory.EFFECTS
    })
    task.delay(0.2, function() -- line: 322
        -- upvalues: clone (copy), EffectUtil (copy)
        EffectUtil:disableEffects({
            clone
        })
    end)
    task.delay(1, function() -- line: 325
        -- upvalues: clone (copy)
        clone:Destroy()
    end)

    local v25 = p24 == Players.LocalPlayer

    if v25 then
        local Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character = Character:GetPivot()

            if Character ~= nil then
                Character = Character.Position
            end
        end

        v25 = Character
    end

    if v25 then
        KnitClient2.Controllers.ScreenShakeController:shake(Players.LocalPlayer.Character:GetPivot().Position, Vector3.new(0, -1, 0), {
            magnitude = 0.4,
            cycles = 5,
            duration = 0.5
        })
    end
end

function self.createBlocksForPlayer(p25, p26, p27) -- line: 348
    p25:removeAllBlocksFromPlayer(p26)

    local t11 = {}
    local n1 = 0

    for _, v26 in p27 do
        local v27 = p25:createBlock(p26, n1, #p27, v26.blockType, v26.blockPosition)

        if v27 then
            table.insert(t11, v27)
            n1 += 1
        end
    end

    p25.blocks[p26] = t11
end

function self.removeAllBlocksFromPlayer(p28, p29) -- line: 366
    local v28 = p28.blocks[p29]

    if not v28 then
        return nil
    end

    local function v29(p30) -- line: 373
        p30:Destroy()
    end

    for v30, v31 in v28 do
        local _ = v30 - 1

        v31:Destroy()
    end

    p28.blocks[p29] = nil
end

function self.createBlock(p31, p32, p33, p34, p35, p36) -- line: 383
    -- upvalues: BlockEngine (copy), KnitClient (copy), make (copy), default (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), TweenService (copy), Workspace (copy), EntityUtil (copy), BedwarsKitSkin (copy), BedwarsKitSkinMeta (copy), StatusEffectType (copy), StatusEffectUtil (copy)
    local Character = p32.Character

    if Character ~= nil then
        Character = Character:GetPivot()
    end

    local v32 = if Character == nil then Character else Character.Position

    if not Character then
        return nil
    end

    local v33 = false
    local v34
    local Character2 = p32.Character
    local v35 = BedwarsKitSkin.DEFAULT
    local v36

    if Character2 then
        local v37 = KnitClient.Controllers.KitSkinController:getKitSkin(Character2)

        v35 = v37

        local v38 = BedwarsKitSkinMeta[v37]

        if v38.terra then
            v36 = v38.terra.customBlock:Clone()
            v34 = v36
        end
    end

    if not v36 then
        local v39 = ReplicatedStorage:WaitForChild("Items", 10)

        if not v39 then
            default.Warn("Timed out waiting for " .. ReplicatedStorage:GetFullName() .. ".Items")

            return nil
        end

        local v40 = v39:WaitForChild(p35, 10)

        if not v40 then
            default.Warn("Timed out waiting for " .. v39:GetFullName() .. "." .. p35)

            return nil
        end

        local v41 = v40:WaitForChild("Handle", 3)

        if not v41 then
            default.Warn("Timed out waiting for " .. v40:GetFullName() .. ".Handle")

            return nil
        end

        v36 = v41:Clone()
        v34 = v36
    end

    local v42 = if p36 then BlockEngine:getWorldPosition(p36) else p31:getPositionAroundPlayer(Character, p33)

    if v36 then
        v36.Position = v42
        v36.CanCollide = false
        v36.CanQuery = false
        v36.Size = Vector3.new(1.5, 1.5, 1.5)
        v36.Anchored = true

        local Descendants = v36:GetDescendants()

        local function v43(p37) -- line: 449
            if p37:IsA("BasePart") then
                p37.Anchored = true
            end
        end

        for v44, v45 in Descendants do
            local _ = v44 - 1

            if v45:IsA("BasePart") then
                v45.Anchored = true
            end
        end

        v36.Name = p35
        v36.Parent = p31.blockModelFolder
        v36:SetAttribute("BlockOwner", p32.UserId)

        local v46 = EntityUtil:getEntity(p32)

        if v46 ~= nil then
            v46 = v46:getInstance()
        end

        if v46 and StatusEffectUtil:isActive(v46, StatusEffectType.INVISIBILITY) then
            v36.Transparency = 1

            local Descendants = v36:GetDescendants()

            local function v47(p38) -- line: 469
                if p38:IsA("Texture") then
                    p38.Transparency = 1
                end
            end

            for v48, v49 in Descendants do
                local _ = v48 - 1

                if v49:IsA("Texture") then
                    v49.Transparency = 1
                end
            end
        end
    else
        v36 = make("Part", {
            Size = Vector3.new(1.5, 1.5, 1.5),
            CanCollide = false,
            CanQuery = false,
            CanTouch = false,
            Anchored = true,
            Name = p35,
            Position = v42,
            Parent = Workspace
        })
        v34 = v36
    end

    if not v32 or not v36 then
        return v36
    end

    local v50 = 360 / p34 * 0.017453292519943295 * p33
    local v53 = v32 + Vector3.new(math.sin(v50) * 5, 0, math.cos(v50) * 5)

    make("BodyForce", {
        Name = "PartForce",
        Force = Vector3.new(0, Workspace.Gravity * v36.Mass, 0),
        Parent = v36
    })

    local v56 = TweenService:Create(v36, TweenInfo.new(0.5), {
        Position = v53
    })

    v56:Play()

    local n2 = 0

    v56.Completed:Connect(function() -- line: 499
        -- upvalues: p31 (copy), p32 (copy), v33 (ref), v34 (ref), v35 (ref), v50 (copy), n2 (ref), KnitClient (copy), Players (copy), RunService (copy), BedwarsKitSkinMeta (copy)
        local connection

        connection = RunService.Heartbeat:Connect(function(p39) -- line: 501
            -- upvalues: connection (ref), p31 (copy), p32 (copy), v33 (ref), v34 (ref), v35 (ref), v50 (copy), n2 (ref), KnitClient (copy), Players (copy), BedwarsKitSkinMeta (copy)
            if not v34 or v34.Parent ~= p31.blockModelFolder then
                return nil
            end

            local Character = p32.Character

            if Character ~= nil then
                Character = Character:GetPivot().Position
            end

            if not Character then
                connection:Disconnect()

                return nil
            end

            n2 += p39

            local v58 = math.sin(n2 * 2) * 1
            local v63 = Vector3.new(math.sin(n2 + v50) * 5, v58, math.cos(n2 + v50) * 5)
            local v69 = CFrame.Angles(math.sin(n2) * 3.141592653589793 / 24, math.cos(n2) * 3.141592653589793 / 24, math.sin(n2) * 3.141592653589793 / 24)
            local Character2 = p32.Character

            if Character2 then
                local v71 = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(Character2)]
                local terra = v71.terra

                if terra ~= nil then
                    terra = terra.blockRotation
                end

                if terra then
                    v69 = v71.terra

                    if v69 ~= nil then
                        v69 = v69.blockRotation(n2)
                    end
                end
            end

            v34:PivotTo(CFrame.new(Character + v63) * v69)

            for v73, descendant in (v34:GetDescendants()) do
                local _ = v73 - 1

                if descendant:IsA("BasePart") then
                    descendant:PivotTo(CFrame.new(Character + v63) * v69)
                end
            end

            if p32 ~= Players.LocalPlayer then
                return
            end

            local camera = p31.camera

            if camera ~= nil then
                camera = (camera.Focus.Position - p31.camera.CFrame.Position).Magnitude
            end

            if camera == 0 or camera ~= camera or not camera then
                return nil
            end

            if not (camera < 0.6) or v33 then
                if camera > 0.6 and v33 then
                    v33 = false
                    v34.Transparency = 0

                    local Children = v34:GetChildren()

                    local function v75(p40) -- line: 594
                        if p40:IsA("BasePart") or p40:IsA("Texture") then
                            p40.Transparency = 0
                        end
                    end

                    for v76, v77 in Children do
                        local _ = v76 - 1

                        if v77:IsA("BasePart") or v77:IsA("Texture") then
                            v77.Transparency = 0
                        end
                    end
                end
            else
                v33 = true

                local terra = BedwarsKitSkinMeta[v35].terra

                if terra ~= nil then
                    terra = terra.blockTransparency
                end

                if terra == nil then
                    terra = 0.75
                end

                v34.Transparency = terra

                for v78, child in (v34:GetChildren()) do
                    local _ = v78 - 1

                    if child:IsA("BasePart") or child:IsA("Texture") then
                        child.Transparency = terra
                    end
                end
            end
        end)
    end)

    return v34
end

function self.getPositionAroundPlayer(_, p42, p43) -- line: 610
    local v79 = select(2, p42:ToOrientation())
    local v80 = p43 % 6 / 6 * 6.283185307179586 - v79

    return (p42 + Vector3.new(math.cos(v80) * 3.5, 0, math.sin(v80) * 3.5)).Position
end

function self.launchLocalBlockProjectile(p44, p45, p46, p47, p48) -- line: 618
    -- upvalues: make (copy), Players (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy)
    if p45 == Players.LocalPlayer then
        local Character = p45.Character

        if Character ~= nil then
            Character = Character.PrimaryPart
        end

        if not Character then
            return nil
        end

        local v83 = p44:popBlock(p45)
        local v84, v85

        if v83 then
            v84 = make("Model", {})
            v85 = v84
            v83.Parent = v84
            v84.PrimaryPart = v83
        else
            v84 = ReplicatedStorage.Assets.Misc.BlockKickerBlock:Clone()
            v85 = v84
        end

        local PrimaryPart = v84.PrimaryPart

        if PrimaryPart ~= nil then
            local Children = PrimaryPart:GetChildren()

            local function v86(p49) -- line: 645
                if p49:IsA("Texture") then
                    p49.Transparency = 0
                end
            end

            for v87, v88 in Children do
                local _ = v87 - 1

                if v88:IsA("Texture") then
                    v88.Transparency = 0
                end
            end
        end

        v84.Parent = Workspace
        p44.blockProjectiles[p48] = v84

        local v89 = p44:getKickBlockProjectileOriginPosition(p46, p47)

        TweenService:Create(v84.PrimaryPart, TweenInfo.new(0.1), {
            Position = v89
        }):Play()
        task.delay(0.11, function() -- line: 664
            -- upvalues: p44 (copy), p48 (copy), v85 (ref)
            if p44.blockProjectiles[p48] == v85 then
                p44:destroyLocalBlockProjectile(p48)
            end
        end)

        if v83 ~= nil then
            v83 = v83.Name
        end

        return v83
    end

    local v90 = p44:popBlock(p45)

    if v90 ~= nil then
        v90:Destroy()
    end

    return nil
end

function self.destroyLocalBlockProjectile(p50, p51) -- line: 677
    local v91 = p50.blockProjectiles[p51]

    if v91 ~= nil then
        v91:Destroy()
    end

    p50.blockProjectiles[p51] = nil
end

function self.popBlock(p52, p53) -- line: 688
    local v92 = p52.blocks[p53]

    if v92 ~= nil then
        local v93 = #v92
        local v94 = v92[v93]

        v92[v93] = nil
        v92 = v94
    end

    return v92
end

function self.getKickBlockProjectileOriginPosition(_, p55, p56) -- line: 702
    return p55 + p56.Unit * 2
end

function self.blockHit(p57, p58, p59, p60, _) -- line: 707
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), ReplicatedStorage (copy), Workspace (copy), BedwarsKitSkinMeta (copy), EffectUtil (copy), t2 (copy)
    p57:destroyLocalBlockProjectile(p60)

    local Character = p58.Character
    local v95

    if Character then
        local terra = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(Character)].terra

        if terra ~= nil then
            terra = terra.customBlockImpactEffect:Clone()
        end

        v95 = terra or nil
    end

    local v97 = v95 or ReplicatedStorage.Assets.Effects.BlockKickImpactExplosion:Clone()

    v97.Parent = Workspace
    EffectUtil:playEffects({
        v97
    }, nil, {
        sizeMultiplier = 1,
        destroyAfterSec = 1
    })
    v97.CFrame = CFrame.new(p59)
    AudioManager:playAudio(t2[math.random(0, #t2 - 1) + 1], {
        position = p59,
        category = AudioCategory.EFFECTS
    })
end

function self.calculateNormalId(_, p63, p64) -- line: 740
    -- upvalues: BlockEngine (copy)
    local Unit = (p63 - BlockEngine:getWorldPosition(p64)).Unit
    local v98 = 1.1
    local v99 = 1.1
    local v100 = Enum.NormalId.Right

    for _, v101 in Enum.NormalId:GetEnumItems() do
        if v101 ~= Enum.NormalId.Top and v101 ~= Enum.NormalId.Bottom then
            local v102 = Vector3.FromNormalId(v101) - Unit

            if math.abs(v102.X) < v98 and math.abs(v102.Z) < v99 then
                v100 = v101
                v98 = math.abs(v102.X)
                v99 = math.abs(v102.Z)
            end
        end
    end

    return v100
end

function self.removeBlockFromDamageMitigation(p65, p66) -- line: 761
    -- upvalues: AudioCategory (copy), AudioManager (copy), t4 (copy)
    local v103 = p65.blocks[p66]

    if not v103 then
        return nil
    end

    local v104 = #v103
    local v105 = v103[v104]

    v103[v104] = nil

    if v105 then
        p65:createBlockDebris(v105)
    end

    local Character = p66.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.Position
        end
    end

    if Character then
        AudioManager:playAudio(t4[math.random(0, #t4 - 1) + 1], {
            position = Character,
            category = AudioCategory.EFFECTS
        })
    end

    task.delay(0.25, function() -- line: 793
        -- upvalues: v105 (copy)
        if v105 ~= nil then
            v105:Destroy()
        end
    end)
end

function self.createBlockDebris(_, p68) -- line: 800
    -- upvalues: BlockEngine (copy), KnitClient (copy)
    local v108 = p68:WaitForChild("PartForce", 1)

    if v108 ~= nil then
        v108:Destroy()
    end

    local v109 = BlockEngine:getBlockPosition(p68.Position)

    KnitClient.Controllers.BlockDebrisController:convertBlockToDebris(p68, p68.Name, v109, (Vector3.new(0, 10, 0)))
end

function self.playKickAnimation(_, p70, p71, p72, p73) -- line: 808
    -- upvalues: AudioCategory (copy), GameQueryUtil (copy), AudioManager (copy), KnitClient (copy), KnitClient2 (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), GameAnimationUtil (copy), BedwarsKitSkinMeta (copy), EffectUtil (copy), t1 (copy), t2 (copy), t3 (copy)
    local Character = p70.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.CFrame
        end
    end

    local Character2, _CFrame, PrimaryPart

    if Character then
        Character2 = p70.Character

        if Character2 ~= nil then
            _CFrame = CFrame
            PrimaryPart = p70.Character.PrimaryPart

            if PrimaryPart ~= nil then
                PrimaryPart = PrimaryPart.Position
            end

            local PrimaryPart2 = p70.Character.PrimaryPart

            if PrimaryPart2 ~= nil then
                PrimaryPart2 = PrimaryPart2.Position + p73
            end

            Character2:PivotTo(_CFrame.lookAt(PrimaryPart, PrimaryPart2))
        end
    end

    local v110 = GameAnimationUtil:playAnimation(p70, t1[p71 + 1])

    if v110 ~= nil then
        v110:AdjustSpeed(v110.Length * 3)
    end

    local Character3 = p70.Character

    if Character3 ~= nil then
        Character3 = Character3.PrimaryPart

        if Character3 ~= nil then
            Character3 = Character3.Position
        end
    end

    local v111 = t3[p71 + 1]
    local Character4 = p70.Character
    local v112 = v111

    if Character4 then
        local terra = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(Character4)].terra

        if terra ~= nil then
            terra = terra.blockKickSounds
        end

        if terra then
            v112 = terra[p71 % #terra + 1]
        end
    end

    AudioManager:playAudio(v112, {
        position = Character3,
        category = AudioCategory.EFFECTS
    })

    if v110 ~= nil then
        v110:GetMarkerReachedSignal("hit"):Connect(function() -- line: 870
            -- upvalues: p70 (copy), p71 (copy), p72 (copy), AudioCategory (copy), GameQueryUtil (copy), AudioManager (copy), KnitClient2 (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), EffectUtil (copy), t2 (copy)
            local Character = p70.Character

            if Character ~= nil then
                Character = Character.PrimaryPart

                if Character ~= nil then
                    Character = Character.CFrame
                end
            end

            if not Character then
                return nil
            end

            local clone = ReplicatedStorage.Assets.Effects.HitEffect:Clone()

            clone.Anchored = true
            clone.Parent = Workspace
            GameQueryUtil:setQueryIgnored(clone, true)
            clone:PivotTo(CFrame.new(p72))
            EffectUtil:playEffects({
                clone
            }, nil, {
                destroyAfterSec = 0.5
            })
            AudioManager:playAudio(t2[p71 % #t2 + 1], {
                position = p72,
                category = AudioCategory.EFFECTS
            })

            local v114 = p70 == Players.LocalPlayer

            if v114 then
                local Character = Players.LocalPlayer.Character

                if Character ~= nil then
                    Character = Character:GetPivot()

                    if Character ~= nil then
                        Character = Character.Position
                    end
                end

                v114 = Character
            end

            if v114 then
                KnitClient2.Controllers.ScreenShakeController:shake(Players.LocalPlayer.Character:GetPivot().Position, Vector3.new(0, -1, 0), {
                    magnitude = 0.25,
                    cycles = 3,
                    duration = 0.3,
                    zMagnitude = 0.1
                })
            end
        end)
    end
end

KnitClient.CreateController(self.new())

return nil
