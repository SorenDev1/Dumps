-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BreakBlockDamageType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BreakBlockDamageType
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local MathExtras, RandomUtil, AudioManager = out.MathExtras, out.RandomUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService = services.Players, services.RunService
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local ViewmodelController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "viewmodel", "viewmodel-controller").ViewmodelController
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local SharedSyncEvents = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-sync-events").SharedSyncEvents
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 28
        return "MultiBreakToolController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 34
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 38
    -- upvalues: Maid (copy), HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "MultiBreakToolController"
    p1.localMaid = Maid.new()
    p1.firstPersonDrillMotorPlayerMap = {}
    p1.thirdPersonDrillMotorPlayerMap = {}
    p1.isCheckingForDrillEnd = false
    p1.lastBlockDamageTime = 0
    p1.currentSpinSpeedPlayerMap = {}
    p1.currentSpinSpeedGoalPlayerMap = {}
    p1.currentDrillAudioPlayerMap = {}
    p1.drillSoundPitchMin = 0.1
    p1.drillSoundPitchMax = 1
    p1.drillMaxSpinSpeed = 30
    p1.drillSpinAcceleration = 0.4
    p1.drillSpinEndCooldownCheck = 0.4
    p1.stopSpinningSoundLastPlayedPlayerMap = {}
end

function self.KnitStart(p2) -- line: 56
    -- upvalues: BreakBlockDamageType (copy), MathExtras (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), Players (copy), RunService (copy), ClientSyncEvents (copy), HandKnitController (copy), AnimationType (copy), GameAnimationUtil (copy), InventoryUtil (copy), getItemMeta (copy), ItemType (copy), default (copy), SharedSyncEvents (copy), GameSound (copy)
    HandKnitController.KnitStart(p2)
    KnitClient.Controllers.PreloadController:preloadForItemType(ItemType.MULTI_BREAK_TOOL, {
        sounds = {
            GameSound.MULTI_BREAK_TOOL_DRILL_LOOP,
            GameSound.MULTI_BREAK_TOOL_DRILL_STOP,
            GameSound.MULTI_BREAK_TOOL_STONE_BREAK_1,
            GameSound.MULTI_BREAK_TOOL_STONE_BREAK_2,
            GameSound.MULTI_BREAK_TOOL_STONE_BREAK_3,
            GameSound.MULTI_BREAK_TOOL_STONE_BREAK_4,
            GameSound.MULTI_BREAK_TOOL_WOOD_BREAK_1,
            GameSound.MULTI_BREAK_TOOL_WOOD_BREAK_2,
            GameSound.MULTI_BREAK_TOOL_WOOD_BREAK_3,
            GameSound.MULTI_BREAK_TOOL_WOOD_BREAK_4,
            GameSound.MULTI_BREAK_TOOL_WOOL_BREAK_1,
            GameSound.MULTI_BREAK_TOOL_WOOL_BREAK_2,
            GameSound.MULTI_BREAK_TOOL_WOOL_BREAK_3,
            GameSound.MULTI_BREAK_TOOL_WOOL_BREAK_4
        }
    })
    SharedSyncEvents.BeforeAnimationPlayEvent:connect(function(p3) -- line: 61
        -- upvalues: Players (copy), AnimationType (copy), GameAnimationUtil (copy), InventoryUtil (copy), ItemType (copy)
        local v3 = InventoryUtil.getHandItem(Players.LocalPlayer)

        if v3 ~= nil then
            v3 = v3.itemType
        end

        if v3 == ItemType.MULTI_BREAK_TOOL then
            local t4 = {
                GameAnimationUtil:getAssetId(AnimationType.BREAK_BLOCK),
                GameAnimationUtil:getAssetId(AnimationType.PUNCH),
                GameAnimationUtil:getAssetId(AnimationType.FP_USE_ITEM),
                GameAnimationUtil:getAssetId(AnimationType.FP_WALK)
            }
            local animationAssetId = p3.animationAssetId

            if table.find(t4, animationAssetId) == nil then
                return
            end

            p3:setCancelled(true)
        end

        return nil
    end)
    ClientSyncEvents.DamageBlock:connect(function(_) -- line: 79
        -- upvalues: p2 (copy), Players (copy), InventoryUtil (copy)
        local v4 = InventoryUtil.getHandItem(Players.LocalPlayer)

        if not (v4 and p2:isRelevantItem(v4)) then
            return nil
        end

        p2.lastBlockDamageTime = time()

        if not p2.isCheckingForDrillEnd then
            p2:startDrillSpinLocal()
        end
    end)
    ClientSyncEvents.DamageBlockEffect:connect(function(p5) -- line: 91
        -- upvalues: p2 (copy), BreakBlockDamageType (copy), RandomUtil (copy), AudioManager (copy), InventoryUtil (copy), getItemMeta (copy), GameSound (copy)
        if not p5.fromPlayer then
            return nil
        end

        local v5 = InventoryUtil.getHandItem(p5.fromPlayer)

        if not (v5 and p2:isRelevantItem(v5)) then
            return nil
        end

        local v6 = getItemMeta(p5.blockType)

        if v6 ~= nil then
            v6 = v6.block

            if v6 ~= nil then
                v6 = v6.breakType
            end
        end

        if not v6 then
            return nil
        end

        if v6 == BreakBlockDamageType.STONE then
            p5.audioPlayer = AudioManager:createAudioPlayer(RandomUtil.fromList(unpack({
                GameSound.MULTI_BREAK_TOOL_STONE_BREAK_1,
                GameSound.MULTI_BREAK_TOOL_STONE_BREAK_2,
                GameSound.MULTI_BREAK_TOOL_STONE_BREAK_3,
                GameSound.MULTI_BREAK_TOOL_STONE_BREAK_4
            })))
        elseif v6 == BreakBlockDamageType.WOOD then
            p5.audioPlayer = AudioManager:createAudioPlayer(RandomUtil.fromList(unpack({
                GameSound.MULTI_BREAK_TOOL_WOOD_BREAK_1,
                GameSound.MULTI_BREAK_TOOL_WOOD_BREAK_2,
                GameSound.MULTI_BREAK_TOOL_WOOD_BREAK_3,
                GameSound.MULTI_BREAK_TOOL_WOOD_BREAK_4
            })))
        elseif v6 == BreakBlockDamageType.WOOL then
            p5.audioPlayer = AudioManager:createAudioPlayer(RandomUtil.fromList(unpack({
                GameSound.MULTI_BREAK_TOOL_WOOL_BREAK_1,
                GameSound.MULTI_BREAK_TOOL_WOOL_BREAK_2,
                GameSound.MULTI_BREAK_TOOL_WOOL_BREAK_3,
                GameSound.MULTI_BREAK_TOOL_WOOL_BREAK_4
            })))
        end
    end)
    p2.spinConnection = RunService.PreSimulation:Connect(function(p6) -- line: 126
        -- upvalues: p2 (copy)
        local currentSpinSpeedPlayerMap = p2.currentSpinSpeedPlayerMap

        local function v7(_, p8) -- line: 128
            -- upvalues: p6 (copy), p2 (copy)
            local v8 = p2.firstPersonDrillMotorPlayerMap[p8]
            local v9 = p2.thirdPersonDrillMotorPlayerMap[p8]
            local v10 = p2.currentSpinSpeedPlayerMap[p8]
            local v11, v12

            if v10 == 0 then
                v12 = false
            elseif v10 == v10 and v10 then
                v11 = v10
                v12 = true
            else
                v12 = false
            end

            if not v12 then
                v11 = 0
            end

            if v11 <= 0 then
                return nil
            end

            if v8 then
                v8.C0 *= CFrame.Angles(p6 * -v11, 0, 0)
            end

            if v9 then
                v9.C0 *= CFrame.Angles(p6 * -v11, 0, 0)
            end
        end

        for v13, v14 in currentSpinSpeedPlayerMap do
            v7(v14, v13, currentSpinSpeedPlayerMap)
        end
    end)
    p2.spinSpeedConnection = RunService.Heartbeat:Connect(function() -- line: 164
        -- upvalues: p2 (copy), MathExtras (copy), AudioManager (copy), Players (copy), GameSound (copy)
        local currentSpinSpeedPlayerMap = p2.currentSpinSpeedPlayerMap

        local function v15(p9, p10) -- line: 167
            -- upvalues: p2 (copy), MathExtras (copy), AudioManager (copy), Players (copy), GameSound (copy)
            local v16 = false
            local v17 = false
            local v18 = false
            local v19 = false
            local v20 = false

            if p9 == p2.currentSpinSpeedGoalPlayerMap[p10] then
                v20 = true
            else
                v16 = true
            end

            local v21

            if v16 then
                v21 = math.clamp(p9 + math.clamp(p2.currentSpinSpeedGoalPlayerMap[p10] - p9, -p2.drillSpinAcceleration, p2.drillSpinAcceleration), 0, p2.drillMaxSpinSpeed)

                if p9 <= 0 then
                    v17 = true
                else
                    v18 = true
                end
            end

            v16 = false

            if v17 then
                if v21 > 0 then
                    v16 = true
                else
                    v18 = true
                end
            end

            v17 = false

            if v18 then
                if p9 > 0 then
                    v17 = true
                else
                    v20 = false
                end
            end

            v18 = false

            if v17 then
                if v21 <= 0 then
                    v18 = true
                else
                    v20 = false
                end
            end

            v17 = false

            local v25

            if v18 then
                v25 = p2.currentDrillAudioPlayerMap[p10]

                if v25 then
                    v17 = true
                else
                    v19 = true
                end
            end

            if v17 then
                v19 = true
                v25:Destroy()
            end

            v17 = false

            if v19 then
                v20 = false
                p2.currentDrillAudioPlayerMap[p10] = nil
            end

            v19 = false

            local v26

            if v16 then
                v26 = p2.currentDrillAudioPlayerMap[p10]

                if v26 then
                    v19 = true
                else
                    v17 = true
                end
            end

            v16 = false

            if v19 then
                v17 = true
                v26:Destroy()
            end

            v19 = false

            local AudioManager2, MULTI_BREAK_TOOL_DRILL_LOOP, t8, Character, v27

            if v17 then
                AudioManager2 = AudioManager
                MULTI_BREAK_TOOL_DRILL_LOOP = GameSound.MULTI_BREAK_TOOL_DRILL_LOOP
                t8 = {
                    looped = true
                }
                Character = p10.Character

                if Character ~= nil then
                    v19 = true
                else
                    v27 = Character
                    v16 = true
                end
            end

            v17 = false

            if v19 then
                v27 = Character.PrimaryPart
                v16 = true
            end

            v19 = false

            local Character2, v28

            if v16 then
                t8.parent = v27
                Character2 = p10.Character

                if Character2 ~= nil then
                    v19 = true
                else
                    v28 = Character2
                    v17 = true
                end
            end

            v16 = false

            local PrimaryPart

            if v19 then
                PrimaryPart = Character2.PrimaryPart

                if PrimaryPart ~= nil then
                    v16 = true
                else
                    v28 = PrimaryPart
                    v17 = true
                end
            end

            if v16 then
                v28 = PrimaryPart.Position
                v17 = true
            end

            if v17 then
                t8.position = v28

                local v29 = AudioManager2:playAudioPlayer(MULTI_BREAK_TOOL_DRILL_LOOP, t8)

                v20 = false
                p2.currentDrillAudioPlayerMap[p10] = v29
            end

            if not v20 then
                if p9 ~= v21 then
                    local v30 = p2.currentDrillAudioPlayerMap[p10]

                    if v30 then
                        v30.PlaybackSpeed = MathExtras:lerp(p2.drillSoundPitchMin, p2.drillSoundPitchMax, v21 / p2.drillMaxSpinSpeed)
                    end
                end

                p2.currentSpinSpeedPlayerMap[p10] = v21
            end

            if p2.isCheckingForDrillEnd and p10 == Players.LocalPlayer and time() - p2.lastBlockDamageTime > p2.drillSpinEndCooldownCheck then
                p2:stopDrillSpinLocal()
            end
        end

        for v31, v32 in currentSpinSpeedPlayerMap do
            v15(v32, v31, currentSpinSpeedPlayerMap)
        end
    end)
    default.Client:Get("MultiBreakToolStartSpinningFromServer"):Connect(function(p11) -- line: 250
        -- upvalues: p2 (copy), Players (copy)
        if p11.player == Players.LocalPlayer then
            return nil
        end

        p2.currentSpinSpeedGoalPlayerMap[p11.player] = p2.drillMaxSpinSpeed

        if p2.currentSpinSpeedPlayerMap[p11.player] == nil then
            p2.currentSpinSpeedPlayerMap[p11.player] = 0
        end

        local Character = p11.player.Character

        if not Character then
            return nil
        end

        local thirdPersonDrillMotorPlayerMap = p2.thirdPersonDrillMotorPlayerMap
        local player = p11.player
        local multi_break_tool = Character:FindFirstChild("multi_break_tool")

        if multi_break_tool ~= nil then
            multi_break_tool = multi_break_tool:FindFirstChild("Handle")

            if multi_break_tool ~= nil then
                multi_break_tool = multi_break_tool:FindFirstChild("Drill")

                if multi_break_tool ~= nil then
                    multi_break_tool = multi_break_tool:FindFirstChild("Motor6D")
                end
            end
        end

        thirdPersonDrillMotorPlayerMap[player] = multi_break_tool
    end)
    default.Client:Get("MultiBreakToolStopSpinningFromServer"):Connect(function(p12) -- line: 283
        -- upvalues: p2 (copy), AudioManager (copy), Players (copy), GameSound (copy)
        if p12.player == Players.LocalPlayer then
            return nil
        end

        local Character = p12.player.Character

        if Character ~= nil then
            Character = Character.PrimaryPart
        end

        if not Character then
            return nil
        end

        p2.currentSpinSpeedGoalPlayerMap[p12.player] = 0

        local v33 = p2.stopSpinningSoundLastPlayedPlayerMap[p12.player]
        local v34, v35

        if v33 == 0 then
            v35 = false
        elseif v33 == v33 and v33 then
            v34 = v33
            v35 = true
        else
            v35 = false
        end

        if not v35 then
            v34 = 0
        end

        if time() - v34 > 0.5 then
            AudioManager:playAudio(GameSound.MULTI_BREAK_TOOL_DRILL_STOP, {
                volumeMultiplier = 0.5,
                fadeOutTime = 0.1,
                parent = Character,
                position = Character.Position
            })
            p2.stopSpinningSoundLastPlayedPlayerMap[p12.player] = time()
        end
    end)
end

function self.startDrillSpinLocal(p13) -- line: 319
    -- upvalues: Players (copy), default (copy)
    p13.isCheckingForDrillEnd = true
    default.Client:Get("MultiBreakToolStartSpinningFromClient"):SendToServer()
    p13.currentSpinSpeedGoalPlayerMap[Players.LocalPlayer] = p13.drillMaxSpinSpeed

    if p13.currentSpinSpeedPlayerMap[Players.LocalPlayer] == nil then
        p13.currentSpinSpeedPlayerMap[Players.LocalPlayer] = 0
    end
end

function self.stopDrillSpinLocal(p14) -- line: 334
    -- upvalues: AudioManager (copy), Players (copy), default (copy), GameSound (copy)
    p14.isCheckingForDrillEnd = false

    local MULTI_BREAK_TOOL_DRILL_STOP = GameSound.MULTI_BREAK_TOOL_DRILL_STOP
    local t9 = {
        volumeMultiplier = 0.5,
        fadeOutTime = 0.1
    }
    local Character = Players.LocalPlayer.Character

    t9.parent = if Character ~= nil then Character.PrimaryPart else Character

    local Character2 = Players.LocalPlayer.Character

    if Character2 ~= nil then
        Character2 = Character2.PrimaryPart

        if Character2 ~= nil then
            Character2 = Character2.Position
        end
    end

    t9.position = Character2
    AudioManager:playAudio(MULTI_BREAK_TOOL_DRILL_STOP, t9)
    default.Client:Get("MultiBreakToolStopSpinningFromClient"):SendToServer()
    p14.currentSpinSpeedGoalPlayerMap[Players.LocalPlayer] = 0
end

function self.onEnable(p15, _) -- line: 363
    -- upvalues: Players (copy), ViewmodelController (copy), AnimationType (copy), GameAnimationUtil (copy)
    task.spawn(function() -- line: 365
        -- upvalues: p15 (copy), Players (copy), ViewmodelController (copy)
        local v36 = ViewmodelController:getViewModel()

        if v36 ~= nil then
            v36 = v36:WaitForChild("multi_break_tool", 5)

            if v36 ~= nil then
                v36 = v36:WaitForChild("Handle", 5)

                if v36 ~= nil then
                    v36 = v36:WaitForChild("Drill", 5)

                    if v36 ~= nil then
                        v36 = v36:WaitForChild("Motor6D", 5)
                    end
                end
            end
        end

        if not v36 then
            return nil
        end

        p15.firstPersonDrillMotorPlayerMap[Players.LocalPlayer] = v36
    end)

    local thirdPersonDrillMotorPlayerMap = p15.thirdPersonDrillMotorPlayerMap
    local LocalPlayer = Players.LocalPlayer
    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character:FindFirstChild("multi_break_tool")

        if Character ~= nil then
            Character = Character:FindFirstChild("Handle")

            if Character ~= nil then
                Character = Character:FindFirstChild("Drill")

                if Character ~= nil then
                    Character = Character:FindFirstChild("Motor6D")
                end
            end
        end
    end

    thirdPersonDrillMotorPlayerMap[LocalPlayer] = Character
    p15:setupYield(function() -- line: 405
        -- upvalues: Players (copy), AnimationType (copy), GameAnimationUtil (copy)
        local v37 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.FLAMETHROWER_IDLE, {
            looped = true
        })

        return function() -- line: 409
            -- upvalues: v37 (copy)
            if v37 ~= nil then
                v37:Stop()
            end
        end
    end)
end

function self.onDisable(p17) -- line: 432
    p17.localMaid:DoCleaning()
end

function self.isRelevantItem(_, p19) -- line: 435
    -- upvalues: ItemType (copy)
    return p19.itemType == ItemType.MULTI_BREAK_TOOL
end

KnitClient.CreateController(self.new())

return nil
