-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local SkeletonKitBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "skeleton", "skeleton-kit-balance").SkeletonKitBalance
local PvPArenaAugmentType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "pvp-arena", "augments", "pvp-arena-augment-type").PvPArenaAugmentType
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local PvPArenaBaseAugmentController = RuntimeLib.import(script, script.Parent.Parent.Parent, "pvp-arena-base-augment-controller").PvPArenaBaseAugmentController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 22
        return "PvPArenaMarrowAugmentController"
    end,
    __index = PvPArenaBaseAugmentController
})

self.__index = self

function self.new(...) -- line: 28
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 32
    -- upvalues: Maid (copy), PvPArenaAugmentType (copy), PvPArenaBaseAugmentController (copy)
    PvPArenaBaseAugmentController.constructor(p1, PvPArenaAugmentType.MARROW)
    p1.Name = "PvPArenaMarrowAugmentController"
    p1.poisonStatusMaid = Maid.new()
end

function self.onGameInit(p2) -- line: 37
    -- upvalues: KnitClient2 (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), SkeletonKitBalance (copy), default (copy), PvPArenaBaseAugmentController (copy)
    PvPArenaBaseAugmentController.onGameInit(p2)
    default.Client:Get("SkeletonKit_SpawnPoisonCloud"):Connect(function(p3) -- line: 40
        -- upvalues: ReplicatedStorage (copy), Workspace (copy)
        local v3 = p3.endServerTime - Workspace:GetServerTimeNow()

        if v3 <= 0 then
            return nil
        end

        local clone = ReplicatedStorage.Assets.Effects.SkeletonKit_Smoke:Clone()

        clone:PivotTo(CFrame.new(p3.position))
        clone.Parent = Workspace
        clone.Smoke:Emit(10)
        task.delay(v3, function() -- line: 49
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
    end)
    default.Client:Get("SkeletonKit_PlayerEnteredPoisonCloud"):Connect(function(p4) -- line: 54
        -- upvalues: p2 (copy), KnitClient2 (copy), Players (copy), SkeletonKitBalance (copy)
        if p4.player ~= Players.LocalPlayer then
            return nil
        end

        p2.poisonStatusMaid:DoCleaning()

        if SkeletonKitBalance.PoisonDisablesJump then
            p2.poisonStatusMaid:GiveTask(KnitClient2.Controllers.JumpHeightController:getJumpModifier():addModifier({
                jumpHeightMultiplier = 0,
                airJumps = 0
            }))
        end

        if SkeletonKitBalance.PoisonDisablesSprint or SkeletonKitBalance.PoisonMoveSpeedMultiplier ~= 1 then
            p2.poisonStatusMaid:GiveTask(KnitClient2.Controllers.SprintController:getMovementStatusModifier():addModifier({
                blockSprint = SkeletonKitBalance.PoisonDisablesSprint,
                moveSpeedMultiplier = SkeletonKitBalance.PoisonMoveSpeedMultiplier
            }))
        end
    end)
    default.Client:Get("SkeletonKit_PlayerExitedPoisonCloud"):Connect(function(p5) -- line: 74
        -- upvalues: p2 (copy), Players (copy)
        if p5.player ~= Players.LocalPlayer then
            return nil
        end

        p2.poisonStatusMaid:DoCleaning()
    end)
end

function self.onActivated(_) -- line: 81
    -- upvalues: Flamework (copy), KnitClient (copy), AbilityId (copy), BedwarsImageId (copy)
    KnitClient.Controllers.PvpArenaAugmentAbilityController:registerAbilities({
        AbilityId.SKELETON_ABILITY
    })

    local v4 = KnitClient.Controllers.PvpArenaAugmentAbilityController:getAbilityType(AbilityId.SKELETON_ABILITY)

    if not v4 then
        return nil
    end

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):disableAbility(AbilityId.SKELETON_ABILITY)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.SKELETON_ABILITY, {
        abilityType = v4,
        abilityButton = {
            icon = BedwarsImageId.SKELETON_KIT_ABILITY_ICON
        }
    })
end

KnitClient.CreateController(self.new())

return nil
