-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, RandomUtil, AudioManager = out.AudioCategory, out.RandomUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 24
        return "ExplodingTankBlockController"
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
    p1.Name = "ExplodingTankBlockController"
    p1.explodingTanks = {}
end

function self.KnitStart(p2) -- line: 39
    -- upvalues: BlockEngine (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), KnitClient2 (copy), Linear (copy), Maid (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), KnitController (copy), default2 (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    KnitClient2.Controllers.PreloadController:runPreload({
        sounds = {
            GameSound.EXPLODING_TANK_BLOCK_ON_FIRE,
            GameSound.EXPLODING_TANK_BLOCK_EXPLODE_1,
            GameSound.EXPLODING_TANK_BLOCK_EXPLODE_2,
            GameSound.EXPLODING_TANK_BLOCK_EXPLODE_3
        }
    })
    default2.Client:Get("ExplodingTankBlock_TimerStarted"):Connect(function(p3, p4, _, p6) -- line: 44
        -- upvalues: p2 (copy), BlockEngine (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), Linear (copy), Maid (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), GameSound (copy)
        local v3 = BlockEngine:getStore():getBlockAt(p4)

        if v3 then
            local BlockUUID = v3:GetAttribute("BlockUUID")

            if BlockUUID ~= "" and BlockUUID and BlockUUID ~= "" then
                if BlockUUID ~= p3 then
                    return nil
                end

                local Position = v3.Position
                local v4 = Maid.new()
                local FireParent

                if v3 ~= nil then
                    FireParent = v3:FindFirstChild("FireParent")

                    if FireParent ~= nil then
                        FireParent = FireParent:FindFirstChild("Fire")
                    end
                else
                    FireParent = v3
                end

                if FireParent then
                    FireParent.Enabled = true
                end

                v4:GiveTask(function() -- line: 72
                    -- upvalues: FireParent (ref)
                    if FireParent then
                        FireParent.Enabled = false
                    end
                end)
                v4:GiveTask((AudioManager:playAudio(GameSound.EXPLODING_TANK_BLOCK_ON_FIRE, {
                    position = v3.Position,
                    parent = v3
                })))
                p2.explodingTanks[BlockUUID] = {
                    isCancelled = false,
                    maid = v4
                }

                local v5 = p6 - Workspace:GetServerTimeNow()
                local Size = v3.Size
                local v6 = Size * 1.25

                default(v5, Linear, function(p7) -- line: 94
                    -- upvalues: v3 (copy), Size (copy), v6 (copy)
                    v3.Size = Size:Lerp(v6, p7)
                end, 0, 1):Play()
                task.spawn(function() -- line: 97
                    -- upvalues: v3 (copy), BlockUUID (copy), Position (copy), v4 (copy), v5 (copy), p2 (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy)
                    if v5 > 0 then
                        task.wait(v5)
                    end

                    v4:DoCleaning()

                    local v7 = p2.explodingTanks[BlockUUID]

                    if v7 ~= nil then
                        v7 = v7.isCancelled
                    end

                    if v7 then
                        return nil
                    end

                    AudioManager:playAudio(RandomUtil.fromList(unpack({
                        GameSound.EXPLODING_TANK_BLOCK_EXPLODE_1,
                        GameSound.EXPLODING_TANK_BLOCK_EXPLODE_2,
                        GameSound.EXPLODING_TANK_BLOCK_EXPLODE_3
                    })), {
                        position = v3.Position,
                        category = AudioCategory.EFFECTS
                    })

                    local clone = ReplicatedStorage.Assets.Effects.ExplodingTankBlockExplosion:Clone()

                    clone.Position = Position
                    clone.Parent = Workspace
                    clone.Explosion:Emit(30)
                    task.delay(5, function() -- line: 122
                        -- upvalues: clone (copy)
                        return clone:Destroy()
                    end)
                end)

                return
            end
        end

        return nil
    end)
    default2.Client:Get("ExplodingTankBlock_TimerCancelled"):Connect(function(p8, p9) -- line: 127
        -- upvalues: p2 (copy), BlockEngine (copy)
        if not BlockEngine:getStore():getBlockAt(p9) then
            return nil
        end

        local v9 = p2.explodingTanks[p8]

        if v9 then
            v9.isCancelled = true
            v9.maid:DoCleaning()
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
