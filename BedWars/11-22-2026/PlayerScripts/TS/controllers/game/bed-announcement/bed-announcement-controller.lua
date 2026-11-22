-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local GameQueryUtil, AudioManager = out.GameQueryUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 20
        return "BedAnnouncementController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 26
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 30
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "BedAnnouncementController"
end

function self.KnitStart(p2) -- line: 34
    -- upvalues: BlockEngine (copy), GameQueryUtil (copy), AudioManager (copy), KnitClient2 (copy), ReplicatedStorage (copy), Workspace (copy), ClientSyncEvents (copy), KnitController (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.AnnouncementBegan:connect(function(p3) -- line: 36
        -- upvalues: BlockEngine (copy), GameQueryUtil (copy), AudioManager (copy), KnitClient2 (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy)
        local metadata, metadata2 = p3.announcement.metadata, p3.announcement.metadata

        if metadata2 ~= nil then
            metadata2 = metadata2.bedPosition
        end

        if metadata2 == nil then
            return
        end

        AudioManager:playAudio(GameSound.BED_BREAK)
        KnitClient2.Controllers.ScreenParticlesController:emitParticlesOnScreen({
            cleanupAfter = 1,
            particleEmitter = { ReplicatedStorage.Assets.Effects.BedBreakParticles }
        })

        local clone = ReplicatedStorage.Assets.Effects.BedBreakWorld:Clone()

        clone.CFrame = CFrame.new(BlockEngine:getWorldPosition(metadata.bedPosition))
        clone.Parent = Workspace
        GameQueryUtil:setQueryIgnored(clone, true)
        clone.CanCollide = false

        for _, descendant in clone:GetDescendants() do
            if descendant:IsA("ParticleEmitter") then
                local EmitCount = descendant:GetAttribute("EmitCount")

                if EmitCount ~= 0 and EmitCount == EmitCount and EmitCount then
                    descendant:Emit(EmitCount)
                end
            end
        end

        task.delay(5, function() -- line: 61
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
