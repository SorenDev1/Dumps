-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AbilityState, DeviceUtil = out.AbilityState, out.DeviceUtil
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out", "shared", "util", "color-util").ColorUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2, Signal = src.KnitClient, src.KnitClient, src.Signal
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players = services.CollectionService, services.Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local v1 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "interaction", "interaction-registry-controller")
local InteractionCategory, InteractionPriority = v1.InteractionCategory, v1.InteractionPriority
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local CooldownId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cooldown", "cooldown-id").CooldownId
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local ItemUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-util").ItemUtil
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "game-knit-controller").GameKnitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 37
        return "MurdererDaggerController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 43
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 47
    -- upvalues: Maid (copy), GameType (copy), GameKnitController (copy)
    GameKnitController.constructor(p1, { GameType.MURDERER_GAME })
    p1.maid = Maid.new()
    p1.Name = "MurdererDaggerController"
    p1.registered = false
    p1.promptCount = 0
end

function self.KnitStart(p2) -- line: 54
    -- upvalues: GameKnitController (copy)
    GameKnitController.KnitStart(p2)
end

function self.onGameInit(p3) -- line: 57
    -- upvalues: Flamework (copy), default (copy), AbilityState (copy), ColorUtil (copy), KnitClient (copy), KnitClient2 (copy), Players (copy), ClientSyncEvents (copy), AbilityId (copy), AnimationType (copy), CooldownId (copy), EntityUtil (copy), GameType (copy), BedwarsImageId (copy), ItemType (copy), ItemUtil (copy), MatchState (copy), default2 (copy), WeldUtil (copy)
    KnitClient.Controllers.PreloadController:runPreload({
        animations = { AnimationType.TWIRLBLADE_ATTACK_1 },
        loadOnGameTypes = { GameType.MURDERER_GAME }
    })
    default2.Client:Get("MurdererKillsTarget"):Connect(function(p4) -- line: 62
        -- upvalues: p3 (copy), Flamework (copy), Players (copy), CooldownId (copy)
        if p4.killer == Players.LocalPlayer then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):setOnCooldown(CooldownId.MURDERER_KILL, p4.cooldown)
            p3:disableDaggerPrompt()
        end
    end)
    ClientSyncEvents.CooldownExpired:connect(function(p5) -- line: 68
        -- upvalues: p3 (copy), CooldownId (copy)
        if p5.cooldownId == CooldownId.MURDERER_KILL then
            p3:enableDaggerPrompt()
        end
    end)
    p3.maid:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):createCooldownBar(CooldownId.MURDERER_KILL, {
        title = {
            text = "KILL COOLDOWN",
            color = ColorUtil.WHITE
        }
    }))
    ClientSyncEvents.MatchStateChange:connect(function(p6) -- line: 79
        -- upvalues: p3 (copy), Flamework (copy), AbilityState (copy), Players (copy), AbilityId (copy), BedwarsImageId (copy), MatchState (copy)
        local IsMurderer = Players.LocalPlayer:GetAttribute("IsMurderer")

        if IsMurderer ~= 0 and IsMurderer == IsMurderer and IsMurderer ~= "" and IsMurderer then
            if p6.matchState == MatchState.RUNNING then
                task.wait(1)
                p3:initDaggerPrompt()
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.MURDERER_DAGGER_KILL, {
                    abilityType = "ItemPrimary",
                    abilityButton = {
                        icon = BedwarsImageId.KILL_ABILITY_ICON
                    }
                }):expect()
                p3.enabledAbility = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbility(AbilityId.MURDERER_DAGGER_KILL)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p3.enabledAbility, AbilityState.DISABLED)
            end

            return
        end

        return nil
    end)
    KnitClient.Controllers.CombatController:onEntityDeath(function(p7) -- line: 97
        -- upvalues: KnitClient2 (copy), Players (copy)
        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p7.entityInstance)

        if if PlayerFromCharacter == nil then PlayerFromCharacter else PlayerFromCharacter.Character then
            KnitClient2.Controllers.InteractionRegistryController:removePrompt(PlayerFromCharacter.Character, "Civilian")
        end
    end)
    default2.Client:Get("TweenTeleport"):Connect(function(p8) -- line: 107
        -- upvalues: default (copy), AnimationType (copy), EntityUtil (copy), ItemType (copy), ItemUtil (copy), WeldUtil (copy)
        if p8.animation ~= AnimationType.TWIRLBLADE_ATTACK_1 then
            return
        end

        local Character = p8.player.Character

        if not Character then
            return nil
        end

        local v4 = EntityUtil:getEntity(p8.player)
        local v5 = if v4 == nil then v4 else v4:getHandItemInstanceFromCharacter()
        local v6 = if v5 == nil then v5 else v5:WaitForChild("Handle", 3)

        if v5 and not v6 then
            default.Warn("MurdererDaggerController: \"Handle\" did not appear under " .. v5:GetFullName())
        end

        if v6 then
            v6.Transparency = 1
        end

        local v7 = ItemUtil.createItemInstance(ItemType.SPIRIT_DAGGER, 1)

        if v4 ~= nil then
            local v8 = v4:getHumanoid()

            if v8 ~= nil then
                v8:AddAccessory(v7)
            end
        end

        WeldUtil:weldCharacterAccessories(Character)
        task.wait(0.5)
        v7:Destroy()

        if v6 then
            v6.Transparency = 0
        end
    end)
    KnitClient.Controllers.InteractionRegistryController.onPromptCreated:Connect(function(p9, p10) -- line: 147
        -- upvalues: p3 (copy), Flamework (copy), AbilityState (copy), CooldownId (copy)
        if p10 ~= "Civilian" then
            return nil
        end

        local v9 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):getRemainingCooldown(CooldownId.MURDERER_KILL)

        p9.PromptShown:Connect(function() -- line: 152
            -- upvalues: v9 (copy), p3 (copy), Flamework (copy), AbilityState (copy)
            p3.promptCount += 1

            if p3.promptCount > 0 then
                if v9 > 0.1 then
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p3.enabledAbility, AbilityState.ON_COOLDOWN)
                else
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p3.enabledAbility, AbilityState.READY)
                end
            end
        end)
        p9.PromptHidden:Connect(function() -- line: 162
            -- upvalues: v9 (copy), p3 (copy), Flamework (copy), AbilityState (copy)
            p3.promptCount -= 1

            if p3.promptCount == 0 then
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p3.enabledAbility, AbilityState.DISABLED)

                if v9 > 0.1 then
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p3.enabledAbility, AbilityState.ON_COOLDOWN)
                end
            end
        end)
    end)
end

function self.initDaggerPrompt(_) -- line: 173
    -- upvalues: DeviceUtil (copy), KnitClient (copy), Signal (copy), Players (copy), InteractionCategory (copy), InteractionPriority (copy), EntityUtil (copy), default2 (copy)
    local v10 = Signal.new()

    KnitClient.Controllers.InteractionRegistryController:RegisterInteraction({
        interactionLabel = "Kill!",
        interactionObjectText = "Execute",
        interactionTag = "Civilian",
        instantActivation = true,
        maxActivationDistance = 20,
        removePromptOnInteract = true,
        clickablePrompt = DeviceUtil.isMobileControls(),
        priority = InteractionPriority.ABILITY,
        category = InteractionCategory.ABILITY,
        KeyCode = Enum.KeyCode.R,
        onInteracted = function(_, p13, _) -- onInteracted | line: 186
            -- upvalues: Players (copy), EntityUtil (copy), default2 (copy)
            if not p13:IsA("Model") then
                return nil
            end

            local PlayerFromCharacter = Players:GetPlayerFromCharacter(p13)

            if not PlayerFromCharacter then
                return nil
            end

            local v11 = EntityUtil:getEntity(PlayerFromCharacter)

            if v11 ~= nil then
                v11 = v11:isDead()
            end

            if v11 then
                return nil
            end

            default2.Client:Get("MurderDaggerKill"):CallServer({
                target = PlayerFromCharacter
            })
        end,
        onVisibilityStateChanged = v10
    })
end

function self.enableDaggerPrompt(_) -- line: 209
    -- upvalues: CollectionService (copy), Players (copy)
    for _, player in Players:GetPlayers() do
        local IsMurderer = player:GetAttribute("IsMurderer")

        if IsMurderer == 0 then
            CollectionService:AddTag(player.Character, "Civilian")
        elseif IsMurderer ~= IsMurderer or IsMurderer == "" or not IsMurderer then
            CollectionService:AddTag(player.Character, "Civilian")
        end
    end
end

function self.disableDaggerPrompt(_) -- line: 217
    -- upvalues: KnitClient2 (copy), Players (copy)
    for _, player in Players:GetPlayers() do
        KnitClient2.Controllers.InteractionRegistryController:removePrompt(player.Character, "Civilian")
    end
end

KnitClient.CreateController(self.new())

return nil
