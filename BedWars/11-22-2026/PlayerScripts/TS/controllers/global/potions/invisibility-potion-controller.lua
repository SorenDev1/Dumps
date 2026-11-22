-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local GameQueryUtil, AudioManager, WatchCollectionTag = out.GameQueryUtil, out.AudioManager, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, Workspace = services.CollectionService, services.Players, services.ReplicatedStorage, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 27
        return "InvisibilityPotionController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 33
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 37
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "InvisibilityPotionController"
    p1.playerJumpDustMap = {}
    p1.playerJumpMaidMap = {}
    p1.invisibilityMaids = {}
end

function self.KnitStart(p2) -- line: 44
    -- upvalues: AudioManager (copy), WatchCollectionTag (copy), KnitClient (copy), Maid (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), ClientSyncEvents (copy), KnitController (copy), BedwarsKit (copy), default (copy), GameSound (copy), StatusEffectType (copy), EffectUtil (copy), WeldUtil (copy)
    KnitController.KnitStart(p2)
    WatchCollectionTag("entity", function(p3) -- line: 46
        -- upvalues: p2 (copy)
        p3:GetAttributeChangedSignal("Transparency"):Connect(function() -- line: 57
            -- upvalues: p3 (copy), p2 (copy)
            p2:removeInvisibility(p3)

            local Transparency = p3:GetAttribute("Transparency")

            if Transparency ~= nil and Transparency > 0 then
                p2.invisibilityMaids[p3] = p2:setTransparencyOfCharacter(p3, Transparency)
            end
        end)
        p2:removeInvisibility(p3)

        local Transparency = p3:GetAttribute("Transparency")

        if Transparency ~= nil and Transparency > 0 then
            p2.invisibilityMaids[p3] = p2:setTransparencyOfCharacter(p3, Transparency)
        end
    end)
    CollectionService:GetInstanceRemovedSignal("entity"):Connect(function(p4) -- line: 62
        -- upvalues: p2 (copy)
        p2:removeInvisibility(p4)
    end)
    ClientSyncEvents.StatusEffectAdded:connect(function(p5) -- line: 67
        -- upvalues: p2 (copy), AudioManager (copy), KnitClient (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), BedwarsKit (copy), default (copy), GameSound (copy), StatusEffectType (copy), EffectUtil (copy), WeldUtil (copy)
        if p5.statusEffect ~= StatusEffectType.INVISIBILITY then
            return nil
        end

        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p5.entityInstance)

        if not PlayerFromCharacter then
            return nil
        end

        local Character = PlayerFromCharacter.Character

        if Character ~= nil then
            Character = Character:GetPivot().Position
        end

        if not Character then
            return nil
        end

        if KnitClient.Controllers.KitController:isUsingKit(PlayerFromCharacter, BedwarsKit.SMOKE) then
            p2:playSmokePuff(p5.entityInstance)
        else
            local clone = ReplicatedStorage.Assets.Effects.MimicBlockEffect:Clone()

            clone.Parent = Workspace
            clone.Position = Character
            EffectUtil:playEffects({
                clone
            }, nil, {
                destroyAfterSec = 1
            })
            AudioManager:playAudio(GameSound.BLOCK_DISGUISE, {
                volumeMultiplier = 0.5,
                position = Character
            })
        end

        AudioManager:playAudio(GameSound.SMOKE_GRENADE_POP, {
            position = Character
        })

        local Character2 = PlayerFromCharacter.Character

        if not Character2 then
            return nil
        end

        local clone = ReplicatedStorage.Assets.Effects.JumpDust:Clone()

        clone.Parent = Workspace
        clone.CFrame = Character2.RightFoot.CFrame
        clone:FindFirstChild("MeshPart").Orientation = Vector3.new(0, 0, -90)
        WeldUtil:weldParts(clone, Character2.HumanoidRootPart)
        p2.playerJumpDustMap[PlayerFromCharacter] = clone

        if PlayerFromCharacter == Players.LocalPlayer then
            local v4 = Maid.new()

            p2.playerJumpMaidMap[PlayerFromCharacter] = v4
            v4:GiveTask(p5.entityInstance.Humanoid.StateChanged:Connect(function(_, p7) -- line: 115
                -- upvalues: Players (copy), default (copy)
                if p7 == Enum.HumanoidStateType.Jumping then
                    default.Client:Get("InvisiblePotionJumpStarted"):SendToServer({
                        player = Players.LocalPlayer
                    })
                end
            end))
        end

        local BlockKickerBlocks = Workspace:FindFirstChild("BlockKickerBlocks")

        if BlockKickerBlocks == nil then
            return
        end

        local Descendants = BlockKickerBlocks:GetDescendants()

        local function v5(p8) -- line: 127
            -- upvalues: PlayerFromCharacter (copy)
            if p8:GetAttribute("BlockOwner") ~= PlayerFromCharacter.UserId or not p8:IsA("BasePart") then
                return
            end

            p8.Transparency = 1

            local Descendants = p8:GetDescendants()

            local function v6(p9) -- line: 131
                if p9:IsA("Texture") then
                    p9.Transparency = 1
                end
            end

            for v7, v8 in Descendants do
                local _ = v7 - 1

                if v8:IsA("Texture") then
                    v8.Transparency = 1
                end
            end
        end

        for v9, v10 in Descendants do
            v5(v10, v9 - 1, Descendants)
        end
    end)
    ClientSyncEvents.StatusEffectRemoved:connect(function(p10) -- line: 146
        -- upvalues: p2 (copy), AudioManager (copy), KnitClient (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), BedwarsKit (copy), GameSound (copy), StatusEffectType (copy), EffectUtil (copy)
        if p10.statusEffect ~= StatusEffectType.INVISIBILITY then
            return nil
        end

        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p10.entityInstance)

        if not PlayerFromCharacter then
            return nil
        end

        local Character = PlayerFromCharacter.Character

        if Character ~= nil then
            Character = Character:GetPivot().Position
        end

        if not Character then
            return nil
        end

        if KnitClient.Controllers.KitController:isUsingKit(Players.LocalPlayer, BedwarsKit.SMOKE) then
            p2:playSmokePuff(p10.entityInstance)
        else
            local clone = ReplicatedStorage.Assets.Effects.MimicBlockEffect:Clone()

            clone.Parent = Workspace
            clone.Position = Character
            EffectUtil:playEffects({
                clone
            }, nil, {
                destroyAfterSec = 1
            })
            AudioManager:playAudio(GameSound.BLOCK_DISGUISE, {
                volumeMultiplier = 0.5,
                position = Character
            })
        end

        local v11 = p2.playerJumpDustMap[PlayerFromCharacter]

        if v11 ~= nil then
            v11:Destroy()
        end

        local v12 = p2.playerJumpMaidMap[PlayerFromCharacter]

        if v12 ~= nil then
            v12:DoCleaning()
        end

        local BlockKickerBlocks = Workspace:FindFirstChild("BlockKickerBlocks")

        if BlockKickerBlocks == nil then
            return
        end

        local Descendants = BlockKickerBlocks:GetDescendants()

        local function v13(p11) -- line: 188
            -- upvalues: PlayerFromCharacter (copy)
            if p11:GetAttribute("BlockOwner") ~= PlayerFromCharacter.UserId or not p11:IsA("BasePart") then
                return
            end

            p11.Transparency = 0

            local Descendants = p11:GetDescendants()

            local function v14(p12) -- line: 192
                if p12:IsA("Texture") then
                    p12.Transparency = 0
                end
            end

            for v15, v16 in Descendants do
                local _ = v15 - 1

                if v16:IsA("Texture") then
                    v16.Transparency = 0
                end
            end
        end

        for v17, v18 in Descendants do
            v13(v18, v17 - 1, Descendants)
        end
    end)
    default.Client:OnEvent("InvisiblePotionJumpServerValidation", function(p13) -- line: 207
        -- upvalues: p2 (copy)
        p2:playJumpParticle(p13.player)
    end)
end

function self.playJumpParticle(p14, p15) -- line: 211
    local v19 = p14.playerJumpDustMap[p15]

    if v19 == nil then
        return nil
    end

    for _, descendant in v19:GetDescendants() do
        if descendant:IsA("ParticleEmitter") then
            descendant.Enabled = true
            task.delay(0.03, function() -- line: 221
                -- upvalues: descendant (copy)
                descendant.Enabled = false
            end)
        end
    end
end

function self.removeInvisibility(p16, p17) -- line: 227
    local v20 = p16.invisibilityMaids[p17]

    if v20 ~= nil then
        v20:DoCleaning()
    end

    p16.invisibilityMaids[p17] = nil
end

function self.setTransparencyOfCharacter(_, p19, p20) -- line: 238
    -- upvalues: KnitClient (copy), Maid (copy)
    local v21 = Maid.new()
    local t4 = {}
    local t5 = {}

    local function setTransparencyOfInstance(p21) -- line: 242
        -- upvalues: p19 (copy), p20 (copy), t4 (copy), t5 (copy)
        if not p21:IsA("BasePart") and (not p21:IsA("Decal") or p21:IsA("Texture")) then
            if p21:IsA("Beam") or p21:IsA("ParticleEmitter") or p21:IsA("Trail") then
                t5[p21] = {
                    effectTransparency = p21.Transparency,
                    enabled = p21.Enabled
                }
                p21.Enabled = false
                p21.Transparency = NumberSequence.new(1)
            end
        elseif p21 == p19.PrimaryPart then
            if p21:IsA("Beam") or p21:IsA("ParticleEmitter") or p21:IsA("Trail") then
                t5[p21] = {
                    effectTransparency = p21.Transparency,
                    enabled = p21.Enabled
                }
                p21.Enabled = false
                p21.Transparency = NumberSequence.new(1)
            end
        else
            t4[p21] = p21.Transparency
            p21.Transparency = p20
        end
    end

    for _, descendant in p19:GetDescendants() do
        setTransparencyOfInstance(descendant)
    end

    v21:GiveTask(p19.DescendantAdded:Connect(function(p22) -- line: 262
        -- upvalues: setTransparencyOfInstance (copy)
        setTransparencyOfInstance(p22)
    end))
    v21:GiveTask(function() -- line: 265
        -- upvalues: t4 (copy), t5 (copy), KnitClient (copy)
        for v22, v23 in t4 do
            v22.Transparency = v23
        end

        for v24, v25 in t5 do
            if KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective() ~= 0 or not v24:HasTag("FirstPersonHidden") then
                v24.Enabled = v25.enabled
                v24.Transparency = v25.effectTransparency
            end
        end
    end)

    return v21
end

function self.playSmokePuff(_, p24) -- line: 280
    -- upvalues: GameQueryUtil (copy), make (copy), ReplicatedStorage (copy), Workspace (copy), EffectUtil (copy)
    local clone = ReplicatedStorage.Assets.Effects.SmokePuff:Clone()
    local PrimaryPart = p24.PrimaryPart

    if PrimaryPart ~= nil then
        PrimaryPart = PrimaryPart.CFrame
    end

    local v26 = make("Part", {
        CFrame = PrimaryPart,
        Anchored = true,
        CanQuery = false,
        CanCollide = false,
        Transparency = 1,
        Parent = Workspace
    })

    GameQueryUtil:setQueryIgnored(v26, true)
    clone.Parent = v26
    EffectUtil:playEffects({
        clone
    }, p24)
    task.delay(5, function() -- line: 298
        -- upvalues: v26 (copy)
        v26:Destroy()
    end)
end

KnitClient.CreateController(self.new())

return nil
