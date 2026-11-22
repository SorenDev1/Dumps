-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, AudioManager = out.AnimationUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitClient2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src", "Knit", "KnitClient")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 24
        return "OasisController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 30
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 34
    -- upvalues: BedwarsKit (copy), default (copy), GameSound (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.OASIS, {
        sounds = {
            GameSound.OASIS_HEAL_PROJECTILE_1,
            GameSound.OASIS_HEAL_PROJECTILE_2,
            GameSound.OASIS_HEAL_PROJECTILE_3,
            GameSound.OASIS_HEAL_PROJECTILE_4,
            GameSound.OASIS_BUFF_PROJECTILE_1,
            GameSound.OASIS_BUFF_PROJECTILE_2,
            GameSound.OASIS_BUFF_PROJECTILE_3,
            GameSound.OASIS_BUFF_PROJECTILE_4,
            GameSound.OASIS_SWAP_BUFF,
            GameSound.OASIS_SWAP_HEAL,
            GameSound.OASIS_WATER_VEIL_APPLY,
            GameSound.OASIS_WATER_VEIL_LOOP,
            GameSound.OASIS_CANNOT_TARGET
        }
    })
    p1.Name = "OasisController"
    p1.healVeilTargetRemote = default.Client:Get("HealVeilTargetsSelected")
    p1.healVeilEndedEarlyRemote = default.Client:Get("HealVeilEndedEarly")
    p1.healVeilEffectMaids = {}
end

function self.KnitStart(p2) -- line: 43
    -- upvalues: Players (copy), BaseKitController (copy)
    BaseKitController.KnitStart(p2)
    p2.healVeilTargetRemote:Connect(function(p3, p4, p5) -- line: 45
        -- upvalues: p2 (copy), Players (copy)
        local PlayerByUserId = Players:GetPlayerByUserId(p3)

        if not PlayerByUserId then
            return nil
        end

        local function v3(p6) -- line: 51
            -- upvalues: Players (copy)
            return Players:GetPlayerByUserId(p6)
        end

        local t4 = {}
        local n1 = 0

        for v4, v5 in p4 do
            local _ = v4 - 1
            local PlayerByUserId = Players:GetPlayerByUserId(v5)

            if PlayerByUserId ~= nil then
                n1 += 1
                t4[n1] = PlayerByUserId
            end
        end

        if #t4 == 0 then
            return nil
        end

        p2:playWaterVeilUserEffect(PlayerByUserId)

        for _, v6 in t4 do
            p2:createWaterVeilEffect(v6, p5)
        end
    end)
    p2.healVeilEndedEarlyRemote:Connect(function(p7) -- line: 74
        -- upvalues: p2 (copy)
        local v7 = p2.healVeilEffectMaids[p7]

        if v7 ~= nil then
            v7:DoCleaning()
        end
    end)
end

function self.onKitLocalActivated(_, _) -- line: 83
end

function self.onKitLocalDeactivated(_) -- line: 85
end

function self.onKitReplicationActivated(_, _) -- line: 87
end

function self.onKitReplicationDeactivated(_) -- line: 89
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 91
end

function self.onAbilityUsed(_, _, _) -- line: 93
end

function self.playWaterVeilUserEffect(_, p21) -- line: 95
    -- upvalues: AnimationUtil (copy), KnitClient (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy)
    AnimationUtil:playAnimation(p21, GameAnimationUtil:getAssetId(AnimationType.PUNCH))

    if p21 == Players.LocalPlayer then
        KnitClient.Controllers.ViewmodelController:playAnimation(AnimationType.FP_USE_ITEM)
    end
end

function self.createWaterVeilEffect(p22, p23, p24) -- line: 101
    -- upvalues: AudioManager (copy), KnitClient2 (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), WeldUtil (copy)
    if not p23.Character then
        return nil
    end

    local clone = ReplicatedStorage.Assets.Effects.OasisWaterVeil:Clone()
    local v8 = Maid.new()

    v8:GiveTask(clone)
    p22.healVeilEffectMaids[p23.UserId] = v8

    local function v9(p25) -- line: 111
        -- upvalues: p23 (copy), clone (copy), KnitClient2 (copy), Players (copy)
        for v10, descendant in (clone:GetDescendants()) do
            local _ = v10 - 1

            if (descendant:IsA("ParticleEmitter") or descendant:IsA("Beam")) and (p23 ~= Players.LocalPlayer or KnitClient2.Controllers.CameraPerspectiveController:getCameraPerspective() ~= 0 or not p25) then
                descendant.Enabled = p25
            end
        end
    end

    v9(false)
    clone.Parent = p23.Character
    WeldUtil:weldAccessory(p23.Character, clone)
    v9(true)

    local v11 = Maid.new()

    if p23 == Players.LocalPlayer then
        local v12 = AudioManager:playAudio(GameSound.OASIS_WATER_VEIL_APPLY, {
            position = nil
        })
        local v13 = AudioManager:playAudio(GameSound.OASIS_WATER_VEIL_LOOP, {
            position = nil
        })

        v11:GiveTask(v12)
        v11:GiveTask(v13)
        v8:GiveTask(v11)
    end

    local v14 = p24 - Workspace:GetServerTimeNow()

    task.delay(v14, function() -- line: 144
        -- upvalues: v8 (copy), v9 (copy), v11 (copy)
        v9(false)
        v11:DoCleaning()
        task.wait(1)
        v8:DoCleaning()
    end)
end

KnitClient.CreateController(self.new())

return nil
