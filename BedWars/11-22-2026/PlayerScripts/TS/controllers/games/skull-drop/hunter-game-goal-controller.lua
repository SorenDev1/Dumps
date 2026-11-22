-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ExpireList, ExpireMap, AudioManager = out.ExpireList, out.ExpireMap, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local t1 = {
    GameSound.SKULL_DROP_SKULL_DEPOSIT_01,
    GameSound.SKULL_DROP_SKULL_DEPOSIT_02,
    GameSound.SKULL_DROP_SKULL_DEPOSIT_03,
    GameSound.SKULL_DROP_SKULL_DEPOSIT_04
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 24
        return "HunterGameGoalController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 30
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 34
    -- upvalues: ExpireList (copy), ExpireMap (copy), GameKnitController (copy), GameType (copy), default2 (copy)
    GameKnitController.constructor(p1, { GameType.SKULL_DROP })
    p1.Name = "HunterGameGoalController"
    p1.attemptHunterGoalDeposit = default2.Client:Get("AttemptHunterGoalDeposit")
    p1.recentDepositAttemptingPlayers = ExpireList.new(1.5)
    p1.depositSoundCooldownDuration = 3
    p1.recentSuccessfulDeposit = ExpireMap.new(p1.depositSoundCooldownDuration)
end

function self.onGameInit(p2) -- line: 42
    -- upvalues: AudioManager (copy), Maid (copy), default2 (copy), t1 (copy)
    default2.Client:Get("HunterGoalUpdateEvent"):Connect(function(p3) -- line: 43
        -- upvalues: p2 (copy), Maid (copy)
        local goalPosition, activeDuration = p3.goalPosition, p3.activeDuration
        local v3 = Maid.new()

        if goalPosition == nil then
            return nil
        end

        local v4 = p2:initGoalIndicator(goalPosition)

        if v4 == nil then
            return nil
        end

        v3:GiveTask(v4)
        task.delay(activeDuration, function() -- line: 55
            -- upvalues: v3 (copy)
            v3:DoCleaning()
        end)
    end)
    default2.Client:Get("SuccessfulHunterGoalDeposit"):Connect(function(p4) -- line: 59
        -- upvalues: p2 (copy), AudioManager (copy), t1 (copy)
        local UserId = p4.player.UserId
        local v5, v6, v7, v8

        if p2.recentSuccessfulDeposit:has(UserId) then
            local v9 = p2.recentSuccessfulDeposit:get(UserId)

            if v9 == nil then
                v9 = 0
            end

            v5 = v9 + 1

            if v5 > 2 and v5 <= 5 then
                v6 = 1
                v8 = 1
                v7 = 0.75
            elseif v5 > 5 and v5 <= 8 then
                v6 = 2
                v8 = 1
                v7 = 0.75
            elseif v5 > 8 and v5 <= 11 then
                v6 = 3
                v8 = 1
                v7 = 0.75
            elseif v5 > 11 then
                v6 = 3
                v8 = 1.2
                v7 = 0.9
            else
                v6 = 0
                v8 = 1
                v7 = 0.75
            end
        else
            v5 = 0
            v6 = 0
            v8 = 1
            v7 = 0.75
        end

        p2.recentSuccessfulDeposit:set(UserId, v5)
        AudioManager:playAudio(t1[v6 + 1], {
            rollOffMaxDistance = 300,
            rollOffMinDistance = 35,
            position = p4.depositPosition,
            volumeMultiplier = v7,
            playbackSpeedMultiplier = v8
        })
    end)
end

function self.KnitStart(p5) -- line: 93
    -- upvalues: GameKnitController (copy)
    GameKnitController.KnitStart(p5)
end

function self.initGoalIndicator(p6, p7) -- line: 96
    -- upvalues: default (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy)
    local clone = ReplicatedStorage.Assets.Misc.GoalIndicator:Clone()

    if clone ~= nil then
        local v10 = clone:WaitForChild("SkullIndicator", 1)

        if v10 then
            local v11 = clone:WaitForChild("GoalCylinder", 1)

            if v11 then
                if v11 ~= nil then
                    v11.Touched:Connect(function(p8) -- line: 114
                        -- upvalues: p6 (copy), Players (copy)
                        local LocalPlayer = Players.LocalPlayer

                        if p6.recentDepositAttemptingPlayers:has(LocalPlayer) then
                            return false
                        end

                        local Character = LocalPlayer.Character

                        if LocalPlayer.Character and p8.Parent == Character then
                            p6.attemptHunterGoalDeposit:SendToServer({
                                player = LocalPlayer
                            })
                            p6.recentDepositAttemptingPlayers:add(LocalPlayer)
                        end
                    end)
                end

                if v10 ~= nil then
                    p6:highlightModel(v10, true)
                end

                clone.Parent = Workspace
                clone:PivotTo(CFrame.new(p7))

                return clone
            end

            default.Warn("Timed out waiting for " .. clone:GetFullName() .. ".GoalCylinder")
        else
            default.Warn("Timed out waiting for " .. clone:GetFullName() .. ".SkullIndicator")
        end

        clone:Destroy()
    end

    return nil
end

function self.highlightModel(_, p10, p11) -- line: 138
    -- upvalues: make (copy)
    local v12 = make("Highlight", {
        FillTransparency = 0.3,
        OutlineTransparency = 0.2,
        Parent = nil,
        FillColor = Color3.fromRGB(0, 237, 255),
        OutlineColor = Color3.fromRGB(0, 237, 255)
    })

    if p11 then
        v12.Parent = p10
        v12.Enabled = true
    else
        v12.Enabled = false
        v12:Destroy()
    end
end

KnitClient.CreateController(self.new())

return nil
