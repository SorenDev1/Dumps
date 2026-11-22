-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, GameQueryUtil, AudioManager = out.DeviceUtil, out.GameQueryUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, RunService, Workspace = services.CollectionService, services.Players, services.RunService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local CollectionTagAdded = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "collection", "collection-util").CollectionTagAdded
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local MathUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "math-util").MathUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 28
        return "ZiplineController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 34
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 38
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "ZiplineController"
    p1.mountPending = false
end

function self.KnitStart(p2) -- line: 43
    -- upvalues: BlockEngine (copy), DeviceUtil (copy), GameQueryUtil (copy), AudioManager (copy), KnitClient2 (copy), Maid (copy), CollectionService (copy), Players (copy), RunService (copy), Workspace (copy), ClientSyncEvents (copy), CollectionTagAdded (copy), default (copy), GameSound (copy), MathUtil (copy)
    CollectionTagAdded("zipline", function(p3) -- line: 44
        -- upvalues: p2 (copy), BlockEngine (copy), DeviceUtil (copy), GameQueryUtil (copy), KnitClient2 (copy), Maid (copy), Players (copy), RunService (copy), Workspace (copy), ClientSyncEvents (copy), default (copy), MathUtil (copy)
        if p3:GetAttribute("ZiplineDepart") == false then
            return nil
        end

        KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
            HoldDuration = 0,
            ActionText = "Zipline",
            RequiresLineOfSight = false,
            MaxActivationDistance = 10,
            ClickablePrompt = DeviceUtil.isMobileControls(),
            Parent = p3
        }).Triggered:Connect(function(p4) -- line: 56
            -- upvalues: p3 (copy), p2 (copy), BlockEngine (copy), GameQueryUtil (copy), KnitClient2 (copy), Maid (copy), Players (copy), RunService (copy), Workspace (copy), ClientSyncEvents (copy), default (copy), MathUtil (copy)
            if p4 ~= Players.LocalPlayer then
                return
            end

            if p2.mountPending or p2.activeZiplineMaid or ClientSyncEvents.ZiplineMount:fire():isCancelled() then
                return nil
            end

            local Teleporting = p4:GetAttribute("Teleporting")

            if Teleporting ~= 0 and Teleporting == Teleporting and Teleporting ~= "" and Teleporting then
                return nil
            end

            local ElektraDashing = p4:GetAttribute("ElektraDashing")

            if ElektraDashing ~= 0 and ElektraDashing == ElektraDashing and ElektraDashing ~= "" and ElektraDashing then
                return nil
            end

            local AgniRocket = p4:GetAttribute("AgniRocket")

            if AgniRocket ~= 0 and AgniRocket == AgniRocket and AgniRocket ~= "" and AgniRocket then
                return nil
            end

            local Character, Character2 = p4.Character, p4.Character

            if Character2 ~= nil then
                Character2 = Character2:FindFirstChild("Humanoid")
            end

            if Character and Character2 then
                local ZiplineDestination = p3:FindFirstChild("ZiplineDestination")

                if ZiplineDestination ~= nil then
                    ZiplineDestination = ZiplineDestination.Value
                end

                if ZiplineDestination then
                    p2.mountPending = true

                    local function v3() -- line: 91
                        -- upvalues: Character (copy), p3 (copy), BlockEngine (copy), default (copy)
                        return default.Client:Get("MountZipline"):CallServer({
                            ziplineBasePosition = BlockEngine:getBlockPosition(p3.Position),
                            character = Character
                        })
                    end

                    local ok, result = pcall(v3)

                    p2.mountPending = false

                    if not ok then
                        warn("[Zipline] Failed to mount: " .. tostring(result))

                        return nil
                    end

                    if result then
                        if p4.Character ~= Character
                            or not Character.PrimaryPart
                            or Character2.Health <= 0
                            or not result:IsDescendantOf(Workspace)
                            or not p3:IsDescendantOf(Workspace)
                            or not ZiplineDestination:IsDescendantOf(Workspace) then
                            if Character2.SeatPart == result then
                                Character2.Sit = false
                            end

                            return nil
                        end

                        local Position = p3.Position
                        local ZiplineDestinationPosition = ZiplineDestination.Position
                        local v4 = MathUtil.getUnitVector3(ZiplineDestinationPosition - Position)

                        if not v4 then
                            if Character2.SeatPart == result then
                                Character2.Sit = false
                            end

                            return nil
                        end

                        local v6 = CFrame.lookAt(Position, ZiplineDestinationPosition, if math.abs(v4.Y) > 0.999 then Vector3.new(1, 0, 0) else Vector3.new(0, 1, 0))
                        local activeAirJump = p2.activeAirJump

                        if activeAirJump ~= nil then
                            activeAirJump.Destroy()
                        end

                        p2.activeAirJump = nil

                        local v7 = Maid.new()

                        p2.activeZiplineMaid = v7
                        v7:GiveTask(function() -- line: 126
                            -- upvalues: v7 (copy), p2 (copy)
                            if p2.activeZiplineMaid == v7 then
                                p2.activeZiplineMaid = nil
                            end
                        end)

                        local CameraMaxZoomDistance, CameraMinZoomDistance = Players.LocalPlayer.CameraMaxZoomDistance, Players.LocalPlayer.CameraMinZoomDistance

                        Players.LocalPlayer.CameraMaxZoomDistance = 20
                        Players.LocalPlayer.CameraMinZoomDistance = 20
                        v7:GiveTask(function() -- line: 135
                            -- upvalues: CameraMaxZoomDistance (copy), CameraMinZoomDistance (copy), Players (copy), Workspace (copy)
                            Players.LocalPlayer.CameraMinZoomDistance = CameraMinZoomDistance
                            Players.LocalPlayer.CameraMaxZoomDistance = CameraMaxZoomDistance

                            local CurrentCamera = Workspace.CurrentCamera
                            local Character = Players.LocalPlayer.Character

                            if Character ~= nil then
                                Character = Character:FindFirstChildOfClass("Humanoid")
                            end

                            if CurrentCamera and Character then
                                CurrentCamera.CameraSubject = Character
                            end
                        end)

                        local v8 = true

                        v7:GiveTask(Character2.Jumping:Connect(function() -- line: 149
                            -- upvalues: v7 (copy), v8 (ref)
                            v8 = false
                            v7:DoCleaning()
                        end))

                        local v10 = KnitClient2.Controllers.JumpHeightController:getJumpModifier():addModifier({
                            airJumps = 1,
                            deleteWhenLanded = true
                        })

                        p2.activeAirJump = v10
                        v7:GiveTask(function() -- line: 158
                            -- upvalues: v10 (copy), p2 (copy)
                            task.delay(3, function() -- line: 159
                                -- upvalues: v10 (copy), p2 (copy)
                                if p2.activeAirJump == v10 then
                                    v10.Destroy()
                                    p2.activeAirJump = nil
                                end
                            end)
                        end)

                        local Character3 = Character2

                        v7:GiveTask(function() -- line: 166
                            -- upvalues: result (copy), v8 (ref), Character3 (copy)
                            if not v8 or Character3.SeatPart ~= result then
                                return nil
                            end

                            Character3.Sit = false
                        end)
                        result.CFrame = v6

                        local Magnitude = (Position - ZiplineDestinationPosition).Magnitude
                        local v11 = tick()

                        RunService:BindToRenderStep("zipline", Enum.RenderPriority.Character.Value, function(_) -- line: 176
                            -- upvalues: p4 (copy), Character (copy), result (copy), ZiplineDestinationPosition (copy), v4 (copy), v7 (copy), Character3 (copy), Magnitude (ref), v11 (copy), p3 (copy), GameQueryUtil (copy), Workspace (copy), MathUtil (copy)
                            local v12

                            if p4.Character == Character then
                                v12 = not Character.PrimaryPart

                                if not v12 then
                                    v12 = Character3.Health <= 0 or not result:IsDescendantOf(Workspace) or not MathUtil.isFiniteVector3(result.Position) or not MathUtil.isFiniteVector3(Character.PrimaryPart.Position)
                                end
                            else
                                v12 = true
                            end

                            if not v12 then
                                v12 = (ZiplineDestinationPosition - result.Position):Dot(v4) <= 1
                            end

                            if not v12 then
                                result.AssemblyLinearVelocity = v4 * 40

                                local function v13(p6) -- line: 187
                                    -- upvalues: Character (copy), result (copy), p3 (copy), GameQueryUtil (copy), Workspace (copy)
                                    return not p6:IsDescendantOf(result) and not p6:IsDescendantOf(Character) and not p6:IsDescendantOf(p3) and not p6:IsDescendantOf(Workspace.CurrentCamera) and not GameQueryUtil:isQueryIgnored(p6) and (p6.Position - p3.Position).Magnitude > 5
                                end

                                for _, v14 in result:GetTouchingParts() do
                                    if v13(v14) and tick() - v11 > 1 then
                                        v7:DoCleaning()

                                        return nil
                                    end
                                end

                                if Character.PrimaryPart then
                                    for _, v15 in Character.PrimaryPart:GetTouchingParts() do
                                        if v13(v15) and tick() - v11 > 1 then
                                            v7:DoCleaning()

                                            return nil
                                        end
                                    end
                                end

                                local Magnitude2 = (result.Position - ZiplineDestinationPosition).Magnitude

                                if not (Magnitude < Magnitude2 and tick() - v11 > 1.5) then
                                    Magnitude = Magnitude2

                                    if math.abs(result.RotVelocity.Y) > 1 then
                                        v7:DoCleaning()

                                        return nil
                                    end

                                    return
                                end
                            end

                            v7:DoCleaning()

                            return nil
                        end)
                        v7:GiveTask(function() -- line: 227
                            -- upvalues: RunService (copy)
                            RunService:UnbindFromRenderStep("zipline")
                        end)
                        v7:GiveTask(ZiplineDestination.AncestryChanged:Connect(function(_, p8) -- line: 241
                            -- upvalues: v7 (copy)
                            if p8 == nil then
                                v7:DoCleaning()
                            end
                        end))
                        v7:GiveTask(p3.AncestryChanged:Connect(function(_, p10) -- line: 246
                            -- upvalues: v7 (copy)
                            if p10 == nil then
                                v7:DoCleaning()
                            end
                        end))
                        v7:GiveTask(result.AncestryChanged:Connect(function(_, p12) -- line: 251
                            -- upvalues: v7 (copy)
                            if p12 == nil then
                                v7:DoCleaning()
                            end
                        end))
                        v7:GiveTask(Character2.Seated:Connect(function(p13, p14) -- line: 256
                            -- upvalues: result (copy), v7 (copy)
                            if not p13 or p14 ~= result then
                                v7:DoCleaning()
                            end
                        end))
                        v7:GiveTask(Character2.Died:Connect(function() -- line: 261
                            -- upvalues: v7 (copy)
                            return v7:DoCleaning()
                        end))
                        v7:GiveTask(p4.CharacterRemoving:Connect(function(p15) -- line: 264
                            -- upvalues: Character (copy), v7 (copy)
                            if p15 == Character then
                                v7:DoCleaning()
                            end
                        end))
                    end
                end
            end
        end)
    end)
    CollectionTagAdded("zipline-attached", function(p16) -- line: 275
        -- upvalues: AudioManager (copy), Maid (copy), CollectionService (copy), Players (copy), GameSound (copy)
        local v16 = Players.LocalPlayer.Character == p16

        AudioManager:playAudio(GameSound.ZIPLINE_LATCH, {
            position = if v16 then nil else p16:GetPrimaryPartCFrame().Position
        })

        local v17 = Maid.new()

        if p16.PrimaryPart then
            local v18 = AudioManager:playAudio(GameSound.ZIPLINE_TRAVEL, {
                looped = true,
                position = if v16 then nil else p16:GetPrimaryPartCFrame().Position,
                parent = p16.PrimaryPart
            })

            if v18 then
                v17:GiveTask(function() -- line: 288
                    -- upvalues: v18 (copy)
                    v18:Stop()
                end)
            end
        end

        v17:GiveTask(CollectionService:GetInstanceRemovedSignal("zipline-attached"):Connect(function(p17) -- line: 293
            -- upvalues: p16 (copy), v16 (copy), v17 (copy), AudioManager (copy), GameSound (copy)
            if p17 ~= p16 then
                return
            end

            AudioManager:playAudio(GameSound.ZIPLINE_UNLATCH, {
                position = if v16 then nil else p16:GetPrimaryPartCFrame().Position
            })
            v17:DoCleaning()
        end))
        v17:GiveTask(p16.AncestryChanged:Connect(function(_, p19) -- line: 301
            -- upvalues: v17 (copy)
            if p19 == nil then
                v17:DoCleaning()
            end
        end))
    end)
end

return {
    ZiplineController = KnitClient.CreateController(self.new())
}
