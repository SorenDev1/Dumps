-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioManager, WatchCollectionTag = out.AudioManager, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, TweenService = services.CollectionService, services.Players, services.ReplicatedStorage, services.TweenService
local Workspace = services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local t1 = {
    tag = "invisible-landmine",
    enemyFadeTransparency = 1,
    friendlyFadeTransparency = 0.6,
    fadeDuration = 0.3,
    revealTransparency = 0,
    revealDuration = 0.25,
    beepVolume = 0.3,
    rollOffMaxDistance = 25,
    beepSound = GameSound.INVISIBLE_LANDMINE_BEEP_LOOP
}
local v1 = TweenInfo.new(t1.fadeDuration, Enum.EasingStyle.Sine, Enum.EasingDirection.In)
local v2 = TweenInfo.new(t1.revealDuration, Enum.EasingStyle.Sine, Enum.EasingDirection.In)
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 39
        return "InvisibleLandmineController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 45
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 49
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "InvisibleLandmineController"
    p1.invisibleLandmineMap = {}
    p1.tweenMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 55
    -- upvalues: AudioManager (copy), WatchCollectionTag (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), KnitController (copy), default2 (copy), GameSound (copy), EffectUtil (copy), t1 (copy)
    KnitController.KnitStart(p2)
    WatchCollectionTag(t1.tag, function(p3) -- line: 57
        -- upvalues: p2 (copy)
        if p2:isClientPrediction(p3) then
            return
        end

        p2:tagLandmineWithTeam(p3)
        p2:hideLandmine(p3)
        p2:handleTouch(p3)
    end)
    default2.Client:OnEvent("LandmineExplode", function(p4) -- line: 64
        -- upvalues: AudioManager (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
        local v5 = Players.LocalPlayer.Character and Players.LocalPlayer.Character == p4.targetEntityInstance

        AudioManager:playAudio(GameSound.INVISIBLE_LANDMINE_EXPLOSION, {
            rollOffMaxDistance = 250,
            position = if v5 then nil else p4.position
        })

        local clone = ReplicatedStorage.Assets.Effects.LandmineExplosion:Clone()

        clone.Parent = Workspace
        clone.CFrame = CFrame.new(p4.position)
        EffectUtil:playEffects({
            clone
        }, nil, {
            destroyAfterSec = 3
        })
    end)
    CollectionService:GetInstanceRemovedSignal(t1.tag):Connect(function(p5) -- line: 77
        -- upvalues: p2 (copy)
        if p2:isClientPrediction(p5) then
            return
        end

        local v6 = p2.invisibleLandmineMap[p5]

        if v6 ~= nil then
            local beepLoopMaid = v6.beepLoopMaid

            if beepLoopMaid ~= nil then
                beepLoopMaid:DoCleaning()
            end
        end

        p2.invisibleLandmineMap[p5] = nil
    end)
end

function self.hideLandmine(p6, p7) -- line: 93
    -- upvalues: default (copy), TweenService (copy), t1 (copy), v1 (copy)
    local v7 = p7:WaitForChild("Landmine", 5)

    if not v7 then
        default.Warn("InvisibleLandmineController: \"Landmine\" did not appear under " .. p7:GetFullName())

        return nil
    end

    local LandmineActive = p7:GetAttribute("LandmineActive")
    local LandmineDetonating = p7:GetAttribute("LandmineDetonating")
    local v8 = p6:isFriendlyLandmine(p7)

    if LandmineActive then
        p6.invisibleLandmineMap[p7] = {
            isActive = LandmineActive,
            isDetonating = LandmineDetonating
        }

        if v8 then
            v7.Transparency = t1.friendlyFadeTransparency
        else
            v7.Transparency = t1.enemyFadeTransparency
        end

        if not LandmineDetonating and not v8 then
            p6:setupBeepAudio(p7)
        end
    else
        local v9 = TweenService:Create(v7, v1, {
            Transparency = if v8 then t1.friendlyFadeTransparency else t1.enemyFadeTransparency
        })
        local connection

        connection = v9.Completed:Connect(function() -- line: 121
            -- upvalues: p6 (copy), p7 (copy), v8 (copy), connection (ref)
            p6.invisibleLandmineMap[p7] = {
                isActive = true,
                isDetonating = false
            }
            p7:SetAttribute("LandmineActive", true)

            if not v8 then
                p6:setupBeepAudio(p7)
            end

            p6.tweenMaid:GiveTask(connection)
            p6.tweenMaid:DoCleaning()
        end)
        v9:Play()
    end
end

function self.revealLandmine(_, p9) -- line: 138
    -- upvalues: default (copy), TweenService (copy), t1 (copy), v2 (copy)
    local v10 = p9:WaitForChild("Landmine", 5)

    if not v10 then
        default.Warn("InvisibleLandmineController: \"Landmine\" did not appear under " .. p9:GetFullName())

        return nil
    end

    TweenService:Create(v10, v2, {
        Transparency = t1.revealTransparency
    }):Play()
end

function self.handleTouch(p10, p11) -- line: 148
    -- upvalues: default2 (copy)
    p11.Touched:Connect(function(p12) -- line: 149
        -- upvalues: p10 (copy), p11 (copy), default2 (copy)
        local v11 = p10.invisibleLandmineMap[p11]
        local v12 = p10:isLandmineOwner(p11, p12)
        local v13 = p10:playerOnLandmineOwnersTeam(p11, p12)
        local v14 = p10:isHumanoid(p12) and not v12 and not v13
        local v15

        if v14 then
            local v16 = if v11 == nil then v11 else v11.isActive

            v15 = v16 and not (if v11 == nil then v11 else v11.isDetonating)
        else
            v15 = v14
        end

        if not v15 then
            return
        end

        local v17 = p10:isLocalPlayer(p12)

        if v11 ~= nil then
            local beepLoopMaid = v11.beepLoopMaid

            if beepLoopMaid ~= nil then
                beepLoopMaid:DoCleaning()
            end
        end

        p10:revealLandmine(p11)
        v11.isDetonating = true

        if v17 then
            p11:SetAttribute("LandmineDetonating", true)
            default2.Client:Get("TriggerInvisibleLandmine"):SendToServer({
                invisibleLandmine = p11
            })
        end
    end)
end

function self.setupBeepAudio(p13, p14) -- line: 192
    -- upvalues: Maid (copy)
    local v18 = p13:startBeepLoop(p14)
    local v19 = Maid.new()

    v19:GiveTask(v18)

    local v20 = p13.invisibleLandmineMap[p14]

    if v20 then
        v20.beepLoopMaid = v19
    end
end

function self.startBeepLoop(_, p16) -- line: 203
    -- upvalues: AudioManager (copy), t1 (copy)
    return (AudioManager:playAudio(t1.beepSound, {
        looped = true,
        position = p16.Position,
        volumeMultiplier = t1.beepVolume,
        rollOffMaxDistance = t1.rollOffMaxDistance
    }))
end

function self.tagLandmineWithTeam(_, p18) -- line: 212
    -- upvalues: Players (copy)
    local PlayerByUserId = Players:GetPlayerByUserId((p18:GetAttribute("PlacedByUserId")))

    if not PlayerByUserId then
        return
    end

    local Team = PlayerByUserId.Team

    if Team ~= nil then
        Team = Team.Name
    end

    p18:SetAttribute("LandmineTeam", Team)
end

function self.isLandmineOwner(_, p20, p21) -- line: 224
    -- upvalues: Players (copy)
    local PlayerFromCharacter = Players:GetPlayerFromCharacter(p21.Parent)
    local PlacedByUserId = p20:GetAttribute("PlacedByUserId")

    if PlayerFromCharacter ~= nil then
        PlayerFromCharacter = PlayerFromCharacter.UserId
    end

    return PlacedByUserId == PlayerFromCharacter
end

function self.playerOnLandmineOwnersTeam(_, p23, p24) -- line: 233
    -- upvalues: Players (copy)
    local PlayerByUserId = Players:GetPlayerByUserId((p23:GetAttribute("PlacedByUserId")))
    local PlayerFromCharacter = Players:GetPlayerFromCharacter(p24.Parent)

    if PlayerByUserId ~= nil then
        PlayerByUserId = PlayerByUserId.Team

        if PlayerByUserId ~= nil then
            PlayerByUserId = PlayerByUserId.Name
        end
    end

    if PlayerFromCharacter ~= nil then
        PlayerFromCharacter = PlayerFromCharacter.Team

        if PlayerFromCharacter ~= nil then
            PlayerFromCharacter = PlayerFromCharacter.Name
        end
    end

    return PlayerByUserId == PlayerFromCharacter
end

function self.isFriendlyLandmine(_, p26) -- line: 253
    -- upvalues: Players (copy)
    local LandmineTeam = p26:GetAttribute("LandmineTeam")
    local Team = Players.LocalPlayer.Team

    if Team ~= nil then
        Team = Team.Name
    end

    return LandmineTeam == Team
end

function self.isLocalPlayer(_, p28) -- line: 261
    -- upvalues: Players (copy)
    return Players.LocalPlayer.Character and p28.Parent == Players.LocalPlayer.Character
end

function self.isHumanoid(_, p30) -- line: 264
    local Parent = p30.Parent

    if Parent ~= nil then
        Parent = Parent:FindFirstChild("Humanoid")
    end

    return Parent ~= nil
end

function self.isClientPrediction(_, p32) -- line: 271
    return p32:GetAttribute("ClientPlaced")
end

KnitClient.CreateController(self.new())

return nil
