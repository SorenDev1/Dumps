-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioManager, ColorUtil, WatchCollectionTag = out.AudioManager, out.ColorUtil, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, RunService = services.CollectionService, services.Players, services.ReplicatedStorage, services.RunService
local Workspace = services.Workspace
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local MapKnitController = RuntimeLib.import(script, script.Parent.Parent, "bedwars", "maps", "map-knit-controller").MapKnitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 23
        return "HalloweenPlatformController"
    end,
    __index = MapKnitController
})

self.__index = self

function self.new(...) -- line: 29
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 33
    -- upvalues: MapKnitController (copy)
    MapKnitController.constructor(p1, { "Halloween-Map-2025" })
    p1.Name = "HalloweenPlatformController"
    p1.isOnPlatform = false
    p1.hasSpeedException = false
end

function self.KnitStart(p2) -- line: 39
    -- upvalues: MapKnitController (copy)
    MapKnitController.KnitStart(p2)
end

function self.onMapInit(_) -- line: 42
end

function self.onMatchStart(p4) -- line: 44
    -- upvalues: AudioManager (copy), ColorUtil (copy), WatchCollectionTag (copy), make (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), BLOCK_SIZE (copy), default (copy), GameSound (copy)
    RunService.Heartbeat:Connect(function() -- line: 45
        -- upvalues: p4 (copy), CollectionService (copy), Players (copy), Workspace (copy), BLOCK_SIZE (copy), default (copy)
        local Character = Players.LocalPlayer.Character

        if not (Character and Character.PrimaryPart) then
            return nil
        end

        local PrimaryPart = Character.PrimaryPart
        local v3 = RaycastParams.new()

        v3.FilterType = Enum.RaycastFilterType.Exclude
        v3.FilterDescendantsInstances = { Character }

        local v5 = Workspace:Raycast(PrimaryPart.CFrame.Position, Vector3.new(0, -BLOCK_SIZE * 5, 0), v3)

        if v5 ~= nil then
            v5 = v5.Instance
        end

        if v5 and CollectionService:HasTag(v5, "moving-platform") then
            if p4.lastPlatformCFrame == nil then
                p4.lastPlatformCFrame = v5.CFrame
                p4.isOnPlatform = true

                if not p4.hasSpeedException and default.Client:Get("RequestPlatformSpeedException"):CallServer() then
                    p4.hasSpeedException = true
                end
            end

            local CFrame = v5.CFrame
            local PrimaryPartPosition = PrimaryPart.Position
            local Position, Size = v5.Position, v5.Size
            local v7 = math.abs(PrimaryPartPosition.X - Position.X)
            local v9 = math.abs(PrimaryPartPosition.Z - Position.Z)

            if v7 <= Size.X / 2 and v9 <= Size.Z / 2 and PrimaryPartPosition.Y > Position.Y + Size.Y / 2 then
                if p4.lastPlatformCFrame then
                    PrimaryPart.CFrame = CFrame * p4.lastPlatformCFrame:Inverse() * PrimaryPart.CFrame
                end

                p4.lastPlatformCFrame = v5.CFrame
            else
                local v10 = PrimaryPartPosition - Position
                local v11 = Vector3.new(v10.X, 0, v10.Z)

                if v11.Magnitude > 0 then
                    local v12 = Position + v11.Unit * (Size.X / 2 + 2)
                    local v13 = Vector3.new(v12.X, PrimaryPartPosition.Y, v12.Z)
                    local AssemblyLinearVelocity = PrimaryPart.AssemblyLinearVelocity
                    local v14 = (v13 - PrimaryPartPosition) * 10

                    PrimaryPart.AssemblyLinearVelocity = Vector3.new(v14.X, AssemblyLinearVelocity.Y, v14.Z)
                end

                p4.lastPlatformCFrame = nil
                p4.isOnPlatform = false
                p4.hasSpeedException = false
            end
        else
            if not p4.isOnPlatform then
                return
            end

            p4.lastPlatformCFrame = nil
            p4.isOnPlatform = false
            p4.hasSpeedException = false
        end
    end)
    WatchCollectionTag("moving-platform", function(p5) -- line: 114
        -- upvalues: AudioManager (copy), ColorUtil (copy), make (copy), ReplicatedStorage (copy), BLOCK_SIZE (copy), GameSound (copy)
        p5.Color = Color3.fromRGB(70, 255, 187)
        p5.Transparency = 0.5
        p5.Material = Enum.Material.Neon
        ReplicatedStorage.Assets.Effects.VoidSmokeParticle:Clone().Parent = p5
        make("PointLight", {
            Range = 16,
            Parent = p5,
            Color = ColorUtil.WHITE
        })
        AudioManager:createAudioPlayer(GameSound.GHOST_ORB_ACTIVE_LOOPED, {
            volume = 0.4,
            looping = true,
            play = true,
            parent = p5,
            rollOffMaxDistance = BLOCK_SIZE * 10
        })
    end)
end

KnitClient.CreateController(self.new())

return nil
