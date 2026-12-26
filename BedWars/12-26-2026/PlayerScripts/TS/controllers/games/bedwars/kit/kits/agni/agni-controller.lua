-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, StarterPlayer = services.CollectionService, services.Players, services.StarterPlayer
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local AgniKitUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "agni", "agni-util").AgniKitUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 28
        return "AgniController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 34
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 38
    -- upvalues: Maid (copy), BedwarsKit (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.AGNI)
    p1.Name = "AgniController"
    p1.maid = Maid.new()
end

function self.onKitLocalActivated(_, p3) -- line: 43
    -- upvalues: KnitClient (copy), Players (copy), ClientSyncEvents (copy), AbilityId (copy), EntityUtil (copy), BedwarsKit (copy)
    p3:GiveTask(ClientSyncEvents.CanUseLocalAbility:connect(function(p4) -- line: 44
        -- upvalues: KnitClient (copy), Players (copy), AbilityId (copy), EntityUtil (copy), BedwarsKit (copy)
        if p4.userCharacter ~= Players.LocalPlayer.Character or not KnitClient.Controllers.KitController:isUsingKit(Players.LocalPlayer, BedwarsKit.AGNI) then
            return nil
        end

        local v3 = EntityUtil:getEntity(Players.LocalPlayer)

        if not v3 then
            return nil
        end

        if p4.ability ~= AbilityId.ROCKET_DETONATE then
            return
        end

        if not (if v3 == nil then v3 else v3:isAlive()) then
            p4:setCancelled(true)

            return nil
        end

        local Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character = Character:FindFirstChildWhichIsA("Humanoid")
        end

        if not Character or Players.LocalPlayer.Character:HasTag("zipline-attached") then
            p4:setCancelled(true)

            return nil
        end
    end))
end

function self.onKitLocalDeactivated(_) -- line: 80
end

function self.onKitReplicationActivated(p6, p7) -- line: 82
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient2 (copy), CollectionService (copy), Players (copy), StarterPlayer (copy), EntityUtil (copy), BedwarsKitSkin (copy), BedwarsKitSkinMeta (copy), AgniKitUtil (copy), default (copy), GameSound (copy)
    default.Client:OnEvent("RocketDetonateEvent", function(p8) -- line: 83
        -- upvalues: p6 (copy), AudioCategory (copy), AudioManager (copy), KnitClient2 (copy), CollectionService (copy), Players (copy), StarterPlayer (copy), EntityUtil (copy), BedwarsKitSkin (copy), BedwarsKitSkinMeta (copy), AgniKitUtil (copy), GameSound (copy)
        if p8.player then
            p6:detonateRocketAbility()

            local Character = p8.player.Character

            if not Character then
                return nil
            end

            local PrimaryPart = Character.PrimaryPart

            if not PrimaryPart then
                return nil
            end

            local Humanoid = Character:FindFirstChild("Humanoid")

            Humanoid.JumpHeight = 3
            Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)

            local UpperTorso = Character:FindFirstChild("UpperTorso")

            if UpperTorso ~= nil then
                UpperTorso = UpperTorso:FindFirstChild("BodyBackAttachment")
            end

            local Children = UpperTorso:GetChildren()

            local function v4(p9) -- line: 104
                return p9:IsA("ParticleEmitter")
            end

            local t4 = {}
            local n1 = 0

            for v5, v6 in Children do
                local _ = v5 - 1

                if v6:IsA("ParticleEmitter") == true then
                    n1 += 1
                    t4[n1] = v6
                end
            end

            local function v7(p10) -- line: 118
                -- upvalues: CollectionService (copy)
                return CollectionService:AddTag(p10, "FirstPersonHidden")
            end

            for v8, v9 in t4 do
                local _ = v8 - 1

                CollectionService:AddTag(v9, "FirstPersonHidden")
            end

            local connection

            connection = Humanoid.Jumping:Connect(function() -- line: 126
                -- upvalues: PrimaryPart (copy), connection (ref), KnitClient2 (copy), StarterPlayer (copy), AgniKitUtil (copy)
                PrimaryPart:ApplyImpulse(AgniKitUtil.ROCKET_UPDRAFT_IMPULSE * PrimaryPart.AssemblyMass)
                connection:Disconnect()
                KnitClient2.Controllers.JumpHeightController:setJumpHeight(StarterPlayer.CharacterJumpHeight)
            end)
            p6.maid:GiveTask(connection)
            p6.maid:GiveTask(function() -- line: 135
                -- upvalues: KnitClient2 (copy), StarterPlayer (copy)
                KnitClient2.Controllers.JumpHeightController:setJumpHeight(StarterPlayer.CharacterJumpHeight)
            end)

            local v10 = EntityUtil:getEntity(p8.player)
            local v11 = if KnitClient2.Controllers.KitSkinController:getKitSkin(p8.player) == BedwarsKitSkin.SPIRIT_AGNI then BedwarsKitSkinMeta[BedwarsKitSkin.SPIRIT_AGNI].agni.satchelSound else GameSound.PYRO_ROCKET
            local t5 = {
                position = if p8.player == Players.LocalPlayer then nil elseif v10 == nil then v10 else v10:getInstance():GetPrimaryPartCFrame().Position,
                rollOffMaxDistance = 100
            }

            t5.category = AudioCategory.GAMEPLAY

            local v12 = AudioManager:playAudio(v11, t5)

            task.delay(1.5, function() -- line: 157
                -- upvalues: t4 (copy), v12 (copy), CollectionService (copy)
                v12:Destroy()

                local function v13(p11) -- line: 159
                    -- upvalues: CollectionService (copy)
                    return CollectionService:RemoveTag(p11, "FirstPersonHidden")
                end

                for v14, v15 in t4 do
                    local _ = v14 - 1

                    CollectionService:RemoveTag(v15, "FirstPersonHidden")
                end
            end)
        end
    end):andThen(function(p12) -- line: 168
        -- upvalues: p7 (copy)
        p7:GiveTask(p12)
    end)
end

function self.onKitReplicationDeactivated(_) -- line: 173
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 175
end

function self.onAbilityUsed(_, _, _) -- line: 177
end

function self.KnitStart(p20) -- line: 179
    -- upvalues: BaseKitController (copy)
    BaseKitController.KnitStart(p20)
end

function self.detonateRocketAbility(p21) -- line: 182
    local activateRocketAbilityMaid = p21.activateRocketAbilityMaid

    if activateRocketAbilityMaid ~= nil then
        activateRocketAbilityMaid:DoCleaning()
    end
end

KnitClient.CreateController(self.new())

return nil
