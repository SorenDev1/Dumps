-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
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
local BlockKickerKitBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "block-kicker", "block-kicker-kit-balance").BlockKickerKitBalance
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
    __tostring = function() -- __tostring | line: 48
        return "BlockKickerKitController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 54
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 58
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

function self.KnitStart(p2) -- line: 95
    -- upvalues: BaseKitController (copy)
    BaseKitController.KnitStart(p2)
end

function self.onKitLocalActivated(_, _) -- line: 98
end

function self.onKitLocalDeactivated(p5) -- line: 100
    -- upvalues: Players (copy)
    p5:removeAllBlocksFromPlayer(Players.LocalPlayer)
end

function self.onKitReplicationActivated(p6, p7) -- line: 103
    -- upvalues: WatchCollectionTag (copy), KnitClient (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), ClientSyncEvents (copy), AbilityId (copy), EntityUtil (copy), BlockKickerKitAttributes (copy), default2 (copy), GetAttribute (copy)
    p7:GiveTask(ClientSyncEvents.CanUseLocalAbility:connect(function(p8) -- line: 105
        -- upvalues: p6 (copy), Players (copy), AbilityId (copy), EntityUtil (copy), BlockKickerKitAttributes (copy), GetAttribute (copy)
        if p8.userCharacter ~= Players.LocalPlayer.Character then
            return nil
        end

        local v12 = EntityUtil:getEntity(Players.LocalPlayer)

        if not v12 then
            return nil
        end

        if p8.ability == AbilityId.BLOCK_KICK then
            if not (if v12 == nil then v12 else v12:isAlive()) then
                p8:setCancelled(true)

                return nil
            end

            local v13 = GetAttribute(v12:getInstance(), BlockKickerKitAttributes.BlockKickerKit_BlockCount)

            if v13 == nil then
                v13 = 0
            end

            if v13 <= 0 or p6.blocks[Players.LocalPlayer] == nil or #p6.blocks[Players.LocalPlayer] <= 0 then
                p8:setCancelled(true)

                return nil
            end

            local Character = Players.LocalPlayer.Character

            if Character ~= nil then
                Character = Character:FindFirstChildWhichIsA("Humanoid")
            end

            if not Character then
                p8:setCancelled(true)

                return nil
            end

            local State = Character:GetState()

            if State ~= Enum.HumanoidStateType.Landed then
                if State == Enum.HumanoidStateType.Running then
                    return
                end

                p8:setCancelled(true)

                return nil
            end
        elseif p8.ability == AbilityId.BLOCK_STOMP then
            if not (if v12 == nil then v12 else v12:isAlive()) then
                p8:setCancelled(true)

                return nil
            end

            local Character = Players.LocalPlayer.Character

            if Character ~= nil then
                Character = Character:FindFirstChildWhichIsA("Humanoid")
            end

            if not Character then
                p8:setCancelled(true)

                return nil
            end

            local State = Character:GetState()

            if State ~= Enum.HumanoidStateType.Landed then
                if State == Enum.HumanoidStateType.Running then
                    return
                end

                p8:setCancelled(true)

                return nil
            end
        end
    end))
    p7:GiveTask(default2.Client:Get("BlockStomp"):Connect(function(p9) -- line: 185
        -- upvalues: p6 (copy), Players (copy)
        if Players.LocalPlayer ~= p9.player then
            p6:playStompEffect(p9.player)
        end

        p6:createBlocksForPlayer(p9.player, p9.blocks)
    end))
    p7:GiveTask(KnitClient.Controllers.CombatController:onEntityDeath(function(p10) -- line: 195
        -- upvalues: p6 (copy), Players (copy)
        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p10.entityInstance)

        if PlayerFromCharacter and p6.blocks[PlayerFromCharacter] ~= nil then
            p6:removeAllBlocksFromPlayer(PlayerFromCharacter)
        end
    end))
    p7:GiveTask(default2.Client:Get("BlockKick"):Connect(function(p11) -- line: 204
        -- upvalues: p6 (copy), Players (copy)
        if p11.player ~= Players.LocalPlayer then
            p6:playKickAnimation(p11.player, p11.kickCombo, p11.originPosition, p11.direction)
            p6:launchLocalBlockProjectile(p11.player, p11.originPosition, p11.direction, p11.projectileRefId)
        end
    end))
    p7:GiveTask(default2.Client:Get("BlockKickHit"):Connect(function(p12) -- line: 216
        -- upvalues: p6 (copy)
        p6:blockHit(p12.user, p12.hitPosition, p12.projectileRefId, p12.directHit)
    end))
    p7:GiveTask(default2.Client:Get("ConsumeBlock"):Connect(function(p13) -- line: 220
        -- upvalues: p6 (copy)
        p6:removeBlockFromDamageMitigation(p13.player)
    end))
    p7:GiveTask(WatchCollectionTag("VoidTerraBlock", function(p14) -- line: 223
        -- upvalues: p6 (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy)
        if p6.projectileModelSet[p14] ~= nil then
            return nil
        end

        p6.projectileModelSet[p14] = true

        local clone = ReplicatedStorage.Assets.Effects.Terra.VoidBlock:Clone()

        clone.Parent = p14

        local connection

        connection = RunService.Heartbeat:Connect(function(_) -- line: 235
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

function self.onKitReplicationDeactivated(_) -- line: 247
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 249
end

function self.onAbilityUsed(p20, p21, p22) -- line: 251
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
        local v14 = KnitClient2.Controllers.SprintController:getMovementStatusModifier():addModifier({
            moveSpeedMultiplier = 0,
            blockSprint = true
        })

        task.delay(0.7, function() -- line: 279
            -- upvalues: v14 (copy)
            v14.Destroy()
        end)
        p20:playStompEffect(PlayerFromCharacter)
    elseif p22.ability == AbilityId.BLOCK_KICK then
        local LookVector = Workspace.CurrentCamera.CFrame.LookVector

        if KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective() == 1 then
            LookVector = Vector3.new(LookVector.X, LookVector.Y + 0.35, LookVector.Z)
        end

        local v16 = p20:getKickBlockProjectileOriginPosition(Players.LocalPlayer.Character.PrimaryPart.Position, LookVector)
        local v17 = GetAttribute(PlayerFromCharacter, BlockKickerKitAttributes.BlockKickerKit_CurrentKickCombo)

        if v17 == nil then
            v17 = 0
        end

        p20:playKickAnimation(PlayerFromCharacter, v17, v16, LookVector)

        local v18 = KnitClient2.Controllers.SprintController:getMovementStatusModifier():addModifier({
            moveSpeedMultiplier = 0.5,
            blockSprint = true
        })

        task.delay(0.25, function() -- line: 306
            -- upvalues: v18 (copy)
            v18.Destroy()
        end)

        local v19 = ProjectileUtil.generateRefId()
        local v20 = p20:launchLocalBlockProjectile(PlayerFromCharacter, v16, LookVector, v19)

        default2.Client:Get("TryBlockKick"):SendToServer({
            originPosition = v16,
            direction = LookVector,
            projectileRefId = v19,
            blockType = v20
        })
    end
end

function self.playStompEffect(_, p24) -- line: 322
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
    local v21 = BLOCK_KICKER_KIT_STOMP

    if Character2 then
        local terra = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(Character2)].terra
        local v23 = if terra == nil then terra else terra.stompSound

        if v23 == "" then
        elseif v23 then
            v21 = terra.stompSound
        end
    end

    AudioManager:playAudio(v21, {
        volumeMultiplier = 1,
        position = Character.Position,
        category = AudioCategory.EFFECTS
    })
    task.delay(0.2, function() -- line: 367
        -- upvalues: clone (copy), EffectUtil (copy)
        EffectUtil:disableEffects({
            clone
        })
    end)
    task.delay(1, function() -- line: 370
        -- upvalues: clone (copy)
        clone:Destroy()
    end)

    local v24 = p24 == Players.LocalPlayer

    if v24 then
        local Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character = Character:GetPivot()

            if Character ~= nil then
                Character = Character.Position
            end
        end

        v24 = Character
    end

    if v24 then
        KnitClient2.Controllers.ScreenShakeController:shake(Players.LocalPlayer.Character:GetPivot().Position, Vector3.new(0, -1, 0), {
            magnitude = 0.4,
            cycles = 5,
            duration = 0.5
        })
    end
end

function self.createBlocksForPlayer(p25, p26, p27) -- line: 393
    p25:removeAllBlocksFromPlayer(p26)

    local t11 = {}
    local n1 = 0

    for _, v25 in p27 do
        local v26 = p25:createBlock(p26, n1, #p27, v25.blockType, v25.blockPosition)

        if v26 then
            table.insert(t11, v26)
            n1 += 1
        end
    end

    p25.blocks[p26] = t11
end

function self.removeAllBlocksFromPlayer(p28, p29) -- line: 411
    local v27 = p28.blocks[p29]

    if not v27 then
        return nil
    end

    local function v28(p30) -- line: 418
        p30:Destroy()
    end

    for v29, v30 in v27 do
        local _ = v29 - 1

        v30:Destroy()
    end

    p28.blocks[p29] = nil
end

function self.createBlock(p31, p32, p33, p34, p35, p36) -- line: 428
    -- upvalues: BlockEngine (copy), KnitClient (copy), make (copy), default (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), TweenService (copy), Workspace (copy), EntityUtil (copy), BedwarsKitSkin (copy), BedwarsKitSkinMeta (copy), StatusEffectType (copy), StatusEffectUtil (copy)
    local Character = p32.Character

    if Character ~= nil then
        Character = Character:GetPivot()
    end

    local v31 = if Character == nil then Character else Character.Position

    if not Character then
        return nil
    end

    local v32 = false
    local v33
    local Character2 = p32.Character
    local v34 = BedwarsKitSkin.DEFAULT
    local v35

    if Character2 then
        local v36 = KnitClient.Controllers.KitSkinController:getKitSkin(Character2)

        v34 = v36

        local v37 = BedwarsKitSkinMeta[v36]

        if v37.terra then
            v35 = v37.terra.customBlock:Clone()
            v33 = v35
        end
    end

    if not v35 then
        local v38 = ReplicatedStorage:WaitForChild("Items", 10)

        if not v38 then
            default.Warn("Timed out waiting for " .. ReplicatedStorage:GetFullName() .. ".Items")

            return nil
        end

        local v39 = v38:WaitForChild(p35, 10)

        if not v39 then
            default.Warn("Timed out waiting for " .. v38:GetFullName() .. "." .. p35)

            return nil
        end

        local v40 = v39:WaitForChild("Handle", 3)

        if not v40 then
            default.Warn("Timed out waiting for " .. v39:GetFullName() .. ".Handle")

            return nil
        end

        v35 = v40:Clone()
        v33 = v35
    end

    local v41 = if p36 then BlockEngine:getWorldPosition(p36) else p31:getPositionAroundPlayer(Character, p33)

    if v35 then
        v35.Position = v41
        v35.CanCollide = false
        v35.CanQuery = false
        v35.Size = Vector3.new(1.5, 1.5, 1.5)
        v35.Anchored = true

        local Descendants = v35:GetDescendants()

        local function v42(p37) -- line: 494
            if p37:IsA("BasePart") then
                p37.Anchored = true
            end
        end

        for v43, v44 in Descendants do
            local _ = v43 - 1

            if v44:IsA("BasePart") then
                v44.Anchored = true
            end
        end

        v35.Name = p35
        v35.Parent = p31.blockModelFolder
        v35:SetAttribute("BlockOwner", p32.UserId)

        local v45 = EntityUtil:getEntity(p32)

        if v45 ~= nil then
            v45 = v45:getInstance()
        end

        if v45 and StatusEffectUtil:isActive(v45, StatusEffectType.INVISIBILITY) then
            v35.Transparency = 1

            local Descendants = v35:GetDescendants()

            local function v46(p38) -- line: 514
                if p38:IsA("Texture") then
                    p38.Transparency = 1
                end
            end

            for v47, v48 in Descendants do
                local _ = v47 - 1

                if v48:IsA("Texture") then
                    v48.Transparency = 1
                end
            end
        end
    else
        v35 = make("Part", {
            Size = Vector3.new(1.5, 1.5, 1.5),
            CanCollide = false,
            CanQuery = false,
            CanTouch = false,
            Anchored = true,
            Name = p35,
            Position = v41,
            Parent = Workspace
        })
        v33 = v35
    end

    if not v31 or not v35 then
        return v35
    end

    local v49 = 360 / p34 * 0.017453292519943295 * p33
    local v52 = v31 + Vector3.new(math.sin(v49) * 5, 0, math.cos(v49) * 5)

    make("BodyForce", {
        Name = "PartForce",
        Force = Vector3.new(0, Workspace.Gravity * v35.Mass, 0),
        Parent = v35
    })

    local v55 = TweenService:Create(v35, TweenInfo.new(0.5), {
        Position = v52
    })

    v55:Play()

    local n2 = 0

    v55.Completed:Connect(function() -- line: 544
        -- upvalues: p31 (copy), p32 (copy), v32 (ref), v33 (ref), v34 (ref), v49 (copy), n2 (ref), KnitClient (copy), Players (copy), RunService (copy), BedwarsKitSkinMeta (copy)
        local connection

        connection = RunService.Heartbeat:Connect(function(p39) -- line: 546
            -- upvalues: connection (ref), p31 (copy), p32 (copy), v32 (ref), v33 (ref), v34 (ref), v49 (copy), n2 (ref), KnitClient (copy), Players (copy), BedwarsKitSkinMeta (copy)
            if not v33 or v33.Parent ~= p31.blockModelFolder then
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

            local v57 = math.sin(n2 * 2) * 1
            local v62 = Vector3.new(math.sin(n2 + v49) * 5, v57, math.cos(n2 + v49) * 5)
            local v68 = CFrame.Angles(math.sin(n2) * 3.141592653589793 / 24, math.cos(n2) * 3.141592653589793 / 24, math.sin(n2) * 3.141592653589793 / 24)
            local Character2 = p32.Character

            if Character2 then
                local v70 = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(Character2)]
                local terra = v70.terra

                if terra ~= nil then
                    terra = terra.blockRotation
                end

                if terra then
                    v68 = v70.terra

                    if v68 ~= nil then
                        v68 = v68.blockRotation(n2)
                    end
                end
            end

            v33:PivotTo(CFrame.new(Character + v62) * v68)

            for v72, descendant in (v33:GetDescendants()) do
                local _ = v72 - 1

                if descendant:IsA("BasePart") then
                    descendant:PivotTo(CFrame.new(Character + v62) * v68)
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

            if not (camera < 0.6) or v32 then
                if camera > 0.6 and v32 then
                    v32 = false
                    v33.Transparency = 0

                    local Children = v33:GetChildren()

                    local function v74(p40) -- line: 639
                        if p40:IsA("BasePart") or p40:IsA("Texture") then
                            p40.Transparency = 0
                        end
                    end

                    for v75, v76 in Children do
                        local _ = v75 - 1

                        if v76:IsA("BasePart") or v76:IsA("Texture") then
                            v76.Transparency = 0
                        end
                    end
                end
            else
                v32 = true

                local terra = BedwarsKitSkinMeta[v34].terra

                if terra ~= nil then
                    terra = terra.blockTransparency
                end

                if terra == nil then
                    terra = 0.75
                end

                v33.Transparency = terra

                for v77, child in (v33:GetChildren()) do
                    local _ = v77 - 1

                    if child:IsA("BasePart") or child:IsA("Texture") then
                        child.Transparency = terra
                    end
                end
            end
        end)
    end)

    return v33
end

function self.getPositionAroundPlayer(_, p42, p43) -- line: 655
    local v78 = select(2, p42:ToOrientation())
    local v79 = p43 % 6 / 6 * 6.283185307179586 - v78

    return (p42 + Vector3.new(math.cos(v79) * 3.5, 0, math.sin(v79) * 3.5)).Position
end

function self.launchLocalBlockProjectile(p44, p45, p46, p47, p48) -- line: 663
    -- upvalues: make (copy), Players (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), BlockKickerKitBalance (copy)
    if p45 == Players.LocalPlayer then
        local Character = p45.Character

        if Character ~= nil then
            Character = Character.PrimaryPart
        end

        if not Character then
            return nil
        end

        local v82 = p44:popBlock(p45)
        local v83

        if v82 then
            v83 = make("Model", {})
            v82.Parent = v83
            v83.PrimaryPart = v82
        else
            v83 = ReplicatedStorage.Assets.Misc.BlockKickerBlock:Clone()
        end

        if not v83 then
            return nil
        end

        v83.Parent = Workspace

        if v83.PrimaryPart then
            local Children = v83.PrimaryPart:GetChildren()

            local function v84(p49) -- line: 703
                if p49:IsA("Texture") then
                    p49.Transparency = 0
                end
            end

            for v85, v86 in Children do
                local _ = v85 - 1

                if v86:IsA("Texture") then
                    v86.Transparency = 0
                end
            end
        end

        p44.blockProjectiles[p48] = v83

        local v87 = p44:getKickBlockProjectileOriginPosition(p46, p47)
        local v88 = TweenInfo.new(0.1)

        TweenService:Create(v83.PrimaryPart, v88, {
            Position = v87
        }):Play()

        local _ = p47 * BlockKickerKitBalance.KICK_BLOCK_VELOCITY

        task.delay(0.11, function() -- line: 728
            -- upvalues: v82 (copy)
            local v89 = v82:WaitForChild("PartForce", 1)

            if v89 ~= nil then
                v89:Destroy()
            end

            v82.AssemblyLinearVelocity = Vector3.new(0, 0, 0)

            if v82 then
                v82:Destroy()
            end
        end)

        if v82 == nil then
            return v82
        end

        return v82.Name
    end

    local v90 = p44:popBlock(p45)

    if v90 then
        v90:Destroy()
    end

    return nil
end

function self.popBlock(p50, p51) -- line: 754
    local v91 = p50.blocks[p51]

    if not v91 then
        return nil
    end

    local v92 = #v91
    local v93 = v91[v92]

    v91[v92] = nil

    return v93
end

function self.getKickBlockProjectileOriginPosition(_, p53, p54) -- line: 768
    return p53 + p54.Unit * 2
end

function self.blockHit(p55, p56, p57, p58, _) -- line: 773
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), ReplicatedStorage (copy), Workspace (copy), BedwarsKitSkinMeta (copy), EffectUtil (copy), t2 (copy)
    local v94 = p55.blockProjectiles[p58]

    if v94 then
        v94:Destroy()
    end

    local Character = p56.Character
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
    v97.CFrame = CFrame.new(p57)
    AudioManager:playAudio(t2[math.random(0, #t2 - 1) + 1], {
        position = p57,
        category = AudioCategory.EFFECTS
    })
end

function self.calculateNormalId(_, p61, p62) -- line: 821
    -- upvalues: BlockEngine (copy)
    local Unit = (p61 - BlockEngine:getWorldPosition(p62)).Unit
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

function self.setAbilityState(_, p64, p65) -- line: 842
    -- upvalues: Flamework (copy)
    local v103 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbility(p64)

    if not v103 then
        return nil
    end

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(v103, p65)
end

function self.removeBlockFromDamageMitigation(p66, p67) -- line: 849
    -- upvalues: AudioCategory (copy), AudioManager (copy), t4 (copy)
    local v104 = p66.blocks[p67]

    if not v104 then
        return nil
    end

    local v105 = #v104
    local v106 = v104[v105]

    v104[v105] = nil

    if v106 then
        p66:createBlockDebris(v106)
    end

    local Character = p67.Character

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

    task.delay(0.25, function() -- line: 881
        -- upvalues: v106 (copy)
        if v106 ~= nil then
            v106:Destroy()
        end
    end)
end

function self.createBlockDebris(_, p69) -- line: 888
    -- upvalues: BlockEngine (copy), KnitClient (copy)
    local v109 = p69:WaitForChild("PartForce", 1)

    if v109 ~= nil then
        v109:Destroy()
    end

    local v110 = BlockEngine:getBlockPosition(p69.Position)

    KnitClient.Controllers.BlockDebrisController:convertBlockToDebris(p69, p69.Name, v110, (Vector3.new(0, 10, 0)))
end

function self.playKickAnimation(_, p71, p72, p73, p74) -- line: 896
    -- upvalues: AudioCategory (copy), GameQueryUtil (copy), AudioManager (copy), KnitClient (copy), KnitClient2 (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), GameAnimationUtil (copy), BedwarsKitSkinMeta (copy), EffectUtil (copy), t1 (copy), t2 (copy), t3 (copy)
    local Character = p71.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.CFrame
        end
    end

    local Character2, _CFrame, PrimaryPart

    if Character then
        Character2 = p71.Character

        if Character2 ~= nil then
            _CFrame = CFrame
            PrimaryPart = p71.Character.PrimaryPart

            if PrimaryPart ~= nil then
                PrimaryPart = PrimaryPart.Position
            end

            local PrimaryPart2 = p71.Character.PrimaryPart

            if PrimaryPart2 ~= nil then
                PrimaryPart2 = PrimaryPart2.Position + p74
            end

            Character2:PivotTo(_CFrame.lookAt(PrimaryPart, PrimaryPart2))
        end
    end

    local v111 = GameAnimationUtil:playAnimation(p71, t1[p72 + 1])

    if v111 ~= nil then
        v111:AdjustSpeed(v111.Length * 3)
    end

    local Character3 = p71.Character

    if Character3 ~= nil then
        Character3 = Character3.PrimaryPart

        if Character3 ~= nil then
            Character3 = Character3.Position
        end
    end

    local v112 = t3[p72 + 1]
    local Character4 = p71.Character
    local v113 = v112

    if Character4 then
        local terra = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(Character4)].terra

        if terra ~= nil then
            terra = terra.blockKickSounds
        end

        if terra then
            v113 = terra[p72 % #terra + 1]
        end
    end

    AudioManager:playAudio(v113, {
        position = Character3,
        category = AudioCategory.EFFECTS
    })

    if v111 ~= nil then
        v111:GetMarkerReachedSignal("hit"):Connect(function() -- line: 958
            -- upvalues: p71 (copy), p72 (copy), p73 (copy), AudioCategory (copy), GameQueryUtil (copy), AudioManager (copy), KnitClient2 (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), EffectUtil (copy), t2 (copy)
            local Character = p71.Character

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
            clone:PivotTo(CFrame.new(p73))
            EffectUtil:playEffects({
                clone
            }, nil, {
                destroyAfterSec = 0.5
            })
            AudioManager:playAudio(t2[p72 % #t2 + 1], {
                position = p73,
                category = AudioCategory.EFFECTS
            })

            local v115 = p71 == Players.LocalPlayer

            if v115 then
                local Character = Players.LocalPlayer.Character

                if Character ~= nil then
                    Character = Character:GetPivot()

                    if Character ~= nil then
                        Character = Character.Position
                    end
                end

                v115 = Character
            end

            if v115 then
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
