-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local GameQueryUtil, AudioManager, WatchCollectionTag = out.GameQueryUtil, out.AudioManager, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local MonsterType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "monster", "monster-type").MonsterType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EnemyHealthbar = RuntimeLib.import(script, script.Parent, "enemy-healthbar").EnemyHealthbar
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 23
        return "KingPenguinController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 29
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 33
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "KingPenguinController"
end

function self.KnitStart(p2) -- line: 37
    -- upvalues: GameQueryUtil (copy), AudioManager (copy), WatchCollectionTag (copy), Maid (copy), make (copy), src (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), KnitController (copy), MonsterType (copy), GameSound (copy), EnemyHealthbar (copy)
    KnitController.KnitStart(p2)
    WatchCollectionTag("Monster", function(p3) -- line: 39
        -- upvalues: GameQueryUtil (copy), AudioManager (copy), Maid (copy), make (copy), src (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), MonsterType (copy), GameSound (copy), EnemyHealthbar (copy)
        if p3:GetAttribute("MonsterType") == MonsterType.KING_PENGUIN and p3:IsA("Model") then
            local v3 = Maid.new()
            local v4 = src.mount(src.createElement("BillboardGui", {
                ResetOnSpawn = false,
                ExtentsOffsetWorldSpace = Vector3.new(0, 18, 0),
                MaxDistance = 200,
                Adornee = p3.PrimaryPart,
                Size = UDim2.new(0, 200, 0, 100)
            }, {
                src.createElement(EnemyHealthbar, {
                    health = 1000,
                    maxHealth = 1000
                })
            }), Players.LocalPlayer:FindFirstChildOfClass("PlayerGui"))

            v3:GiveTask(function() -- line: 55
                -- upvalues: v4 (copy), src (copy)
                return src.unmount(v4)
            end)
            v3:GiveTask(p3:GetAttributeChangedSignal("Health"):Connect(function() -- line: 58
                -- upvalues: p3 (copy), v4 (copy), src (copy), EnemyHealthbar (copy)
                local Health = p3:GetAttribute("Health")
                local MaxHealth = p3:GetAttribute("MaxHealth")

                src.update(v4, src.createElement("BillboardGui", {
                    ExtentsOffsetWorldSpace = Vector3.new(0, 18, 0),
                    MaxDistance = 200,
                    Adornee = p3.PrimaryPart,
                    Size = UDim2.new(0, 200, 0, 100)
                }, {
                    src.createElement(EnemyHealthbar, {
                        health = Health,
                        maxHealth = MaxHealth
                    })
                }))
            end))
            v3:GiveTask(p3:GetAttributeChangedSignal("IsSummoning"):Connect(function() -- line: 73
                -- upvalues: p3 (copy), GameQueryUtil (copy), AudioManager (copy), make (copy), ReplicatedStorage (copy), GameSound (copy)
                if p3:GetAttribute("IsSummoning") == true then
                    local clone = ReplicatedStorage.Assets.Effects.KingPenguinCharge:Clone()

                    clone.Anchored = false
                    clone.CanCollide = false
                    clone.CFrame = p3:GetPrimaryPartCFrame()
                    GameQueryUtil:setQueryIgnored(clone, true)
                    clone.Name = "EffectPart"
                    clone.Parent = p3
                    make("WeldConstraint", {
                        Part0 = clone,
                        Part1 = p3.PrimaryPart,
                        Parent = clone
                    })
                else
                    local EffectPart = p3:FindFirstChild("EffectPart")

                    if EffectPart and EffectPart:IsA("BasePart") then
                        EffectPart:Destroy()
                        AudioManager:playAudio(GameSound.KING_PENGUIN_SUMMON, {
                            rollOffMaxDistance = 300,
                            position = p3:GetPrimaryPartCFrame().Position
                        })
                    end
                end
            end))
            v3:GiveTask(p3.AncestryChanged:Connect(function() -- line: 99
                -- upvalues: p3 (copy), v3 (copy), Workspace (copy)
                if not p3:IsDescendantOf(Workspace) then
                    v3:DoCleaning()
                end
            end))
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
