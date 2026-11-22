-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local BlockSelectorMode = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out", "client", "select", "block-selector").BlockSelectorMode
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, DeviceUtil, RandomUtil, AudioManager = out.AudioCategory, out.DeviceUtil, out.RandomUtil, out.AudioManager
local TimedProgressBar, WatchCharacter = out.TimedProgressBar, out.WatchCharacter
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, UserInputService = services.CollectionService, services.Players, services.ReplicatedStorage, services.UserInputService
local Workspace = services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local v1 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "global", "interaction", "interaction-registry-controller")
local InteractionCategory, InteractionPriority = v1.InteractionCategory, v1.InteractionPriority
local ClientBlockEngine = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "block-engine", "client-block-engine").ClientBlockEngine
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AbilityMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-meta").AbilityMeta
local MimicBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "mimic-balance-file").MimicBalance
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-util").StatusEffectUtil
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local MimicBlockFace = RuntimeLib.import(script, script.Parent, "ui", "mimic-block-face").MimicBlockFace
local t1 = {
    GameSound.MIMIC_PICKPOCKET_1,
    GameSound.MIMIC_PICKPOCKET_2,
    GameSound.MIMIC_PICKPOCKET_3
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 50
        return "MimicController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 56
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 60
    -- upvalues: BedwarsKit (copy), BedwarsImageId (copy), GameSound (copy), BaseKitController (copy), t1 (copy)
    local MIMIC = BedwarsKit.MIMIC
    local t5 = {}
    local t6 = {
        GameSound.GENERIC_BLOCK_PLACE,
        GameSound.MIMIC_HIDE,
        GameSound.MIMIC_REVEAL
    }
    local v4 = #t6

    table.move(t1, 1, #t1, v4 + 1, t6)
    t5.sounds = t6
    t5.imageIds = { BedwarsImageId.MIMIC_BLOCK }
    BaseKitController.constructor(p1, MIMIC, t5)
    p1.Name = "MimicController"
    p1.playerMimicMap = {}
end

function self.onKitLocalActivated(p2, p3) -- line: 73
    -- upvalues: AudioCategory (copy), DeviceUtil (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), Players (copy), InteractionCategory (copy), InteractionPriority (copy), AbilityId (copy), AbilityMeta (copy), MimicBalance (copy), EntityUtil (copy), BedwarsKitSkinMeta (copy), default2 (copy), StatusEffectUtil (copy), t1 (copy)
    p3:GiveTask(KnitClient.Controllers.InteractionRegistryController:RegisterInteraction({
        interactionLabel = "Pickpocket!",
        interactionObjectText = "Pickpocket",
        interactionTag = "MimicBLockPickPocketPlayer",
        instantActivation = true,
        removePromptOnInteract = true,
        maxActivationDistance = MimicBalance.MIMIC_PICKPOCKET_RADIUS,
        clickablePrompt = DeviceUtil.isMobileControls(),
        priority = InteractionPriority.ABILITY,
        category = InteractionCategory.ABILITY,
        onInteracted = function(p4, p5, _) -- onInteracted | line: 84
            -- upvalues: p2 (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), Players (copy), AbilityId (copy), AbilityMeta (copy), EntityUtil (copy), BedwarsKitSkinMeta (copy), default2 (copy), StatusEffectUtil (copy), t1 (copy)
            if not p5:IsA("Model") or not Players:GetPlayerFromCharacter(p5) then
                return nil
            end

            local v5 = EntityUtil:getEntity(p4)

            if v5 ~= nil then
                v5 = v5:getInstance()
            end

            if not v5 then
                return nil
            end

            for _, v6 in AbilityMeta[AbilityId.MIMIC_BLOCK_PICKPOCKET].blockingStatusEffects or {} do
                if StatusEffectUtil:isActive(v5, v6) then
                    return nil
                end
            end

            local PlayerFromCharacter = Players:GetPlayerFromCharacter(p5)

            if not PlayerFromCharacter then
                return nil
            end

            if not default2.Client:Get("MimicBlockPickPocketPlayer"):CallServer(PlayerFromCharacter) then
                return
            end

            p2:hidePromptsFromPlayer(p4)

            local Character = p4.Character

            if Character ~= nil then
                Character = Character.PrimaryPart

                if Character ~= nil then
                    Character = Character.Position
                end
            end

            if not Character then
                return
            end

            local milo = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(p4)].milo

            if milo ~= nil then
                milo = milo.pickpocketSounds
            end

            if milo == nil then
                milo = t1
            end

            AudioManager:playAudio(RandomUtil.fromList(unpack(milo)), {
                playbackSpeedMultiplier = 1.27,
                position = Character,
                category = AudioCategory.EFFECTS
            })
        end
    }))
end

function self.onKitLocalDeactivated(_) -- line: 141
end

function self.onKitReplicationActivated(p8, p9) -- line: 143
    -- upvalues: Flamework (copy), AudioManager (copy), TimedProgressBar (copy), WatchCharacter (copy), KnitClient (copy), Maid (copy), src2 (copy), default (copy), Players (copy), Workspace (copy), ClientSyncEvents (copy), AbilityId (copy), MimicBalance (copy), EntityUtil (copy), BedwarsKit (copy), default2 (copy), GameSound (copy)
    p9:GiveTask(task.spawn(function() -- line: 144
        -- upvalues: p8 (copy), KnitClient (copy), Players (copy), Workspace (copy), default2 (copy)
        while true do
            local v9 = task.wait(0.25)

            if v9 ~= 0 and v9 == v9 and v9 then
                for v10, v11 in p8.playerMimicMap do
                    local Character = v10.Character

                    if Character ~= nil then
                        Character = Character:FindFirstChildWhichIsA("Humanoid")
                    end

                    if Character then
                        if not (Workspace:GetServerTimeNow() - v11.lastMoveTime >= 1) or Character.MoveDirection.Magnitude ~= 0 or Character:GetState() == Enum.HumanoidStateType.Freefall or Character:GetState() == Enum.HumanoidStateType.Jumping then
                            if not v11.inMovement then
                                v11.inMovement = true
                                KnitClient.Controllers.BlockDisguiseController:disguisePlayerAsBlock(v10, v11.selectedBlock, v11.appearance)
                            end
                        elseif v11.inMovement then
                            v11.inMovement = false

                            if Players.LocalPlayer == v10 then
                                if p8.lastSnapRequestThread then
                                    task.cancel(p8.lastSnapRequestThread)
                                    p8.lastSnapRequestThread = nil
                                end

                                p8.lastSnapRequestThread = task.spawn(function() -- line: 172
                                    -- upvalues: default2 (copy)
                                    default2.Client:Get("MimicBlockSnapToGrid"):SendToServer()
                                end)
                            end
                        end
                    end
                end

                continue
            end

            break
        end
    end))
    p9:GiveTask(WatchCharacter(function(p10, p11) -- line: 185
        -- upvalues: p8 (copy), KnitClient (copy), default (copy), Workspace (copy), BedwarsKit (copy)
        if not KnitClient.Controllers.KitController:isUsingKit(p10, BedwarsKit.MIMIC) then
            return nil
        end

        local v12 = p11:WaitForChild("Humanoid", 5)

        if v12 then
            v12:GetPropertyChangedSignal("MoveDirection"):Connect(function() -- line: 197
                -- upvalues: p10 (copy), p8 (copy), Workspace (copy)
                local v13 = p8.playerMimicMap[p10]

                if v13 then
                    v13.lastMoveTime = Workspace:GetServerTimeNow()
                end
            end)

            return
        end

        if p10.Character == p11 and p11:IsDescendantOf(Workspace) then
            default.Warn("Timed out waiting for " .. p11:GetFullName() .. ".Humanoid")
        end

        return nil
    end))
    default2.Client:OnEvent("ValidatedMimicBlock", function(p12) -- line: 206
        -- upvalues: p8 (copy), Flamework (copy), TimedProgressBar (copy), KnitClient (copy), src2 (copy), Players (copy), Workspace (copy), MimicBalance (copy)
        local player = p12.player
        local v14 = p12.blockType ~= nil

        if v14 then
            KnitClient.Controllers.BlockDisguiseController:hidePlayer(player)
            KnitClient.Controllers.BlockDisguiseController:disguisePlayerAsBlock(player, p12.blockType, p12.appearance)
            p8.playerMimicMap[player] = {
                inMovement = false,
                selectedBlock = p12.blockType,
                appearance = p12.appearance,
                lastMoveTime = Workspace:GetServerTimeNow()
            }

            if player == Players.LocalPlayer then
                local ServerTimeNow = Workspace:GetServerTimeNow()
                local Attribute = player:GetAttribute(MimicBalance.MIMIC_BUFFS_READY_AT_ATTRIBUTE)

                if type(Attribute) ~= "number" or not (ServerTimeNow < Attribute) or not (Attribute < 1e999) then
                    Attribute = ServerTimeNow
                end

                local cooldownBar = p8.cooldownBar

                if cooldownBar ~= nil then
                    cooldownBar:Destroy()
                end

                p8.cooldownBar = Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src2.createElement(TimedProgressBar, {
                    Size = UDim2.fromScale(1, 0.05),
                    EndTime = math.max(ServerTimeNow + MimicBalance.MIMIC_BUFFS_APPLY_DELAY, Attribute),
                    ProgressBarConfig = {
                        GradientRotation = 0,
                        Title = {
                            text = "Shield & Speed buff on reveal"
                        },
                        BarGradient = ColorSequence.new(Color3.fromRGB(43, 255, 28), Color3.fromRGB(112, 255, 143))
                    }
                }))
            end
        else
            p8.playerMimicMap[player] = nil
            KnitClient.Controllers.BlockDisguiseController:undisguisePlayer(player)

            if player == Players.LocalPlayer then
                p8:hidePromptsFromPlayer(player)

                local cooldownBar = p8.cooldownBar

                if cooldownBar ~= nil then
                    cooldownBar:Destroy()
                end
            end
        end

        p8:playEffect(player, v14)
    end):andThen(function(p13) -- line: 253
        -- upvalues: p9 (copy)
        p9:GiveTask(p13)
    end)
    p9:GiveTask(default2.Client:Get("ValidatedMimicBlockSnapToGrid"):Connect(function(p14) -- line: 257
        -- upvalues: p8 (copy), AudioManager (copy), KnitClient (copy), Players (copy), GameSound (copy)
        local v17 = p8.playerMimicMap[p14.player]

        if v17 ~= nil then
            v17 = v17.inMovement
        end

        if v17 or not KnitClient.Controllers.BlockDisguiseController:anchorBlockModel(p14.player) then
            return nil
        end

        if Players.LocalPlayer ~= p14.player then
            return
        end

        local Character = p14.player.Character

        if Character ~= nil then
            Character = Character.PrimaryPart

            if Character ~= nil then
                Character = Character.Position
            end
        end

        if Character then
            AudioManager:playAudio(GameSound.GENERIC_BLOCK_PLACE, {
                playbackSpeedMultiplier = 1.27,
                position = Character
            })
        end
    end))
    p9:GiveTask(default2.Client:Get("MimicBlockPickPocketReady"):Connect(function(p15) -- line: 288
        -- upvalues: p8 (copy), Players (copy)
        if p15.player ~= Players.LocalPlayer then
            return nil
        end

        if p15.ready then
            p8:showPromptsForPlayer(p15.player)
        else
            p8:hidePromptsFromPlayer(p15.player)
        end
    end))
    p9:GiveTask(default2.Client:Get("MimicBlockRevealed"):Connect(function() -- line: 298
        -- upvalues: p8 (copy), KnitClient (copy), Maid (copy), MimicBalance (copy)
        local v18 = KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
            moveSpeedMultiplier = MimicBalance.MIMIC_BUFFS_SPEED_MULTIPLIER
        })
        local speedMaid = p8.speedMaid

        if speedMaid ~= nil then
            speedMaid:Destroy()
        end

        if p8.speedThread then
            task.cancel(p8.speedThread)
            p8.speedThread = nil
        end

        p8.speedMaid = Maid.new()
        p8.speedMaid:GiveTask(v18)
        p8.speedThread = task.delay(MimicBalance.MIMIC_BUFFS_DURATION, function() -- line: 312
            -- upvalues: p8 (copy)
            local speedMaid = p8.speedMaid

            if speedMaid ~= nil then
                speedMaid:Destroy()
            end
        end)
    end))
    p9:GiveTask(ClientSyncEvents.CanUseLocalAbility:connect(function(p16) -- line: 319
        -- upvalues: AbilityId (copy), EntityUtil (copy)
        if p16.ability ~= AbilityId.MIMIC_BLOCK then
            return nil
        end

        local v19 = EntityUtil:getEntity(p16.userCharacter)

        if v19 ~= nil then
            v19 = v19:isAlive()
        end

        if not v19 then
            p16:setCancelled(true)
        end
    end))
end

function self.onKitReplicationDeactivated(_) -- line: 333
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 335
end

function self.onAbilityUsed(p21, _, p23) -- line: 337
    -- upvalues: Players (copy), AbilityId (copy), default2 (copy)
    if p23:isCancelled() or p23.ability ~= AbilityId.MIMIC_BLOCK then
        return nil
    end

    local PlayerFromCharacter = Players:GetPlayerFromCharacter(p23.userCharacter)

    if not PlayerFromCharacter or PlayerFromCharacter ~= Players.LocalPlayer then
        return nil
    end

    local v20 = p21:getSelectedBlockFromPlayer(PlayerFromCharacter)

    task.spawn(function() -- line: 352
        -- upvalues: v20 (copy), default2 (copy)
        local MimicBlock = default2.Client:Get("MimicBlock")
        local t9 = {}
        local v21 = v20

        if v20 ~= nil then
            v21 = v20.blockType
        end

        local t10 = {
            blockType = v21
        }

        t10.blockPosition = if v20 ~= nil then v20.blockPosition else v20
        t9.data = t10
        MimicBlock:SendToServer(t9)
    end)
end

function self.playEffect(_, p25, p26) -- line: 373
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), src2 (copy), ReplicatedStorage (copy), Workspace (copy), EntityUtil (copy), BedwarsKitSkinMeta (copy), GameSound (copy), EffectUtil (copy), MimicBlockFace (copy)
    local Character = p25.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.Position
        end
    end

    if not Character then
        return nil
    end

    local v23 = EntityUtil:getEntity(p25)
    local v24 = if p26 then GameSound.MIMIC_HIDE else GameSound.MIMIC_REVEAL
    local v25 = v24

    if v23 then
        local v27 = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(v23:getInstance())]
        local clone = ReplicatedStorage.Assets.Effects.MimicBlockEffect:Clone()
        local milo = v27.milo

        if milo ~= nil then
            milo = milo.blockEffect
        end

        if milo then
            clone = v27.milo.blockEffect:Clone()
        end

        clone.Parent = Workspace
        clone.Position = Character
        EffectUtil:playEffects({
            clone
        }, nil, {
            destroyAfterSec = 1
        })

        if v27.milo then
            v25 = if p26 then v27.milo.disguiseSound else v27.milo.revealSound
        end
    end

    if p26 then
        local v28 = KnitClient.Controllers.BlockDisguiseController:getPlayerBlockModel(p25)

        if v28 then
            local t11 = {}

            for _, v29 in Enum.NormalId:GetEnumItems() do
                table.insert(t11, (src2.mount(src2.createElement(MimicBlockFace, {
                    face = v29
                }), v28:FindFirstChild("Handle"))))
            end

            task.delay(2, function() -- line: 424
                -- upvalues: t11 (copy), src2 (copy)
                local function v31(p27) -- line: 425
                    -- upvalues: src2 (copy)
                    return src2.unmount(p27)
                end

                for v32, v33 in t11 do
                    local _ = v32 - 1

                    src2.unmount(v33)
                end
            end)
        end
    end

    AudioManager:playAudio(v25, {
        volumeMultiplier = 0.25,
        position = Character,
        category = AudioCategory.EFFECTS
    })
end

function self.showPromptsForPlayer(_, p29) -- line: 440
    -- upvalues: KnitClient (copy), CollectionService (copy), Players (copy)
    local Players2 = Players:GetPlayers()

    local function v34(p30) -- line: 442
        -- upvalues: p29 (copy), KnitClient (copy), CollectionService (copy)
        if p30 == p29 or KnitClient.Controllers.TeamController:getPlayerTeam(p30) == KnitClient.Controllers.TeamController:getPlayerTeam(p29) or not p30.Character or p30:HasTag("PlayerHidden") then
            return nil
        end

        CollectionService:AddTag(p30.Character, "MimicBLockPickPocketPlayer")
    end

    for v35, player in Players2 do
        v34(player, v35 - 1, Players2)
    end
end

function self.hidePromptsFromPlayer(_, p32) -- line: 461
    -- upvalues: KnitClient2 (copy), CollectionService (copy), Players (copy)
    for v36, player in (Players:GetPlayers()) do
        local _ = v36 - 1

        if player ~= p32 and player.Character and CollectionService:HasTag(player.Character, "MimicBLockPickPocketPlayer") then
            KnitClient2.Controllers.InteractionRegistryController:removePrompt(player.Character, "MimicBLockPickPocketPlayer")
        end
    end
end

function self.getSelectedBlockFromPlayer(_, p34) -- line: 479
    -- upvalues: BlockEngine (copy), BlockSelectorMode (copy), DeviceUtil (copy), UserInputService (copy), ClientBlockEngine (copy), BLOCK_SIZE (copy), ItemType (copy)
    local Character = p34.Character

    if not Character then
        return nil
    end

    local Humanoid = Character:FindFirstChildWhichIsA("Humanoid")

    if not Humanoid then
        return nil
    end

    local PrimaryPart = Character.PrimaryPart

    if not PrimaryPart then
        return nil
    end

    local v37 = PrimaryPart.Size.Y / 2 + Humanoid.HipHeight + 0.25 * BLOCK_SIZE
    local v38 = PrimaryPart.Position - Vector3.new(0, v37, 0)
    local v39 = BlockEngine:getStore():getBlockAt(BlockEngine:getBlockPosition(v38))
    local Name, v40

    if v39 and ItemType[v39.Name] ~= nil then
        Name = v39.Name
        v40 = BlockEngine:getBlockPosition(v38)
    end

    local v41
    local Name2 = Name
    local v42 = v40

    if DeviceUtil.isMobileControls() or DeviceUtil.isGamepadControls() then
    elseif #UserInputService:GetConnectedGamepads() == 0 then
        v41 = ClientBlockEngine:getBlockSelector():getMouseInfo(BlockSelectorMode.SELECT)

        if v41 ~= nil then
            v41 = v41.target
        end

        if v41 then
            Name2 = v41.blockInstance.Name
            v42 = v41.blockRef.blockPosition
        end
    end

    return {
        blockType = Name2,
        blockPosition = v42
    }
end

KnitClient.CreateController(self.new())

return nil
