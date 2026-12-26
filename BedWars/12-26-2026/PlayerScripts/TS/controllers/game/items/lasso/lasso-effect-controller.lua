-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager, WatchCharacter = out.AudioCategory, out.AudioManager, out.WatchCharacter
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage = services.CollectionService, services.Players, services.ReplicatedStorage
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local bindFirstPersonAttachment = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "viewmodel", "first-person-attachment").bindFirstPersonAttachment
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local CooldownId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cooldown", "cooldown-id").CooldownId
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local LassoUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "items", "lasso", "lasso-util").LassoUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 29
        return "LassoEffectController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 35
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 39
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "LassoEffectController"
    p1.lassoWrap = {}
end

function self.KnitStart(p2) -- line: 44
    -- upvalues: Flamework (copy), AudioCategory (copy), AudioManager (copy), WatchCharacter (copy), KnitClient (copy), Maid (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), ClientSyncEvents (copy), bindFirstPersonAttachment (copy), KnitController (copy), CooldownId (copy), EntityUtil (copy), BedwarsKitSkin (copy), BedwarsKitSkinMeta (copy), ItemType (copy), LassoUtil (copy), GameSound (copy), WeldUtil (copy)
    KnitController.KnitStart(p2)
    WatchCharacter(function(p3, p4, p5) -- line: 46
        -- upvalues: Flamework (copy), KnitClient (copy), Maid (copy), Players (copy), ClientSyncEvents (copy), CooldownId (copy), ItemType (copy), LassoUtil (copy)
        if p3 ~= Players.LocalPlayer then
            return nil
        end

        local v3 = Maid.new()

        p5:GiveTask(v3)

        local n1 = 0

        local function v4() -- line: 53
            -- upvalues: p4 (copy), v3 (copy), n1 (ref), Flamework (copy), KnitClient (copy), CooldownId (copy), ItemType (copy), LassoUtil (copy)
            v3:DoCleaning()

            local v5 = n1 == 0

            if v5 then
                local Attribute = p4:GetAttribute(LassoUtil.ACTIVE_LASSO_COUNT_ATTRIBUTE)

                if Attribute == 0 then
                    Attribute = false
                elseif Attribute ~= Attribute or Attribute == "" then
                    Attribute = false
                end

                v5 = not Attribute and not Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):isOnCooldown(CooldownId.LASSO_THROW)
            end

            if v5 then
                return nil
            end

            local v6 = KnitClient.Controllers.ViewmodelController:getFirstPersonHandItem()

            if (if v6 == nil then v6 else v6.Name) ~= ItemType.LASSO then
                return nil
            end

            for _, descendant in v6:GetDescendants() do
                if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                    local LocalTransparencyModifier = descendant.LocalTransparencyModifier

                    descendant.LocalTransparencyModifier = 1
                    v3:GiveTask(function() -- line: 78
                        -- upvalues: descendant (copy), LocalTransparencyModifier (copy)
                        if descendant.Parent then
                            descendant.LocalTransparencyModifier = LocalTransparencyModifier
                        end
                    end)
                elseif descendant:IsA("ParticleEmitter") or descendant:IsA("Beam") or descendant:IsA("Trail") then
                    local Enabled = descendant.Enabled

                    if descendant:IsA("ParticleEmitter") then
                        descendant:Clear()
                    end

                    descendant.Enabled = false
                    v3:GiveTask(function() -- line: 89
                        -- upvalues: descendant (copy), Enabled (copy)
                        if descendant.Parent then
                            descendant.Enabled = Enabled
                        end
                    end)
                end
            end
        end

        p5:GiveTask(p4:GetAttributeChangedSignal(LassoUtil.ACTIVE_LASSO_COUNT_ATTRIBUTE):Connect(v4))
        p5:GiveTask(ClientSyncEvents.ViewModelItemAdded:connect(v4))
        p5:GiveTask(ClientSyncEvents.CooldownStarted:connect(function(p6) -- line: 99
            -- upvalues: v4 (copy), CooldownId (copy)
            if p6.cooldownId == CooldownId.LASSO_THROW then
                v4()
            end
        end))
        p5:GiveTask(ClientSyncEvents.CooldownExpired:connect(function(p7) -- line: 104
            -- upvalues: v4 (copy), CooldownId (copy)
            if p7.cooldownId == CooldownId.LASSO_THROW then
                v4()
            end
        end))
        p5:GiveTask(ClientSyncEvents.CooldownCancelled:connect(function(p8) -- line: 109
            -- upvalues: v4 (copy), CooldownId (copy)
            if p8.cooldownId == CooldownId.LASSO_THROW then
                v4()
            end
        end))
        p5:GiveTask(ClientSyncEvents.ProjectileLaunched:connect(function(p9) -- line: 114
            -- upvalues: p3 (copy), p4 (copy), n1 (ref), v4 (copy)
            if p9:isCancelled() or p9.shooter ~= p4 or p9.projectileType ~= "lasso" or not p9.projectile.Parent then
                return nil
            end

            n1 += 1
            p9.projectile.Destroying:Once(function() -- line: 119
                -- upvalues: p3 (copy), p4 (copy), n1 (ref), v4 (copy)
                n1 -= 1

                if p3.Character == p4 then
                    v4()
                end
            end)
            v4()
        end))
        v4()
    end)
    CollectionService:GetInstanceAddedSignal("LassoHooked"):Connect(function(p10) -- line: 130
        -- upvalues: p2 (copy), Maid (copy), ReplicatedStorage (copy), BedwarsKitSkin (copy), WeldUtil (copy)
        local v7 = p10:GetAttribute("LassoHookedSkin") or BedwarsKitSkin.DEFAULT
        local LassoWrap = ReplicatedStorage.Assets.Misc.LassoWrap
        local clone = (LassoWrap:FindFirstChild(v7) or LassoWrap.default):Clone()

        clone.Parent = p10

        local UpperTorso = p10:FindFirstChild("UpperTorso")

        if not UpperTorso then
            return nil
        end

        local _CFrame = UpperTorso.CFrame
        local v8 = CFrame.Angles(0, 1.5707963267948966, 0)

        clone.Rope.CFrame = _CFrame * v8
        WeldUtil:weldParts(clone.Rope, UpperTorso)

        local v9 = Maid.new()

        v9:GiveTask(clone)
        v9:GiveTask(p10.Destroying:Connect(function() -- line: 146
            -- upvalues: p10 (copy), p2 (copy)
            p2.lassoWrap[p10] = nil
        end))
        p2.lassoWrap[p10] = v9
    end)
    CollectionService:GetInstanceRemovedSignal("LassoHooked"):Connect(function(p11) -- line: 155
        -- upvalues: p2 (copy)
        local v10 = p2.lassoWrap[p11]

        if v10 ~= nil then
            v10:DoCleaning()
        end

        p2.lassoWrap[p11] = nil
    end)
    ClientSyncEvents.ProjectileLaunched:connect(function(p12) -- line: 167
        -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), Maid (copy), bindFirstPersonAttachment (copy), EntityUtil (copy), BedwarsKitSkinMeta (copy), ItemType (copy), GameSound (copy)
        if p12:isCancelled() or p12.projectileType ~= "lasso" or not p12.shooter then
            return nil
        end

        local v11 = EntityUtil:getEntity(p12.shooter)

        if not v11 then
            return nil
        end

        local RightHand = v11:getInstance():FindFirstChild("RightHand")

        if RightHand ~= nil then
            RightHand = RightHand:FindFirstChild("RightGripAttachment")
        end

        if not RightHand then
            return nil
        end

        local Handle = p12.projectile:FindFirstChild("Handle")

        if not Handle then
            return nil
        end

        local Handle2 = p12.projectile:FindFirstChild("Handle")

        if Handle2 ~= nil then
            Handle2 = Handle2:FindFirstChild("Beam")
        end

        if not Handle2 then
            return nil
        end

        local Handle3 = p12.projectile:FindFirstChild("Handle")

        if Handle3 ~= nil then
            Handle3 = Handle3:FindFirstChild("BeamPoint")
        end

        if not Handle3 then
            return nil
        end

        local lassy = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(p12.shooter)].lassy

        if if lassy == nil then lassy else lassy.beamColor then
            Handle2.Color = ColorSequence.new(lassy.beamColor)
        end

        local v13 = if lassy == nil then lassy else lassy.beamTexture

        if v13 ~= "" and v13 then
            Handle2.Texture = lassy.beamTexture
        end

        Handle2.Attachment0 = RightHand
        Handle2.Attachment1 = Handle3

        local v14 = Maid.new()

        v14:GiveTask(Handle2.Destroying:Connect(function() -- line: 228
            -- upvalues: v14 (copy)
            return v14:DoCleaning()
        end))

        local v15

        if p12:isLocalShooter() then
            local function v16(p13) -- line: 231
                -- upvalues: KnitClient (copy), ItemType (copy)
                if p13.Name ~= ItemType.LASSO then
                    return nil
                end

                local v17 = KnitClient.Controllers.ViewmodelController:getViewModel()

                if v17 ~= nil then
                    v17 = v17:FindFirstChild("RightHand")

                    if v17 ~= nil then
                        v17 = v17:FindFirstChild("RightGripAttachment")
                    end
                end

                return if if v17 == nil then v17 else v17:IsA("Attachment") then v17 else nil
            end

            local Handle = Handle2

            v15 = bindFirstPersonAttachment(RightHand, v16, function(p14) -- line: 248
                -- upvalues: Handle (copy)
                Handle.Attachment0 = p14

                return Handle.Attachment0
            end)
        end

        if v15 then
            v14:GiveTask(v15)
        end

        local UpperTorso = v11:getInstance():FindFirstChild("UpperTorso")

        if UpperTorso ~= nil then
            UpperTorso = UpperTorso:FindFirstChild("BodyFrontAttachment")
        end

        v14:GiveTask(RightHand.Destroying:Connect(function() -- line: 261
            -- upvalues: Handle2 (ref), v15 (ref), UpperTorso (ref)
            if v15 ~= nil then
                v15:DoCleaning()
            end

            if UpperTorso and Handle2.Parent then
                Handle2.Attachment0 = UpperTorso
            end
        end))

        local v18 = AudioManager:playAudio(GameSound.GRAPPLING_HOOK_EXTEND_LOOP, {
            rollOffMaxDistance = 150,
            looped = true,
            position = Handle.Position,
            parent = Handle,
            category = AudioCategory.EFFECTS
        })

        v14:GiveTask(function() -- line: 277
            -- upvalues: v18 (copy)
            if v18 ~= nil then
                v18:Stop()
            end

            if v18 ~= nil then
                v18:Destroy()
            end
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
