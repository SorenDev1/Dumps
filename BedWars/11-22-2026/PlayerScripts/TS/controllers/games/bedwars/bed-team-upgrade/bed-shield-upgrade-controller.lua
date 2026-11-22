-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ExpireList, RandomUtil, AudioManager = out.ExpireList, out.RandomUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local SyncEventPriority = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "sync-event", "out").SyncEventPriority
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, Workspace = services.Players, services.ReplicatedStorage, services.RunService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 24
        return "BedShieldUpgradeController"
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
    -- upvalues: ExpireList (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "BedShieldUpgradeController"
    p1.bedShieldTimer = ExpireList.new()
end

function self.KnitStart(p2) -- line: 39
    -- upvalues: KnitClient2 (copy), SyncEventPriority (copy), ClientSyncEvents (copy), KnitController (copy), default (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    KnitClient2.Controllers.PreloadController:runPreload({
        sounds = {
            GameSound.BED_SHIELD_ACTIVATE,
            GameSound.BED_SHIELD_DEACTIVATE,
            GameSound.BED_SHIELD_IMPACT_1,
            GameSound.BED_SHIELD_IMPACT_2,
            GameSound.BED_SHIELD_IMPACT_3,
            GameSound.BED_SHIELD_IMPACT_4
        }
    })
    default.Client:OnEvent("BedShieldActivated", function(p3) -- line: 44
        -- upvalues: p2 (copy)
        p2:handleBedShieldActivated(p3)
    end)
    default.Client:OnEvent("BedShieldImpacted", function(p4) -- line: 47
        -- upvalues: p2 (copy)
        p2:handleBedShieldImpacted(p4)
    end)
    default.Client:OnEvent("BedShieldDeactivated", function(p5, p6) -- line: 50
        -- upvalues: p2 (copy)
        p2:handleBedShieldDeactivated(p5, p6)
    end)
    ClientSyncEvents.ProjectileHit:setPriority(SyncEventPriority.HIGH):connect(function(p7) -- line: 53
        if p7:isCancelled() then
            return nil
        end

        local hitData = p7.hitData

        if hitData ~= nil then
            hitData = hitData.part

            if hitData ~= nil then
                hitData = hitData:HasTag("ProjectileShield")
            end
        end

        if hitData then
            p7.projectileModel:Destroy()
        end
    end)
end

function self.getLocalBedShieldTimer(p8) -- line: 70
    -- upvalues: KnitClient2 (copy), Players (copy)
    local v3 = KnitClient2.Controllers.TeamController:getPlayerTeam(Players.LocalPlayer)

    if v3 ~= nil then
        v3 = v3.id
    end

    if v3 == nil then
        v3 = ""
    end

    local v4 = p8.bedShieldTimer:get(v3)

    if v4 ~= nil then
        v4 = v4.expiresAt
    end

    return v4
end

function self.handleBedShieldActivated(p9, p10) -- line: 86
    -- upvalues: AudioManager (copy), Players (copy), Workspace (copy), GameSound (copy)
    local v5 = p10.expireTime - Workspace:GetServerTimeNow()

    p9.bedShieldTimer:add(p10.teamId, v5)

    local Character = Players.LocalPlayer.Character

    if not Character then
        return nil
    end

    if (Character:GetPivot().Position - p10.bedPosition).Magnitude < 100 then
        AudioManager:playAudio(GameSound.BED_SHIELD_ACTIVATE, {
            rollOffMaxDistance = 100,
            position = p10.bedPosition
        })
    end
end

function self.handleBedShieldImpacted(_, p12) -- line: 103
    -- upvalues: RandomUtil (copy), AudioManager (copy), KnitClient2 (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), GameSound (copy)
    local Character = Players.LocalPlayer.Character

    if not Character or not ((Character:GetPivot().Position - p12.Position).Magnitude < 100) then
        return nil
    end

    local t4 = {
        GameSound.BED_SHIELD_IMPACT_1,
        GameSound.BED_SHIELD_IMPACT_2,
        GameSound.BED_SHIELD_IMPACT_3,
        GameSound.BED_SHIELD_IMPACT_4
    }

    AudioManager:playAudio(RandomUtil.fromList(unpack(t4)), {
        rollOffMaxDistance = 70,
        volumeMultiplier = 0.8,
        position = p12.Position
    })

    local clone = ReplicatedStorage.Assets.Effects.BedShieldImpact:Clone()

    clone.Parent = Workspace
    clone:PivotTo(p12)

    local Descendants = clone:GetDescendants()

    local function v6(p13) -- line: 126
        if p13:IsA("ParticleEmitter") then
            p13:Emit()
        end
    end

    for v7, v8 in Descendants do
        local _ = v7 - 1

        if v8:IsA("ParticleEmitter") then
            v8:Emit()
        end
    end

    local v9 = false
    local n1 = 0

    while true do
        if v9 then
            n1 += 1
        else
            v9 = true
        end

        if n1 < 3 then
            KnitClient2.Controllers.BlockDebrisController:createDebris(p12.Position, Color3.fromRGB(237, 128, 56), Vector3.new(), {
                burnDebris = true,
                transparency = 0.15,
                burnColors = {
                    Color3.fromRGB(240, 94, 71),
                    Color3.fromRGB(240, 120, 46)
                },
                material = Enum.Material.Neon,
                size = Vector3.new(math.random() * 0.6, math.random() * 0.5, math.random() * 0.9)
            })
            continue
        end

        break
    end

    if not RunService:IsStudio() then
        task.delay(2, function() -- line: 157
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
    end
end

function self.handleBedShieldDeactivated(p14, p15, p16) -- line: 162
    -- upvalues: AudioManager (copy), Players (copy), GameSound (copy)
    p14.bedShieldTimer:remove(p15)

    local Character = Players.LocalPlayer.Character

    if not Character then
        return nil
    end

    if (Character:GetPivot().Position - p16).Magnitude < 100 then
        AudioManager:playAudio(GameSound.BED_SHIELD_DEACTIVATE, {
            rollOffMaxDistance = 100,
            position = p16
        })
    end
end

KnitClient.CreateController(self.new())

return nil
