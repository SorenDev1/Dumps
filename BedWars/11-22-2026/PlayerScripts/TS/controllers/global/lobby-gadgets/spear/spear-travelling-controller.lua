-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local lib = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "electric-arc", "lib")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, RunService = services.CollectionService, services.RunService
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 22
        return "SpearTravellingController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 28
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 32
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "SpearTravellingController"
    p1.maids = {}
    p1.random = Random.new()
end

function self.KnitStart(p2) -- line: 38
    -- upvalues: AudioManager (copy), lib (copy), Maid (copy), make (copy), CollectionService (copy), RunService (copy), ClientSyncEvents (copy), KnitController (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    CollectionService:GetInstanceAddedSignal("spear-projectile"):Connect(function(p3) -- line: 40
        -- upvalues: p2 (copy), AudioManager (copy), lib (copy), Maid (copy), make (copy), RunService (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.WIZARD_ORB_TRAVEL_LOOP, {
            rollOffMaxDistance = 100,
            parent = p3.PrimaryPart,
            position = p3:GetPrimaryPartCFrame().Position
        })

        local v3 = Maid.new()

        p2.maids[p3] = v3

        local v4 = p2.random:NextInteger(3, 6)
        local v5 = table.create(v4)
        local n1 = 0
        local v6 = false

        while true do
            if v6 then
                n1 += 1
            else
                v6 = true
            end

            if n1 < v4 then
                local v7 = make("Attachment", {
                    Parent = p3.PrimaryPart
                })
                local v8 = make("Attachment", {
                    Parent = p3.PrimaryPart
                })
                local v9 = lib.link(v7, v8, Color3.fromRGB(0, 0, 0), nil, 1)

                v9:SetColor(Color3.fromRGB(97, 157, 236):Lerp(Color3.fromRGB(70, 109, 236), p2.random:NextNumber()))
                table.insert(v5, {
                    goalAttachment = v8,
                    sourceAttachment = v7,
                    seed = p2.random:NextNumber(0, 100),
                    arc = v9
                })
                continue
            end

            break
        end

        v3:GiveTask(function() -- line: 82
            -- upvalues: v5 (copy)
            for _, v10 in v5 do
                v10.arc:Destroy()
                v10.goalAttachment:Destroy()
                v10.sourceAttachment:Destroy()
            end
        end)
        v3:GiveTask(RunService.Heartbeat:Connect(function() -- line: 89
            -- upvalues: p3 (copy), v5 (copy)
            for _, v11 in v5 do
                if p3.PrimaryPart == nil then
                    return nil
                end

                local Position = p3:GetPrimaryPartCFrame().Position
                local _CFrame = CFrame
                local Unit = p3.PrimaryPart.AssemblyLinearVelocity.Unit
                local v12 = _CFrame.lookAt(Position, Position + Unit) * CFrame.new(0, 0, -5)
                local v13 = v12 * CFrame.new(math.noise(time() * 5, 0, v11.seed) * 4, math.noise(time() * 5, 0, -v11.seed) * 4, 10 + math.noise(time() * 5, 0, v11.seed + v11.seed) * 2)

                v11.sourceAttachment.WorldCFrame = v12
                v11.goalAttachment.WorldCFrame = v13
            end
        end))
    end)
    CollectionService:GetInstanceRemovedSignal("spear-projectile"):Connect(function(p4) -- line: 107
        -- upvalues: p2 (copy)
        local v14 = p2.maids[p4]

        if v14 ~= nil then
            v14:DoCleaning()
        end

        p2.maids[p4] = nil
    end)
    ClientSyncEvents.ProjectileLaunched:connect(function(p5) -- line: 115
        -- upvalues: CollectionService (copy)
        if p5.projectileType == "spear" then
            CollectionService:AddTag(p5.projectile, "spear-projectile")
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
