-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager, WatchCollectionTag = out.AudioCategory, out.AudioManager, out.WatchCollectionTag
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local InQuad = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").InQuad
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local FireworkType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "firework", "firework-effect-type").FireworkType
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 26
        return "Dv500kEmoteController"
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
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "Dv500kEmoteController"
end

function self.KnitStart(p2) -- line: 40
    -- upvalues: AudioCategory (copy), AudioManager (copy), WatchCollectionTag (copy), KnitClient (copy), KnitClient2 (copy), InQuad (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), KnitController (copy), FireworkType (copy), ItemType (copy), default2 (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    WatchCollectionTag("DvTrophy", function(p3) -- line: 42
        -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), KnitClient2 (copy), InQuad (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), FireworkType (copy), ItemType (copy), default2 (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.EMERALD_GENERATOR_AURA, {
            volumeMultiplier = 1.4,
            parent = p3,
            category = AudioCategory.COSMETICS
        })

        local v3 = KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
            ObjectText = "DV Trophy",
            ActionText = "Activate",
            HoldDuration = 1,
            RequiresLineOfSight = false,
            Parent = p3
        })

        v3.Triggered:Connect(function(p4) -- line: 55
            -- upvalues: p3 (copy), v3 (copy), AudioCategory (copy), AudioManager (copy), KnitClient (copy), InQuad (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), FireworkType (copy), ItemType (copy), default2 (copy), GameSound (copy)
            if p4 ~= Players.LocalPlayer then
                return nil
            end

            v3.Enabled = false

            local BillboardGui = p3:FindFirstChildWhichIsA("BillboardGui")
            local n1 = 0

            default(1, InQuad, function(p5) -- line: 62
                -- upvalues: BillboardGui (copy), n1 (copy)
                if BillboardGui == nil then
                    return
                end

                for v4, child in (BillboardGui:GetChildren()) do
                    local _ = v4 - 1

                    if child:IsA("TextLabel") then
                        child.TextTransparency = n1 * p5 + (1 - p5) * (1 - n1)
                    end
                end
            end)
            task.spawn(function() -- line: 78
                -- upvalues: p3 (copy), AudioCategory (copy), AudioManager (copy), KnitClient (copy), Maid (copy), ReplicatedStorage (copy), Workspace (copy), FireworkType (copy), ItemType (copy), GameSound (copy)
                local v5 = Maid.new()
                local v6 = true

                task.spawn(function() -- line: 81
                    -- upvalues: v6 (ref), p3 (copy), KnitClient (copy), FireworkType (copy)
                    while true do
                        local v7 = task.wait(0.125)

                        if v7 ~= 0 and v7 == v7 then
                            v7 = v7 and v6
                        end

                        if v7 ~= 0 and v7 == v7 and v7 then
                            local v8 = math.random() * 3.141592653589793 * 2
                            local v9 = 30 + math.random() * 60
                            local v13 = Vector3.new(math.cos(v8) * v9, 20 + math.random() * 25, math.sin(v8) * v9)
                            local v14 = p3.Position + p3.CFrame.LookVector * 100

                            KnitClient.Controllers.FireworkController:playFireworkEffect(v14 + v13, FireworkType.DV)
                            continue
                        end

                        break
                    end
                end)

                local n2 = 0
                local v15 = false

                while true do
                    if v15 then
                        n2 += 1
                    else
                        v15 = true
                    end

                    if n2 < 7 then
                        local n3 = 0
                        local v16 = false

                        while true do
                            if v16 then
                                n3 += 1
                            else
                                v16 = true
                            end

                            if not (n3 < 4) then
                                break
                            end

                            local Items = ReplicatedStorage:FindFirstChild("Items")

                            if Items ~= nil then
                                Items = Items:FindFirstChild(ItemType.EMERALD)

                                if Items ~= nil then
                                    Items = Items:Clone()
                                end
                            end

                            if Items then
                                local Handle = Items:FindFirstChild("Handle")

                                if Handle then
                                    Items.Parent = Workspace
                                    Handle.CFrame = p3.CFrame * CFrame.Angles(0, math.random() * 3.141592653589793 * 2, 0) + Vector3.new(0, 6, 0)

                                    local v17 = math.random() * 3.141592653589793 * 2

                                    Handle.Velocity = Vector3.new(math.cos(v17) * 30, 40 + math.random() * 5, math.sin(v17) * 30)
                                    AudioManager:playAudio(GameSound.NEW_EMERALD_PICKUP, {
                                        volumeMultiplier = 0.25,
                                        position = p3.Position,
                                        playbackSpeedMultiplier = n3 / 6 * 0.04 + 0.98,
                                        category = AudioCategory.COSMETICS
                                    })
                                    v5:GiveTask(Items)
                                end
                            end

                            task.wait(0.125)
                        end

                        task.wait(0.5)
                        v5:DoCleaning()
                        continue
                    end

                    break
                end

                task.wait(1.5)
                v6 = false
            end)
            task.wait(10.5)

            local n4 = 1

            default(1, InQuad, function(p6) -- line: 62
                -- upvalues: BillboardGui (copy), n4 (copy)
                if BillboardGui == nil then
                    return
                end

                for v21, child in (BillboardGui:GetChildren()) do
                    local _ = v21 - 1

                    if child:IsA("TextLabel") then
                        child.TextTransparency = n4 * p6 + (1 - p6) * (1 - n4)
                    end
                end
            end)
            default2.Client:Get("ClaimDv500k"):SendToServer()
            task.delay(3, function() -- line: 163
                -- upvalues: v3 (copy)
                v3.Enabled = true
            end)
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
