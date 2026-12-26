-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, GameQueryUtil, AudioManager = out.DeviceUtil, out.GameQueryUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, Workspace = services.CollectionService, services.Players, services.ReplicatedStorage, services.Workspace
local v1 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "interaction", "interaction-registry-controller")
local InteractionCategory, InteractionPriority = v1.InteractionCategory, v1.InteractionPriority
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 26
        return "DrillController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 32
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 36
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "DrillController"
    p1.alarmMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 41
    -- upvalues: default (copy), GameQueryUtil (copy), AudioManager (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), KnitController (copy), default2 (copy), GameSound (copy), Theme (copy)
    KnitController.KnitStart(p2)
    p2:initPrompt()
    default2.Client:Get("DrillPlaced"):Connect(function(p3) -- line: 44
        -- upvalues: CollectionService (copy), Players (copy), Theme (copy)
        local PlacedByUserId = p3.drill:GetAttribute("PlacedByUserId")

        if PlacedByUserId == 0 or PlacedByUserId ~= PlacedByUserId or not PlacedByUserId then
            return nil
        end

        local PlayerByUserId = Players:GetPlayerByUserId(PlacedByUserId)

        if not PlayerByUserId then
            return nil
        end

        local _ = Theme.mcGreen

        if Players.LocalPlayer.Team == PlayerByUserId.Team then
            CollectionService:AddTag(p3.drill, "Friendly_Drill")
        else
            local _ = Theme.mcRed
        end
    end)
    default2.Client:Get("DrillAlarmTriggered"):Connect(function(p4) -- line: 60
        -- upvalues: p2 (copy), default (copy), GameQueryUtil (copy), AudioManager (copy), CollectionService (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy)
        local PrimaryPart = p4.drill.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.Position + Vector3.new(0, 15, 0)
        end

        if PrimaryPart then
            local v4 = ReplicatedStorage:WaitForChild("Assets", 10)

            if v4 then
                local v5 = v4:WaitForChild("Effects", 3)

                if v5 then
                    local v6 = v5:WaitForChild("BedAlarm", 3)

                    if v6 then
                        local clone = v6:Clone()

                        clone:SetAttribute("RotationSpeed", 270)
                        clone:PivotTo(CFrame.new(PrimaryPart))

                        local Descendants = clone:GetDescendants()

                        local function v7(p5) -- line: 90
                            -- upvalues: GameQueryUtil (copy)
                            GameQueryUtil:setQueryIgnored(p5, true)
                        end

                        for v8, v9 in Descendants do
                            local _ = v8 - 1

                            GameQueryUtil:setQueryIgnored(v9, true)
                        end

                        clone.Parent = Workspace
                        CollectionService:AddTag(clone, "RotatingObject")

                        local v10 = AudioManager:playAudio(GameSound.BED_ALARM, {
                            rollOffMaxDistance = 100,
                            looped = true,
                            position = PrimaryPart
                        })

                        p2.alarmMaid:GiveTask(function() -- line: 103
                            -- upvalues: clone (copy)
                            clone:Destroy()
                        end)

                        if v10 then
                            p2.alarmMaid:GiveTask(function() -- line: 107
                                -- upvalues: v10 (copy), AudioManager (copy)
                                AudioManager:tweenAudioVolume(v10, 0, 0.2)
                                task.delay(0.3, function() -- line: 109
                                    -- upvalues: v10 (copy)
                                    v10:Stop()
                                end)
                            end)
                            task.delay(3, function() -- line: 113
                                -- upvalues: p2 (copy)
                                p2.alarmMaid:DoCleaning()
                            end)
                        end

                        return
                    end

                    default.Warn("DrillController: \"BedAlarm\" did not appear under " .. v5:GetFullName())
                else
                    default.Warn("DrillController: \"Effects\" did not appear under " .. v4:GetFullName())
                end
            else
                default.Warn("DrillController: \"Assets\" did not appear under " .. ReplicatedStorage:GetFullName())
            end
        end

        return nil
    end)
end

function self.initPrompt(_) -- line: 119
    -- upvalues: DeviceUtil (copy), KnitClient (copy), InteractionCategory (copy), InteractionPriority (copy), default2 (copy)
    KnitClient.Controllers.InteractionRegistryController:RegisterInteraction({
        interactionLabel = "Extract",
        interactionObjectText = "Extract ore",
        interactionTag = "Friendly_Drill",
        holdDuration = 0.5,
        maxActivationDistance = 5,
        clickablePrompt = DeviceUtil.isMobileControls(),
        priority = InteractionPriority.OTHER,
        category = InteractionCategory.OTHER,
        KeyCode = Enum.KeyCode.R,
        onInteracted = function(_, p8, _) -- onInteracted | line: 130
            -- upvalues: default2 (copy)
            if not p8.PrimaryPart.Position then
                return nil
            end

            default2.Client:Get("ExtractFromDrill"):SendToServer({
                drill = p8
            })
        end
    })
end

KnitClient.CreateController(self.new())

return nil
