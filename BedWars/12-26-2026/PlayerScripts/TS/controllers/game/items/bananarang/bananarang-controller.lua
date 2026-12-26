-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local SyncEventPriority = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "sync-event", "out").SyncEventPriority
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 21
        return "BananarangController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 27
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 31
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "BananarangController"
    p1.tier = 0
    p1.launchCount = 0
    p1.lastLaunchTime = 0
end

function self.KnitStart(p2) -- line: 38
    -- upvalues: AudioManager (copy), SyncEventPriority (copy), Players (copy), ClientSyncEvents (copy), KnitController (copy), KnitClient (copy), AnimationType (copy), GameAnimationUtil (copy), default (copy), GameSound (copy), ItemType (copy), EntityUtil (copy)
    KnitController.KnitStart(p2)
    default.Client:Get("ItemUpgraded"):Connect(function(p3) -- line: 40
        -- upvalues: p2 (copy), ItemType (copy)
        if p3.item ~= ItemType.BANANARANG then
            return nil
        end

        p2.tier = p3.itemTier
    end)
    KnitClient.Controllers.CombatController:onEntityDeath(function(p4) -- line: 47
        -- upvalues: p2 (copy), Players (copy), EntityUtil (copy)
        if EntityUtil:getPlayerFromEntityInstance(p4.entityInstance) == Players.LocalPlayer then
            p2.tier = 0
        end
    end)
    ClientSyncEvents.ProjectileLaunched:setPriority(SyncEventPriority.HIGH):connect(function(p5) -- line: 52
        -- upvalues: p2 (copy), AudioManager (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
        if p5:isCancelled() or not p5.shooter or p5.projectileType ~= "bananarang" then
            return nil
        end

        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p5.shooter)

        if not (if PlayerFromCharacter == nil then PlayerFromCharacter else PlayerFromCharacter.Character) then
            return nil
        end

        if PlayerFromCharacter == Players.LocalPlayer then
            local launchData = p5.launchData

            if launchData ~= nil then
                launchData = launchData.shotId
            end

            local v3, v4

            if launchData == "" then
                v4 = true
            elseif launchData then
                v3 = if p2.tier >= 2 then 2 else 1
                v4 = false
            else
                v4 = true
            end

            if v4 then
                p5.projectile:Destroy()
                p5:setCancelled(true)

                return nil
            end

            if p2.lastLaunchTime + 8 < os.time() then
                p2.launchCount = 0
            end

            if not (p2.launchCount < v3) then
                p5.projectile:Destroy()
                p5:setCancelled(true)

                return nil
            end

            p2.launchCount += 1
            p2.lastLaunchTime = os.time()
        end

        AudioManager:createAudioPlayer(GameSound.BANANARANG_FLYING_LOOP, {
            looping = true,
            volume = 2,
            play = true,
            parent = p5.projectile:FindFirstChildWhichIsA("BasePart")
        })

        if PlayerFromCharacter ~= Players.LocalPlayer then
            return
        end

        local BANANARANG_THROW = GameSound.BANANARANG_THROW
        local PrimaryPart = PlayerFromCharacter.Character.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.Position
        end

        local t4 = {
            position = PrimaryPart
        }

        t4.volumeMultiplier = 0.5
        AudioManager:playAudio(BANANARANG_THROW, t4)
        GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.BOOMERANG_THROW)
    end)
    default.Client:Get("ProjectileReturned"):Connect(function(p6, p7, p8) -- line: 115
        -- upvalues: p2 (copy), Players (copy)
        if p8 == Players.LocalPlayer and p7 == "bananarang" and p6 ~= nil then
            p2.launchCount -= 1
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
