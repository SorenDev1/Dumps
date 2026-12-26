-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local SyncEventPriority = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "sync-event", "out").SyncEventPriority
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local NinjaKitUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "ninja", "ninja-kit-util").NinjaKitUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local t1 = {
    GameSound.NINJA_CHAKRAM_HIT_BLOCK_1,
    GameSound.NINJA_CHAKRAM_HIT_BLOCK_2,
    GameSound.NINJA_CHAKRAM_HIT_BLOCK_3
}
local t2 = {
    GameSound.NINJA_CHAKRAM_HIT_PLAYER_1,
    GameSound.NINJA_CHAKRAM_HIT_PLAYER_2,
    GameSound.NINJA_CHAKRAM_HIT_PLAYER_3
}
local t3 = {
    GameSound.NINJA_CHAKRAM_RETURN_1,
    GameSound.NINJA_CHAKRAM_RETURN_2,
    GameSound.NINJA_CHAKRAM_RETURN_3
}
local t4 = {
    GameSound.NINJA_CHAKRAM_THROW_1,
    GameSound.NINJA_CHAKRAM_THROW_2,
    GameSound.NINJA_CHAKRAM_THROW_3
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 24
        return "ChakramController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 30
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 34
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "ChakramController"
    p1.chakramIsLaunched = false
end

function self.KnitStart(p2) -- line: 39
    -- upvalues: AudioManager (copy), KnitClient (copy), SyncEventPriority (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), ClientSyncEvents (copy), KnitController (copy), NinjaKitUtil (copy), default (copy), EffectUtil (copy), t1 (copy), t2 (copy), t3 (copy), t4 (copy)
    KnitController.KnitStart(p2)

    local PreloadController = KnitClient.Controllers.PreloadController
    local t8 = {}
    local t9 = {}
    local v3 = #t9
    local v4 = #t1

    table.move(t1, 1, v4, v3 + 1, t9)

    local v5 = v3 + v4
    local v6 = #t2

    table.move(t2, 1, v6, v5 + 1, t9)

    local v7 = v5 + v6
    local v8 = #t3

    table.move(t3, 1, v8, v7 + 1, t9)

    local v9 = v7 + v8

    table.move(t4, 1, #t4, v9 + 1, t9)
    t8.sounds = t9
    PreloadController:runPreload(t8)
    ClientSyncEvents.ProjectileHit:connect(function(p3) -- line: 59
        -- upvalues: AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), NinjaKitUtil (copy), EffectUtil (copy), t1 (copy)
        if p3:isCancelled() or not NinjaKitUtil:isProjectileTypeChakram(p3.projectileType) or p3.projectileModel:GetAttribute("ChakramHitBlock") then
            return nil
        end

        if not (p3.hitData.part and p3.hitData.part:GetAttribute("Block")) then
            return
        end

        AudioManager:playAudio(t1[math.random(0, #t1 - 1) + 1], {
            position = p3.hitData.hitCFrame.Position
        })

        local clone = ReplicatedStorage.Assets.Effects.ChakramHitWallParticle:Clone()

        clone.Parent = Workspace
        clone:PivotTo(p3.hitData.hitCFrame)
        EffectUtil:playEffects({
            clone
        }, nil)
        task.delay(0.3, function() -- line: 83
            -- upvalues: clone (copy), EffectUtil (copy)
            EffectUtil:disableEffects({
                clone
            })
        end)
        task.delay(1, function() -- line: 86
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
        p3.projectileModel:SetAttribute("ChakramHitBlock", true)
    end)
    ClientSyncEvents.ProjectileLaunched:connect(function(p4) -- line: 95
        -- upvalues: NinjaKitUtil (copy)
        if not NinjaKitUtil:isProjectileTypeChakram(p4.projectileType) then
            return nil
        end

        local PrimaryPart = p4.projectile.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart:FindFirstChild("Trail")
        end

        if PrimaryPart then
            PrimaryPart.Enabled = true
        end
    end)
    ClientSyncEvents.BeginProjectileTargeting:setPriority(SyncEventPriority.HIGHEST):connect(function(p5) -- line: 110
        -- upvalues: p2 (copy), NinjaKitUtil (copy)
        if not NinjaKitUtil:isItemTypeChakram(p5.handItem.itemType) then
            return nil
        end

        if p2.chakramIsLaunched then
            p5:setCancelled(true)

            return nil
        end
    end)
    default.Client:Get("NinjaSetChakramLaunchedState"):Connect(function(p6) -- line: 121
        -- upvalues: p2 (copy), AudioManager (copy), Players (copy), t3 (copy), t4 (copy)
        if p6.player == Players.LocalPlayer then
            p2.chakramIsLaunched = p6.isLaunched
        end

        if p6.isLaunched then
            local Character = p6.player.Character

            if Character ~= nil then
                Character = Character.PrimaryPart
            end

            if Character then
                local v10 = t4[math.random(0, #t4 - 1) + 1]
                local PrimaryPart = p6.player.Character.PrimaryPart

                if PrimaryPart ~= nil then
                    PrimaryPart = PrimaryPart.Position
                end

                AudioManager:playAudio(v10, {
                    position = PrimaryPart
                })
            end
        else
            local Character = p6.player.Character

            if Character ~= nil then
                Character = Character.PrimaryPart
            end

            if Character then
                local v11 = t3[math.random(0, #t3 - 1) + 1]
                local PrimaryPart = p6.player.Character.PrimaryPart

                if PrimaryPart ~= nil then
                    PrimaryPart = PrimaryPart.Position
                end

                AudioManager:playAudio(v11, {
                    position = PrimaryPart
                })
            end
        end

        p2:setVisibilityOfThirdPersonChakram(p6.player, p6.isLaunched)

        if p6.player == Players.LocalPlayer then
            p2:setVisibilityOfFirstPersonChakram(p6.player, p6.isLaunched)
        end
    end)
end

function self.setVisibilityOfThirdPersonChakram(p7, p8, p9) -- line: 170
    local v12 = p7:getChakramChildPart(p8.Character)
    local Handle, v13, v14

    if v12 then
        Handle = v12:FindFirstChild("Handle")

        if Handle then
            v13 = if p9 then 1 else 0
            v14 = false
        else
            v14 = true
        end
    else
        v14 = true
    end

    if v14 then
        return
    end

    Handle.Transparency = v13

    local Spikes = Handle:FindFirstChild("Spikes")

    if Spikes then
        Spikes.Transparency = p9 and 1 or 0
    end

    local Trail = Handle:FindFirstChild("Trail")

    if Trail then
        Trail.Enabled = not p9
    end
end

function self.setVisibilityOfFirstPersonChakram(p10, _, p12) -- line: 189
    -- upvalues: Workspace (copy)
    local CurrentCamera = Workspace.CurrentCamera

    if CurrentCamera ~= nil then
        CurrentCamera = CurrentCamera:FindFirstChild("Viewmodel")
    end

    local Handle, v15, v16

    if CurrentCamera then
        local v17 = p10:getChakramChildPart(CurrentCamera)

        if v17 then
            Handle = v17:FindFirstChild("Handle")

            if Handle then
                v15 = if p12 then 1 else 0
                v16 = false
            else
                v16 = true
            end
        else
            v16 = true
        end
    else
        v16 = true
    end

    if v16 then
        return
    end

    Handle.Transparency = v15

    local Spikes = Handle:FindFirstChild("Spikes")

    if Spikes then
        Spikes.Transparency = p12 and 1 or 0
    end

    local Trail = Handle:FindFirstChild("Trail")

    if Trail then
        Trail.Enabled = not p12
    end
end

function self.getChakramChildPart(_, p14) -- line: 215
    return if p14 then p14:FindFirstChild("ninja_chakram") or p14:FindFirstChild("ninja_chakram_1") or p14:FindFirstChild("ninja_chakram_2") or p14:FindFirstChild("ninja_chakram_3") or p14:FindFirstChild("ninja_chakram_4") else nil
end

KnitClient.CreateController(self.new())

return nil
