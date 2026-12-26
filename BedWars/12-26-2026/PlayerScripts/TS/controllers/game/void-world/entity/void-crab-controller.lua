-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local AnimatorAdded = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AnimatorAdded
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local CollectionTagAdded = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "collection", "collection-util").CollectionTagAdded
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "VoidCrabController"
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
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "VoidCrabController"
end

function self.KnitStart(p2) -- line: 31
    -- upvalues: default (copy), AnimatorAdded (copy), Linear (copy), Maid (copy), default2 (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy), CollectionTagAdded (copy)
    KnitController.KnitStart(p2)
    CollectionTagAdded("VoidCrab", function(p3) -- line: 33
        -- upvalues: default (copy), AnimatorAdded (copy), Linear (copy), Maid (copy), default2 (copy), AnimationType (copy), GameAnimationUtil (copy)
        local v3 = p3:WaitForChild("LaserTarget", 5)

        if not v3 then
            default.Warn("VoidCrabController: \"LaserTarget\" did not appear under " .. p3:GetFullName())

            return nil
        end

        local v4 = p3:WaitForChild("Humanoid", 5)

        if not v4 then
            default.Warn("VoidCrabController: \"Humanoid\" did not appear under " .. p3:GetFullName())

            return nil
        end

        local v5 = p3:WaitForChild("TargetBeam", 3)

        if not v5 then
            default.Warn("VoidCrabController: \"TargetBeam\" did not appear under " .. p3:GetFullName())

            return nil
        end

        local v6 = p3:WaitForChild("BlastBeam", 3)

        if v6 then
            AnimatorAdded(v4, function(p4) -- line: 54
                -- upvalues: v3 (copy), v5 (copy), v6 (copy), Linear (copy), Maid (copy), default2 (copy), AnimationType (copy), GameAnimationUtil (copy)
                p4.AnimationPlayed:Connect(function(p5) -- line: 55
                    -- upvalues: v3 (copy), v5 (copy), v6 (copy), Linear (copy), Maid (copy), default2 (copy), AnimationType (copy), GameAnimationUtil (copy)
                    local Animation = p5.Animation

                    if Animation ~= nil then
                        Animation = Animation.AnimationId
                    end

                    local v7 = Maid.new()

                    v7:GiveTask(p5.Stopped:Connect(function() -- line: 62
                        -- upvalues: v7 (copy)
                        v7:DoCleaning()
                    end))
                    v7:GiveTask(p5)

                    if Animation ~= GameAnimationUtil:getAssetId(AnimationType.VOID_CRAB_BEAM_ATTACK) then
                        return
                    end

                    v5.Enabled = true

                    local Value = v3.Value

                    if Value ~= nil then
                        Value = Value:FindFirstChild("UpperTorso")

                        if Value ~= nil then
                            Value = Value:FindFirstChild("BodyFrontAttachment")
                        end
                    end

                    v5.Attachment1 = Value
                    v6.Attachment1 = Value
                    v7:GiveTask(v3.Changed:Connect(function() -- line: 81
                        -- upvalues: v3 (copy), v5 (copy), v6 (copy)
                        local Value = v3.Value

                        if Value ~= nil then
                            Value = Value:FindFirstChild("UpperTorso")

                            if Value ~= nil then
                                Value = Value:FindFirstChild("BodyFrontAttachment")
                            end
                        end

                        v5.Attachment1 = Value
                        v6.Attachment1 = Value
                    end))
                    v7:GiveTask(p5:GetMarkerReachedSignal("blast"):Connect(function() -- line: 84
                        -- upvalues: v7 (copy), v5 (copy), v6 (copy), Linear (copy), default2 (copy)
                        v5.Enabled = false
                        v6.Enabled = true

                        local v8 = default2(0.1, Linear, function(p6) -- line: 87
                            -- upvalues: v6 (copy)
                            v6.Width0 = 0.1 + p6 * 0.4
                            v6.Width1 = 0.2 + p6 * 0.6
                        end)

                        v7:GiveTask(function() -- line: 91
                            -- upvalues: v8 (copy)
                            return v8:Cancel()
                        end)
                        task.delay(0.3, function() -- line: 94
                            -- upvalues: v7 (copy), v6 (copy), Linear (copy), default2 (copy)
                            if not v6.Parent then
                                return nil
                            end

                            local v9 = default2(0.05, Linear, function(p7) -- line: 98
                                -- upvalues: v6 (copy)
                                v6.Width0 = 0.5 * (1 - p7)
                                v6.Width1 = 0.8 * (1 - p7)
                            end)

                            v7:GiveTask(function() -- line: 102
                                -- upvalues: v9 (copy)
                                return v9:Cancel()
                            end)
                        end)
                    end))
                end)
            end)

            return
        end

        default.Warn("VoidCrabController: \"BlastBeam\" did not appear under " .. p3:GetFullName())

        return nil
    end)
end

KnitClient.CreateController(self.new())

return nil
