-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, ReplicatedStorage = services.CollectionService, services.ReplicatedStorage
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local bindFirstPersonAttachment = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "viewmodel", "first-person-attachment").bindFirstPersonAttachment
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 23
        return "LassoEffectController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 29
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 33
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "LassoEffectController"
    p1.lassoWrap = {}
end

function self.KnitStart(p2) -- line: 38
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), Maid (copy), CollectionService (copy), ReplicatedStorage (copy), ClientSyncEvents (copy), bindFirstPersonAttachment (copy), KnitController (copy), EntityUtil (copy), BedwarsKitSkin (copy), ItemType (copy), GameSound (copy), WeldUtil (copy)
    KnitController.KnitStart(p2)
    CollectionService:GetInstanceAddedSignal("LassoHooked"):Connect(function(p3) -- line: 41
        -- upvalues: p2 (copy), Maid (copy), ReplicatedStorage (copy), BedwarsKitSkin (copy), WeldUtil (copy)
        local v3 = p3:GetAttribute("LassoHookedSkin") or BedwarsKitSkin.DEFAULT
        local LassoWrap = ReplicatedStorage.Assets.Misc.LassoWrap
        local clone = (LassoWrap:FindFirstChild(v3) or LassoWrap.default):Clone()

        clone.Parent = p3

        local UpperTorso = p3:FindFirstChild("UpperTorso")

        if not UpperTorso then
            return nil
        end

        local _CFrame = UpperTorso.CFrame
        local v4 = CFrame.Angles(0, 1.5707963267948966, 0)

        clone.Rope.CFrame = _CFrame * v4
        WeldUtil:weldParts(clone.Rope, UpperTorso)

        local v5 = Maid.new()

        v5:GiveTask(clone)
        v5:GiveTask(p3.Destroying:Connect(function() -- line: 57
            -- upvalues: p3 (copy), p2 (copy)
            p2.lassoWrap[p3] = nil
        end))
        p2.lassoWrap[p3] = v5
    end)
    CollectionService:GetInstanceRemovedSignal("LassoHooked"):Connect(function(p4) -- line: 66
        -- upvalues: p2 (copy)
        local v6 = p2.lassoWrap[p4]

        if v6 ~= nil then
            v6:DoCleaning()
        end

        p2.lassoWrap[p4] = nil
    end)
    ClientSyncEvents.ProjectileLaunched:connect(function(p5) -- line: 78
        -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), Maid (copy), bindFirstPersonAttachment (copy), EntityUtil (copy), ItemType (copy), GameSound (copy)
        if p5:isCancelled() or p5.projectileType ~= "lasso" or not p5.shooter then
            return nil
        end

        local v7 = EntityUtil:getEntity(p5.shooter)

        if not v7 then
            return nil
        end

        local RightHand = v7:getInstance():FindFirstChild("RightHand")

        if RightHand ~= nil then
            RightHand = RightHand:FindFirstChild("RightGripAttachment")
        end

        if not RightHand then
            return nil
        end

        local Handle = p5.projectile:FindFirstChild("Handle")

        if not Handle then
            return nil
        end

        local Handle2 = p5.projectile:FindFirstChild("Handle")

        if Handle2 ~= nil then
            Handle2 = Handle2:FindFirstChild("Beam")
        end

        if not Handle2 then
            return nil
        end

        local Handle3 = p5.projectile:FindFirstChild("Handle")

        if Handle3 ~= nil then
            Handle3 = Handle3:FindFirstChild("BeamPoint")
        end

        if not Handle3 then
            return nil
        end

        Handle2.Attachment0 = RightHand
        Handle2.Attachment1 = Handle3

        local v8 = Maid.new()

        v8:GiveTask(Handle2.Destroying:Connect(function() -- line: 123
            -- upvalues: v8 (copy)
            return v8:DoCleaning()
        end))

        local v9

        if p5:isLocalShooter() then
            local function v10(p6) -- line: 126
                -- upvalues: KnitClient (copy), ItemType (copy)
                if p6.Name ~= ItemType.LASSO then
                    return nil
                end

                local v11 = KnitClient.Controllers.ViewmodelController:getViewModel()

                if v11 ~= nil then
                    v11 = v11:FindFirstChild("RightHand")

                    if v11 ~= nil then
                        v11 = v11:FindFirstChild("RightGripAttachment")
                    end
                end

                return if if v11 == nil then v11 else v11:IsA("Attachment") then v11 else nil
            end

            local Handle = Handle2

            v9 = bindFirstPersonAttachment(RightHand, v10, function(p7) -- line: 143
                -- upvalues: Handle (copy)
                Handle.Attachment0 = p7

                return Handle.Attachment0
            end)
        end

        if v9 then
            v8:GiveTask(v9)
        end

        local UpperTorso = v7:getInstance():FindFirstChild("UpperTorso")

        if UpperTorso ~= nil then
            UpperTorso = UpperTorso:FindFirstChild("BodyFrontAttachment")
        end

        v8:GiveTask(RightHand.Destroying:Connect(function() -- line: 156
            -- upvalues: Handle2 (ref), v9 (ref), UpperTorso (ref)
            if v9 ~= nil then
                v9:DoCleaning()
            end

            if UpperTorso and Handle2.Parent then
                Handle2.Attachment0 = UpperTorso
            end
        end))

        local v12 = AudioManager:playAudio(GameSound.GRAPPLING_HOOK_EXTEND_LOOP, {
            rollOffMaxDistance = 150,
            looped = true,
            position = Handle.Position,
            parent = Handle,
            category = AudioCategory.EFFECTS
        })

        v8:GiveTask(function() -- line: 172
            -- upvalues: v12 (copy)
            if v12 ~= nil then
                v12:Stop()
            end

            if v12 ~= nil then
                v12:Destroy()
            end
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
