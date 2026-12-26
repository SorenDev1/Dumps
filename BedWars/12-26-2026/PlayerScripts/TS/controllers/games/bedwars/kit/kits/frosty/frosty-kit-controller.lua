-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, RunService = services.CollectionService, services.Players, services.ReplicatedStorage, services.RunService
local Workspace = services.Workspace
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local v1 = Color3.fromRGB(255, 60, 60)
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 28
        return "FrostyKitController"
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
    -- upvalues: BedwarsKit (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.FROSTY)
    p1.Name = "FrostyKitController"
end

function self.KnitStart(p2) -- line: 42
    -- upvalues: CollectionService (copy), BaseKitController (copy)
    BaseKitController.KnitStart(p2)
    CollectionService:GetInstanceAddedSignal("FrostySnowBoulder"):Connect(function(p3) -- line: 44
        -- upvalues: p2 (copy)
        p2:renderSnowBoulder(p3)
    end)

    for _, v4 in CollectionService:GetTagged("FrostySnowBoulder") do
        p2:renderSnowBoulder(v4)
    end
end

function self.onKitLocalActivated(_, _) -- line: 51
end

function self.onKitLocalDeactivated(_) -- line: 53
end

function self.onKitReplicationActivated(_, _) -- line: 55
end

function self.onKitReplicationDeactivated(_) -- line: 57
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 59
end

function self.onAbilityUsed(_, p14, p15) -- line: 61
    -- upvalues: AudioCategory (copy), AudioManager (copy), Players (copy), AbilityId (copy), GameSound (copy)
    if p15.ability ~= AbilityId.FROSTY_SNOW_BOULDER then
        return nil
    end

    local v5 = p14 == Players.LocalPlayer.Character

    AudioManager:playAudio(GameSound.SNOWBALL_THROW, {
        position = if v5 then nil else p14:GetPivot().Position,
        category = AudioCategory.EFFECTS
    })
end

function self.renderSnowBoulder(p16, p17) -- line: 71
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), BedwarsKitSkinMeta (copy), GameSound (copy), EffectUtil (copy), v1 (copy)
    local v6 = Maid.new()
    local KitSkin = p17:GetAttribute("KitSkin")
    local v7

    if KitSkin then
        local v8 = BedwarsKitSkinMeta[KitSkin]

        if v8 ~= nil then
            v8 = v8.frosty
        end

        v7 = v8
    else
        v7 = KitSkin
    end

    local v9 = if v7 == nil then v7 else v7.boulder

    if v9 == nil then
        v9 = ReplicatedStorage.Assets.Effects.Snowball
    end

    local clone = v9:Clone()
    local v10 = clone.Size / math.max(clone.Size.X, clone.Size.Y, clone.Size.Z)

    clone.Anchored = true
    clone.CanCollide = false
    clone.CanQuery = false
    clone.CanTouch = false
    clone.Size = v10 * p17.Size.X
    clone.CFrame = p17.CFrame
    clone.Parent = Workspace
    v6:GiveTask(clone)

    local clone2 = ReplicatedStorage.Assets.Effects.SnowDebris:Clone()

    clone2.Anchored = true
    clone2.CanCollide = false
    clone2.CanQuery = false
    clone2.Transparency = 1
    clone2.Parent = Workspace
    v6:GiveTask(clone2)

    local Descendants = clone2:GetDescendants()

    local function v11(p18) -- line: 113
        return p18:IsA("ParticleEmitter")
    end

    local t5 = {}
    local n1 = 0

    for v12, v13 in Descendants do
        local _ = v12 - 1

        if v13:IsA("ParticleEmitter") == true then
            n1 += 1
            t5[n1] = v13
        end
    end

    local PlayerByUserId = Players:GetPlayerByUserId(p17:GetAttribute("OwnerUserId"))
    local v14 = if PlayerByUserId then KnitClient.Controllers.TeamController:getPlayerTeam(PlayerByUserId) else nil
    local v15 = KnitClient.Controllers.TeamController:getPlayerTeam(Players.LocalPlayer)

    v14 = v14 and v14.id ~= (if v15 == nil then v15 else v15.id)

    if v14 then
        local Highlight = Instance.new("Highlight")

        Highlight.FillTransparency = 1
        Highlight.OutlineColor = v1
        Highlight.DepthMode = Enum.HighlightDepthMode.Occluded
        Highlight.Adornee = clone
        Highlight.Parent = clone
    end

    if v7 ~= nil then
        v7 = v7.particlesThemeColor
    end

    if v7 then
        EffectUtil:colorEffect({
            clone2
        }, v7)
    end

    v6:GiveTask(AudioManager:createAudioPlayer(GameSound.ROLLING_BOULDER_LOOP, {
        rollOffMinDistance = 20,
        rollOffMaxDistance = 120,
        volume = 0.8,
        play = true,
        category = AudioCategory.GAMEPLAY,
        parent = clone
    }))

    local v16 = p17.Position
    local v17 = p17.CFrame.Rotation
    local n2 = 0

    v6:GiveTask(RunService.RenderStepped:Connect(function(p19) -- line: 169
        -- upvalues: p17 (copy), clone (copy), v10 (copy), clone2 (copy), t5 (copy), v16 (ref), v17 (ref), n2 (ref)
        local v20 = v16:Lerp(p17.Position, (math.clamp(p19 * 18, 0, 1)))
        local v21 = v20 - v16
        local v22 = Vector3.new(v21.X, 0, v21.Z)

        v16 = v20

        local v23 = v22.Magnitude > 0.001
        local v24 = p17.Size.X / 2

        clone.Size = v10 * p17.Size.X

        if v23 then
            local v25 = (Vector3.new(0, 1, 0)):Cross(v22.Unit)

            v17 = CFrame.fromAxisAngle(v25, v22.Magnitude / v24) * v17
        end

        clone.CFrame = CFrame.new(v16) * v17
        n2 += p19

        if not (v23 and n2 >= 0.08) then
            return
        end

        n2 = 0

        local v28 = v16
        local v29 = Vector3.new(0, v24, 0)

        clone2.CFrame = CFrame.new(v28 - v29) * CFrame.Angles(1.5707963267948966, 0, 0)

        for _, v32 in t5 do
            v32:Emit(2)
        end
    end))
    v6:GiveTask(p17.AncestryChanged:Connect(function() -- line: 203
        -- upvalues: p16 (copy), p17 (copy), v6 (copy), v7 (ref), clone (copy), Workspace (copy)
        if p17:IsDescendantOf(Workspace) then
            return nil
        end

        p16:shatterSnowBoulder(clone.Position, p17:GetAttribute("HitEnemy") == true, v7)
        v6:DoCleaning()
    end))
end

function self.shatterSnowBoulder(_, p21, p22, p23) -- line: 211
    -- upvalues: AudioCategory (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
    local clone = ReplicatedStorage.Assets.Effects.SnowExplosion:Clone()

    clone.CFrame = CFrame.new(p21)

    if p23 then
        EffectUtil:colorEffect({
            clone
        }, p23)
    end

    clone.Parent = Workspace
    EffectUtil:playEffects({
        clone
    }, nil, {
        destroyAfterSec = 3
    })
    AudioManager:playAudio(GameSound.SNOWBALL_CRUSH, {
        rollOffMaxDistance = 150,
        position = p21,
        category = AudioCategory.EFFECTS
    })

    if p22 then
        AudioManager:playAudio(GameSound.CARROT_LAUNCHER_IMPACT, {
            rollOffMaxDistance = 150,
            position = p21,
            category = AudioCategory.EFFECTS
        })
    end
end

KnitClient.CreateController(self.new())

return nil
