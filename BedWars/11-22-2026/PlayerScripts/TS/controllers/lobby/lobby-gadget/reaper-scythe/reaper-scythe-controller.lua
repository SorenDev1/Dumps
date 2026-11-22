-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "ReaperScytheController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 23
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 27
    -- upvalues: KnitController (copy), default (copy)
    KnitController.constructor(p1)
    p1.Name = "GrimReaperScytheController"
    p1.reaperScytheRemote = default.Client:Get("ReaperScytheSwing")
    p1.playEffectsRemoteEvent = default.Client:Get("PlayReaperScytheEffects")
end

function self.KnitStart(p2) -- line: 33
    -- upvalues: KnitClient (copy), Maid (copy), Players (copy), ClientSyncEvents (copy), KnitController (copy), AnimationType (copy), ItemType (copy)
    KnitController.KnitStart(p2)
    KnitClient.Controllers.PreloadController:preloadForItemType(ItemType.REAPER_SCYTHE, {
        animations = {
            AnimationType.SCYTHE_SLASH_1,
            AnimationType.SCYTHE_SLASH_2,
            AnimationType.SCYTHE_SLASH_1_FP,
            AnimationType.SCYTHE_SLASH_2_FP,
            AnimationType.SCYTHE_HOLD
        }
    })
    ClientSyncEvents.SwordSwing:connect(function(p3) -- line: 38
        -- upvalues: p2 (copy), ItemType (copy)
        if p3:isCancelled() or p3.swordType ~= ItemType.REAPER_SCYTHE then
            return nil
        end

        p2.reaperScytheRemote:CallServerAsync()
    end)
    p2.playEffectsRemoteEvent:Connect(function(p4) -- line: 44
        -- upvalues: p2 (copy), Maid (copy), Players (copy)
        local v3 = Maid.new()
        local playerIds = p4.playerIds

        local function v4(p5) -- line: 47
            -- upvalues: v3 (copy), p2 (copy), Players (copy)
            local PlayerByUserId = Players:GetPlayerByUserId(p5)

            if PlayerByUserId ~= nil then
                PlayerByUserId = PlayerByUserId.Character
            end

            if PlayerByUserId then
                for v5, v6 in (p2:makeParticleEmitter(PlayerByUserId.UpperTorso)) do
                    local _ = v5 - 1

                    v3:GiveTask(v6)
                end
            end
        end

        for v7, v8 in playerIds do
            v4(v8, v7 - 1, playerIds)
        end

        task.delay(3, function() -- line: 66
            -- upvalues: v3 (copy)
            return v3:DoCleaning()
        end)
    end)
end

function self.makeParticleEmitter(_, p7) -- line: 71
    -- upvalues: make (copy), images (copy)
    local t4 = {
        ColorSequence.new(Color3.fromRGB(107, 223, 255)),
        ColorSequence.new(Color3.fromRGB(112, 237, 138))
    }

    local function v9(p8, p9) -- line: 73
        -- upvalues: p7 (copy), make (copy), images (copy)
        return make("ParticleEmitter", {
            Brightness = 2,
            LightEmission = 1,
            Rate = 8,
            Drag = 4,
            TimeScale = 0.6,
            Name = "ReaperSpec-" .. tostring(p9),
            Color = p8,
            Size = NumberSequence.new(2.6, 0),
            Texture = images.locker.lobby_gadgets.reaper_scythe.reaper_scythe_particle_texture,
            Lifetime = NumberRange.new(0.7, 1),
            Speed = NumberRange.new(2),
            SpreadAngle = Vector2.new(360, 360),
            Shape = Enum.ParticleEmitterShape.Box,
            ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward,
            ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
            Parent = p7
        })
    end

    local v10 = table.create(#t4)

    for v11, v12 in t4 do
        v10[v11] = v9(v12, v11 - 1, t4)
    end

    return v10
end

KnitClient.CreateController(self.new())

return nil
