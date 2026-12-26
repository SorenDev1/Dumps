-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local BackpackKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "backpack-knit-controller").BackpackKnitController
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local CooldownId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cooldown", "cooldown-id").CooldownId
local FireworkType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "firework", "firework-effect-type").FireworkType
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local FireworkBackpackBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "items", "firework-backpack", "firework-backpack-balance").FireworkBackpackBalance
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 23
        return "FireworkBackpackController"
    end,
    __index = BackpackKnitController
})

self.__index = self

function self.new(...) -- line: 29
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 33
    -- upvalues: Maid (copy), BackpackKnitController (copy)
    BackpackKnitController.constructor(p1)
    p1.Name = "FireworkBackpackController"
    p1.abilityMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 38
    -- upvalues: Flamework (copy), AudioCategory (copy), AudioManager (copy), KnitClient (copy), Players (copy), BackpackKnitController (copy), CooldownId (copy), FireworkType (copy), ItemType (copy), FireworkBackpackBalance (copy), default (copy), GameSound (copy)
    BackpackKnitController.KnitStart(p2)
    KnitClient.Controllers.PreloadController:preloadForItemType(ItemType.FIREWORK_BACKPACK, {
        sounds = { GameSound.FIREWORK_LAUNCH }
    })
    default.Client:Get("FireFireworkBackpack"):Connect(function(p3) -- line: 43
        -- upvalues: Flamework (copy), AudioCategory (copy), AudioManager (copy), KnitClient (copy), Players (copy), CooldownId (copy), FireworkType (copy), FireworkBackpackBalance (copy), GameSound (copy)
        local Character = p3.player.Character

        if not Character then
            return nil
        end

        local PrimaryPart = Character.PrimaryPart

        if not PrimaryPart then
            return nil
        end

        if p3.player == Players.LocalPlayer then
            local Character = Players.LocalPlayer.Character

            if Character ~= nil then
                Character = Character:FindFirstChild("Humanoid")
            end

            local AssemblyLinearVelocity, AssemblyMass = PrimaryPart.AssemblyLinearVelocity, PrimaryPart.AssemblyMass
            local v3 = AssemblyLinearVelocity.Y * AssemblyMass

            if Character ~= nil then
                Character = Character:GetState()
            end

            if Character == Enum.HumanoidStateType.Landed then
                v3 = 0
            end

            Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):setOnCooldown(CooldownId.BACKPACK, FireworkBackpackBalance.COOLDOWN)
            PrimaryPart:ApplyImpulse((Vector3.new(0, p3.power * AssemblyMass - v3, 0)))
            AudioManager:playAudio(GameSound.FIREWORK_LAUNCH, {
                category = AudioCategory.COSMETICS
            })
        else
            AudioManager:playAudio(GameSound.FIREWORK_LAUNCH, {
                position = PrimaryPart.Position,
                category = AudioCategory.COSMETICS
            })
        end

        KnitClient.Controllers.ExplosionController:playExplodeEffect(PrimaryPart.Position, 1, {
            disableSound = true
        })

        local Character2 = p3.player.Character

        if Character2 ~= nil then
            Character2 = Character2:FindFirstChild("firework_backpack")
        end

        if not Character2 then
            return
        end

        local Handle

        if Character2 ~= nil then
            Handle = Character2:FindFirstChild("Handle")

            if Handle ~= nil then
                Handle = Handle:FindFirstChild("EffectsAttachment")
            end
        else
            Handle = Character2
        end

        if Handle ~= nil then
            local Children = Handle:GetChildren()

            local function v5(p4) -- line: 101
                if p4:IsA("ParticleEmitter") or p4:IsA("PointLight") or p4:IsA("Trail") then
                    p4.Enabled = true
                end
            end

            for v6, v7 in Children do
                local _ = v6 - 1

                if v7:IsA("ParticleEmitter") or v7:IsA("PointLight") or v7:IsA("Trail") then
                    v7.Enabled = true
                end
            end
        end

        task.delay(FireworkBackpackBalance.FLIGHT_DURATION, function() -- line: 110
            -- upvalues: Character (copy), PrimaryPart (copy), Handle (ref), KnitClient (copy), FireworkType (copy)
            if Character.Humanoid:GetState() == Enum.HumanoidStateType.Freefall then
                KnitClient.Controllers.FireworkController:playFireworkEffect(PrimaryPart.Position + Vector3.new(0, 5, 0), FireworkType.NEW_YEARS, {
                    sizeMultiplier = 0.4,
                    volumeMultiplier = 1
                })
            end

            if Handle == nil then
                return
            end

            local Children = Handle:GetChildren()

            local function v8(p5) -- line: 123
                if p5:IsA("ParticleEmitter") or p5:IsA("PointLight") or p5:IsA("Trail") then
                    p5.Enabled = false
                end
            end

            for v9, v10 in Children do
                local _ = v9 - 1

                if v10:IsA("ParticleEmitter") or v10:IsA("PointLight") or v10:IsA("Trail") then
                    v10.Enabled = false
                end
            end
        end)
    end)
end

function self.isRelevantItem(_, p7) -- line: 136
    -- upvalues: ItemType (copy)
    return p7.itemType == ItemType.FIREWORK_BACKPACK
end

function self.onEnable(p8, _, _) -- line: 139
    -- upvalues: Flamework (copy), AbilityId (copy), getItemMeta (copy), ItemType (copy)
    local v11 = true

    p8.abilityMaid:GiveTask(function() -- line: 141
        -- upvalues: v11 (ref)
        v11 = false

        return v11
    end)
    task.spawn(function() -- line: 145
        -- upvalues: p8 (copy), v11 (ref), Flamework (copy), AbilityId (copy), getItemMeta (copy), ItemType (copy)
        local v12 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")
        local FIREWORK_BACKPACK = AbilityId.FIREWORK_BACKPACK
        local image = getItemMeta(ItemType.FIREWORK_BACKPACK).image

        if image == nil then
            image = ""
        end

        local t4 = {
            abilityButton = {
                icon = image
            }
        }

        t4.abilityType = "MiscPrimary"

        local v13 = v12:enableAbility(FIREWORK_BACKPACK, t4):expect()

        if v11 then
            p8.abilityMaid:GiveTask(v13)
        else
            v13.Destroy()
        end
    end)
end

function self.onDisable(p11) -- line: 167
    p11.abilityMaid:DoCleaning()
end

KnitClient.CreateController(self.new())

return nil
