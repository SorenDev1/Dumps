-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AnimationUtil, AudioManager = out.AudioCategory, out.AnimationUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local SantaUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "santa", "santa-util").SantaUtil
local default3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 22
        return "SantaBombEffectsController"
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
    p1.Name = "SantaBombEffectsController"
end

function self.KnitStart(p2) -- line: 36
    -- upvalues: default (copy), AudioCategory (copy), AnimationUtil (copy), AudioManager (copy), Linear (copy), ReplicatedStorage (copy), Workspace (copy), default2 (copy), KnitController (copy), SantaUtil (copy), default3 (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    default3.Client:WaitFor("SantaStrafeEffect"):andThen(function(p3) -- line: 39
        -- upvalues: default (copy), AudioCategory (copy), AnimationUtil (copy), AudioManager (copy), Linear (copy), ReplicatedStorage (copy), Workspace (copy), default2 (copy), SantaUtil (copy), GameSound (copy)
        return p3:Connect(function(p4) -- line: 40
            -- upvalues: default (copy), AudioCategory (copy), AnimationUtil (copy), AudioManager (copy), Linear (copy), ReplicatedStorage (copy), Workspace (copy), default2 (copy), SantaUtil (copy), GameSound (copy)
            local v3 = ReplicatedStorage.Assets.Misc:WaitForChild("santa", 3)

            if not v3 then
                default.Warn("SantaBombEffectsController: \"santa\" did not appear under " .. ReplicatedStorage.Assets.Misc:GetFullName())

                return nil
            end

            local v4 = v3:WaitForChild("santa_sleigh", 3)

            if not v4 then
                default.Warn("SantaBombEffectsController: \"santa_sleigh\" did not appear under " .. v3:GetFullName())

                return nil
            end

            local clone = v4:Clone()
            local v5 = p4.siege == true

            clone.Parent = Workspace

            local v6 = CFrame.new(p4.originPosition, p4.dropPosition)
            local v7 = clone:WaitForChild("sleigh", 3)

            if v7 then
                local v8 = v6 + (p4.dropPosition - p4.originPosition) * 2
                local t4 = {
                    {
                        sleighDelta = Vector3.new(0, 0, 0),
                        model = v7
                    }
                }

                for _, child in clone:GetChildren() do
                    if child:IsA("Model") and child.Name == "deer" then
                        local t5 = {
                            model = child
                        }

                        t5.sleighDelta = (child:GetPivot():Inverse() * v7:GetPivot()).Position
                        table.insert(t4, t5)
                        AnimationUtil:playAnimation(child:FindFirstChildWhichIsA("AnimationController"):FindFirstChildWhichIsA("Animator"), "rbxassetid://8246523829", {
                            looped = true
                        })
                    end
                end

                AudioManager:playAudio(GameSound.SANTA_BELLS, {
                    rollOffMinDistance = 150,
                    rollOffMaxDistance = 300,
                    position = v6.Position,
                    playbackSpeedMultiplier = v5 and 0.85 or 1,
                    category = AudioCategory.EFFECTS
                })

                local v10 = default2(SantaUtil.DROP_DELAY * 2, Linear, function(p5) -- line: 91
                    -- upvalues: v6 (copy), v8 (copy), t4 (copy)
                    for _, v11 in t4 do
                        local v12 = v6:Lerp(v8, p5) * CFrame.new(v11.sleighDelta * -1)

                        if v11.model.Name == "sleigh" then
                            v12 *= CFrame.Angles(0, -1.5707963267948966, 0)
                        end

                        v11.model:PivotTo(v12)
                    end
                end, 0, 1)

                task.spawn(function() -- line: 104
                    -- upvalues: clone (copy), v10 (copy)
                    v10:Wait()
                    clone:Destroy()
                end)

                return
            end

            default.Warn("SantaBombEffectsController: \"sleigh\" did not appear under " .. clone:GetFullName())
            clone:Destroy()

            return nil
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
