-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players = services.CollectionService, services.Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "BounceController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 24
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 28
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "BounceController"
end

function self.KnitStart(_) -- line: 32
    -- upvalues: AudioCategory (copy), AudioManager (copy), CollectionService (copy), Players (copy), ClientSyncEvents (copy), getItemMeta (copy)
    ClientSyncEvents.GroundTouch:connect(function(p3) -- line: 33
        -- upvalues: AudioCategory (copy), AudioManager (copy), CollectionService (copy), Players (copy), getItemMeta (copy)
        local Character = Players.LocalPlayer.Character
        local v3

        if p3.landingBlock then
            if CollectionService:HasTag(p3.landingBlock, "launch-pad") then
                return nil
            end

            local block = getItemMeta(p3.landingBlock.Name).block

            v3 = if block and block.elasticity and Character.PrimaryPart then block.elasticity else nil
        end

        local v4 = v3 and v3.bounceSound

        if v4 ~= "" and v4 then
            AudioManager:playAudio(v3.bounceSound, {
                volumeMultiplier = math.min(p3.velocity.Y / 113, 1) * 0.8 + 0.2,
                category = AudioCategory.GAMEPLAY
            })
        end

        if v3 ~= nil then
            v3 = v3.elasticityPercent
        end

        if v3 == nil then
            v3 = 0
        end

        local v6 = -(v3 + 0)
        local v7 = p3.velocity.Y * Character.PrimaryPart.AssemblyMass * v6

        if not (v7 > 0) then
            return
        end

        local v8 = Vector3.new(0, v7, 0)

        task.delay(0.1, function() -- line: 66
            -- upvalues: v8 (copy), Players (copy)
            local Character = Players.LocalPlayer.Character

            if Character ~= nil then
                local PrimaryPart = Character.PrimaryPart

                if PrimaryPart ~= nil then
                    PrimaryPart:ApplyImpulse(v8)
                end
            end
        end)
    end)
end

return {
    BounceController = KnitClient.CreateController(self.new())
}
