-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local OutQuint = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").OutQuint
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 15
        return "DarkFlurryController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 21
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 25
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "DarkFlurryController"
end

function self.KnitStart(p2) -- line: 29
    -- upvalues: AudioManager (copy), OutQuint (copy), Workspace (copy), default (copy), KnitController (copy), default2 (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    default2.Client:GetNamespace("WarlockBoss"):Get("WarlockDarkFlurry"):Connect(function(p3) -- line: 31
        -- upvalues: AudioManager (copy), OutQuint (copy), Workspace (copy), default (copy), GameSound (copy)
        local bossEntityInstance, targetCFrame, originalCFrame, finishedAt = p3.bossEntityInstance, p3.targetCFrame, p3.originalCFrame, p3.finishedAt
        local numBolts = p3.numBolts

        task.spawn(function() -- line: 37
            -- upvalues: originalCFrame (copy), numBolts (copy), AudioManager (copy), GameSound (copy)
            local n1 = 0
            local v3 = false

            while true do
                if v3 then
                    n1 += 1
                else
                    v3 = true
                end

                if n1 < numBolts then
                    AudioManager:playAudio(GameSound.DARK_BOLT_SHOOT, {
                        rollOffMaxDistance = 300,
                        volumeMultiplier = 9,
                        position = originalCFrame.Position,
                        playbackSpeedMultiplier = 0.1 * (n1 / numBolts) + 1
                    })
                    task.wait(1 / numBolts)
                    continue
                end

                break
            end
        end)
        default(0.5, OutQuint, function(p4) -- line: 61
            -- upvalues: bossEntityInstance (copy)
            bossEntityInstance:PivotTo(p4)
        end, bossEntityInstance:GetPivot(), targetCFrame)

        local v4 = finishedAt - Workspace:GetServerTimeNow()

        task.delay(v4, function() -- line: 65
            -- upvalues: bossEntityInstance (copy), originalCFrame (copy), OutQuint (copy), default (copy)
            default(0.5, OutQuint, function(p5) -- line: 67
                -- upvalues: bossEntityInstance (copy)
                bossEntityInstance:PivotTo(p5)
            end, bossEntityInstance:GetPivot(), originalCFrame)
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
