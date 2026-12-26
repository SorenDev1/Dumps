-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioManager, WatchCharacter = out.AudioManager, out.WatchCharacter
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, HttpService, Players, ReplicatedStorage = services.CollectionService, services.HttpService, services.Players, services.ReplicatedStorage
local RunService, Workspace = services.RunService, services.Workspace
local VignetteType = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "effect", "vignette", "vignette-meta").VignetteType
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 23
        return "VoidEnchantController"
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
    p1.Name = "VoidEnchantController"
    p1.trainingDummyMaids = {}
end

function self.KnitStart(p2) -- line: 38
    -- upvalues: WatchCharacter (copy), KnitClient (copy), Maid (copy), CollectionService (copy), Players (copy), VignetteType (copy), KnitController (copy)
    KnitController.KnitStart(p2)
    WatchCharacter(function(p3, p4, p5) -- line: 40
        -- upvalues: p2 (copy), KnitClient (copy), CollectionService (copy), Players (copy), VignetteType (copy)
        p4:GetAttributeChangedSignal("VoidEnchantStacks"):Connect(function() -- line: 41
            -- upvalues: p3 (copy), p4 (copy), p2 (copy), KnitClient (copy), Players (copy), VignetteType (copy)
            local VoidEnchantStacks = p4:GetAttribute("VoidEnchantStacks")

            if VoidEnchantStacks == nil then
                VoidEnchantStacks = 0
            end

            if p3 == Players.LocalPlayer then
                local v3 = if VoidEnchantStacks == 0 then VoidEnchantStacks elseif VoidEnchantStacks == VoidEnchantStacks then VoidEnchantStacks and VoidEnchantStacks > 0 else VoidEnchantStacks

                if v3 ~= 0 and v3 == v3 and v3 then
                    KnitClient.Controllers.VignetteController:createVignette(VignetteType.EXECUTE)
                else
                    KnitClient.Controllers.VignetteController:destroyVignette(VignetteType.EXECUTE)
                end
            end

            p2:updateStacks(p3, p4, VoidEnchantStacks)
        end)

        local VoidEnchantStacks = p4:GetAttribute("VoidEnchantStacks")

        if VoidEnchantStacks ~= nil then
            p2:updateStacks(p3, p4, VoidEnchantStacks)
        end

        p5:GiveTask(function() -- line: 64
            -- upvalues: p3 (copy), CollectionService (copy)
            local Tagged = CollectionService:GetTagged(p3.Name .. ":void_enchant_orb")

            local function v4(p6) -- line: 66
                p6:Destroy()
            end

            for v5, v6 in Tagged do
                local _ = v5 - 1

                v6:Destroy()
            end
        end)
    end)

    local function v7(p7) -- line: 74
        -- upvalues: p2 (copy), Maid (copy), CollectionService (copy)
        if not p7:IsA("Model") then
            return nil
        end

        local v8 = p2.trainingDummyMaids[p7]

        if v8 ~= nil then
            v8:DoCleaning()
        end

        local v9 = Maid.new()

        p2.trainingDummyMaids[p7] = v9
        v9:GiveTask(function() -- line: 85
            -- upvalues: p7 (copy), p2 (copy), CollectionService (copy)
            p2.trainingDummyMaids[p7] = nil

            local Tagged = CollectionService:GetTagged(p2:getOrbTag(p7))

            local function v10(p8) -- line: 88
                p8:Destroy()
            end

            for v11, v12 in Tagged do
                local _ = v11 - 1

                v12:Destroy()
            end
        end)

        local function v13() -- line: 95
            -- upvalues: p7 (copy), p2 (copy)
            local VoidEnchantStacks = p7:GetAttribute("VoidEnchantStacks")

            if VoidEnchantStacks == nil then
                VoidEnchantStacks = 0
            end

            p2:updateStacks(nil, p7, VoidEnchantStacks)
        end

        v9:GiveTask(p7:GetAttributeChangedSignal("VoidEnchantStacks"):Connect(v13))
        v9:GiveTask(p7.Destroying:Once(function() -- line: 104
            -- upvalues: v9 (copy)
            return v9:DoCleaning()
        end))

        if p7:GetAttribute("VoidEnchantStacks") == nil then
            return
        end

        local VoidEnchantStacks = p7:GetAttribute("VoidEnchantStacks")

        if VoidEnchantStacks == nil then
            VoidEnchantStacks = 0
        end

        p2:updateStacks(nil, p7, VoidEnchantStacks)
    end

    local trainingRoomDummy = CollectionService:GetTagged("trainingRoomDummy")

    for v14, v15 in trainingRoomDummy do
        v7(v15, v14 - 1, trainingRoomDummy)
    end

    CollectionService:GetInstanceAddedSignal("trainingRoomDummy"):Connect(v7)
end

function self.updateStacks(p9, _, p11, p12) -- line: 117
    -- upvalues: AudioManager (copy), KnitClient (copy), Maid (copy), CollectionService (copy), HttpService (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
    local v16 = p9:getOrbTag(p11)
    local Tagged = CollectionService:GetTagged(v16)
    local v17, v18

    if #Tagged > 0 then
        v18 = Tagged[1]
        v17 = v18
    end

    if p12 == 0 and v18 then
        v18:Destroy()

        return nil
    end

    if v18 == nil then
        local v19 = Maid.new()

        v18 = ReplicatedStorage.Assets.Effects.VoidEnchantOrb:Clone()
        v17 = v18
        v18.Parent = Workspace
        CollectionService:AddTag(v18, v16)
        v18:SetAttribute("CurrentSize", 1)

        local v20 = HttpService:GenerateGUID(false)
        local n1 = 0

        RunService:BindToRenderStep(v20, Enum.RenderPriority.Last.Value, function(p13) -- line: 139
            -- upvalues: p11 (copy), v17 (ref), n1 (ref)
            n1 += p13

            local Head = p11:FindFirstChild("Head")

            if not Head then
                return nil
            end

            local v21 = v17

            if v21 ~= nil then
                v21 = v21.PrimaryPart
            end

            if not v21 then
                return nil
            end

            local v22 = Head.Position + Vector3.new(0, 5, 0)
            local v23 = CFrame.Angles(6.283185307179586 * (n1 % 2), 6.283185307179586 * (n1 % 3), 6.283185307179586 * (n1 % 1.5))

            v17:PivotTo(CFrame.new(v22) * v23)
        end)
        v19:GiveTask(KnitClient.Controllers.CombatController:onEntityDeath(function(p14) -- line: 161
            -- upvalues: p11 (copy), v17 (ref), AudioManager (copy), KnitClient (copy), Players (copy), ReplicatedStorage (copy), GameSound (copy)
            if p14.entityInstance ~= p11 or not v17 then
                return
            end

            local PrimaryPart = v17.PrimaryPart

            if PrimaryPart ~= nil then
                PrimaryPart = PrimaryPart.Position
            end

            v17:Destroy()

            if not PrimaryPart then
                return
            end

            AudioManager:playAudio(GameSound.ENCHANT_VOID_EXPLODE, {
                position = if p11 == Players.LocalPlayer.Character then nil else PrimaryPart
            })
            KnitClient.Controllers.FancyExplosionController:createExplosion({
                radius = 3,
                randomSizeOffset = 0,
                randomPositionOffset = 0,
                inDuration = 0.1,
                outDuration = 0.3,
                position = PrimaryPart,
                model = ReplicatedStorage.Assets.Effects.EnchantVoidOrbExplosion
            })
        end))
        v17.AncestryChanged:Connect(function(_, p16) -- line: 185
            -- upvalues: v19 (copy)
            if p16 == nil then
                v19:DoCleaning()
            end
        end)
    end

    EffectUtil:playEffects({
        v17.Ball.StackBurst
    }, p11)

    if v17.PrimaryPart then
        AudioManager:playAudio(GameSound.ENCHANT_VOID_HIT, {
            position = if p11 == Players.LocalPlayer.Character then nil else v17.PrimaryPart.Position
        })
    end
end

function self.getOrbTag(_, p18) -- line: 199
    local TrainingRoomDummyId = p18:GetAttribute("TrainingRoomDummyId")

    if TrainingRoomDummyId == nil then
        return p18.Name .. ":void_enchant_orb"
    end

    return "training-room-dummy-" .. tostring(TrainingRoomDummyId) .. ":void_enchant_orb"
end

KnitClient.CreateController(self.new())

return nil
