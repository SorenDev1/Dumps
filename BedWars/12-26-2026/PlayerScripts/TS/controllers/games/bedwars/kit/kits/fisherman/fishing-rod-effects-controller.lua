-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager, ConstantManager, GameQueryUtil = out.AudioCategory, out.AudioManager, out.ConstantManager, out.GameQueryUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, TweenService = services.Players, services.ReplicatedStorage, services.RunService, services.TweenService
local Workspace = services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local bindFirstPersonAttachment = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "global", "viewmodel", "first-person-attachment").bindFirstPersonAttachment
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local ItemUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-util").ItemUtil
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local v1 = ConstantManager.registerConstants(script, {
    C0 = -5,
    C1 = 0,
    YAngleRod = 1.0471975511965976,
    YAngleBobber = 1.0471975511965976
})
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 38
        return "FishingRodEffectsController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 44
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 48
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "FishingRodEffectsController"
end

function self.KnitStart(p2) -- line: 52
    -- upvalues: RuntimeLib (copy), AudioCategory (copy), AudioManager (copy), GameQueryUtil (copy), KnitClient2 (copy), default (copy), Maid (copy), make (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), TweenService (copy), Workspace (copy), ClientSyncEvents (copy), bindFirstPersonAttachment (copy), KnitController (copy), EntityUtil (copy), ItemType (copy), ItemUtil (copy), default2 (copy), GameSound (copy), v1 (copy)
    KnitController.KnitStart(p2)
    default2.Client:WaitFor("FishCaught"):andThen(function(p3) -- line: 55
        -- upvalues: RuntimeLib (copy), AudioCategory (copy), AudioManager (copy), GameQueryUtil (copy), KnitClient2 (copy), default (copy), Players (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), ItemUtil (copy), GameSound (copy)
        p3:Connect(function(p4) -- line: 56
            -- upvalues: RuntimeLib (copy), AudioCategory (copy), AudioManager (copy), GameQueryUtil (copy), KnitClient2 (copy), default (copy), Players (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), ItemUtil (copy), GameSound (copy)
            local Character = p4.catchingPlayer.Character

            if Character ~= nil then
                Character = Character.PrimaryPart

                if Character ~= nil then
                    Character = Character.Position
                end
            end

            if not Character then
                return nil
            end

            local clone = ReplicatedStorage.Assets.Misc.Fisherman[p4.dropData.fishModel]:Clone()
            local Size = clone.Size
            local fishSizeMultiplier = p4.dropData.fishSizeMultiplier

            if fishSizeMultiplier == nil then
                fishSizeMultiplier = 1
            end

            clone.Size = Size * fishSizeMultiplier
            clone.Parent = Workspace
            GameQueryUtil:setQueryIgnored(clone, true)
            clone.Position = p4.catchPosition

            local v4 = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut)
            local Character2 = p4.catchingPlayer.Character

            if Character2 ~= nil then
                Character2 = Character2.PrimaryPart

                if Character2 ~= nil then
                    Character2 = Character2.Position
                end
            end

            if Character2 ~= nil then
                Character = Character2
            end

            local v5 = TweenService:Create(clone, v4, {
                Position = Character + Vector3.new(0, 6, 0)
            })

            v5:Play()
            v5.Completed:Wait()
            task.wait(0.25)

            local Position = clone.Position

            clone:Destroy()

            local AudioManager2, CONFETTI, t5, Character3

            if not Workspace.CurrentCamera or (Workspace.CurrentCamera.CFrame - Position).Position.Magnitude > 180 then
                return nil
            else
                AudioManager2 = AudioManager
                CONFETTI = GameSound.CONFETTI
                t5 = {}

                if p4.catchingPlayer ~= Players.LocalPlayer then
                    Character3 = p4.catchingPlayer.Character

                    if Character3 ~= nil then
                        Character3 = Character3.PrimaryPart

                        if Character3 ~= nil then
                            Character3 = Character3.Position
                        end
                    end
                end
            end

            t5.position = Character3
            t5.volumeMultiplier = 0.8
            t5.category = AudioCategory.EFFECTS
            AudioManager2:playAudio(CONFETTI, t5)

            local n1 = 0

            for _, v7 in p4.dropData.drops do
                local v8 = math.min(8, v7.amount)

                if v7.amount > 8 then
                    v8 += math.log(v7.amount - 8 + 1, 2)
                end

                local v10 = ReplicatedStorage:WaitForChild("Items", 10)

                if v10 then
                    local v11 = v10:WaitForChild(v7.itemType, 10)

                    if v11 then
                        local v12 = ItemUtil.cloneItemIntoModel(v11)
                        local v13 = false
                        local n2 = 0

                        while true do
                            if v13 then
                                n2 += 1
                            else
                                v13 = true
                            end

                            if n2 < math.ceil(v8) then
                                task.spawn(function() -- line: 157
                                    -- upvalues: p4 (copy), Position (copy), n1 (ref), v12 (copy), RuntimeLib (copy), AudioManager (copy), KnitClient2 (copy), Players (copy), GameSound (copy)
                                    RuntimeLib.Promise.delay(math.random() * 0.2):await()
                                    KnitClient2.Controllers.ReceiveItemEffectController:playEffect(v12, Position, function() -- line: 159
                                        -- upvalues: p4 (copy)
                                        local Character = p4.catchingPlayer.Character

                                        if Character ~= nil then
                                            Character = Character.PrimaryPart

                                            if Character ~= nil then
                                                Character = Character.CFrame
                                            end
                                        end

                                        return Character
                                    end, 0.5 + math.random() * 0.2):andThen(function(p5) -- line: 169
                                        -- upvalues: p4 (copy), n1 (ref), AudioManager (copy), Players (copy), GameSound (copy)
                                        if not p5 then
                                            return
                                        end

                                        local PICKUP_ITEM_DROP = GameSound.PICKUP_ITEM_DROP
                                        local Character

                                        if p4.catchingPlayer ~= Players.LocalPlayer then
                                            Character = p4.catchingPlayer.Character

                                            if Character ~= nil then
                                                Character = Character.PrimaryPart

                                                if Character ~= nil then
                                                    Character = Character.Position
                                                end
                                            end
                                        end

                                        local t6 = {
                                            position = Character
                                        }

                                        t6.volumeMultiplier = 0.8

                                        local v14 = n1

                                        n1 += 1
                                        t6.playbackSpeedMultiplier = v14 / 50 + 1
                                        AudioManager:playAudio(PICKUP_ITEM_DROP, t6)
                                    end)
                                end)
                                continue
                            end

                            break
                        end
                    else
                        default.Warn("Timed out waiting for " .. v10:GetFullName() .. "." .. v7.itemType)
                    end
                else
                    default.Warn("Timed out waiting for " .. ReplicatedStorage:GetFullName() .. ".Items")
                end
            end
        end)
    end)
    ClientSyncEvents.ProjectileLaunched:connect(function(p6) -- line: 205
        -- upvalues: RuntimeLib (copy), Maid (copy), make (copy), Players (copy), RunService (copy), bindFirstPersonAttachment (copy), EntityUtil (copy), ItemType (copy), v1 (copy)
        if p6.projectileType ~= "fisherman_bobber" then
            return nil
        end

        local ProjectileShooter = p6.projectile:GetAttribute("ProjectileShooter")

        if ProjectileShooter ~= 0 and ProjectileShooter == ProjectileShooter and ProjectileShooter then
            local PlayerByUserId = Players:GetPlayerByUserId(ProjectileShooter)

            if not PlayerByUserId then
                return nil
            end

            local v15 = EntityUtil:getEntity(PlayerByUserId)

            if not v15 then
                return nil
            end

            local v16 = v15:getHandItemInstanceFromCharacter()

            if not v16 or v16.Name ~= ItemType.FISHING_ROD and v16.Name ~= ItemType.FISHING_ROD_1 and v16.Name ~= ItemType.FISHING_ROD_2 and v16.Name ~= ItemType.FISHING_ROD_3 then
                return nil
            end

            local projectile = p6.projectile
            local Handle = projectile:FindFirstChild("Handle")

            if Handle ~= nil then
                Handle = Handle:WaitForChild("LineAttachment", 2)
            end

            local Handle2 = v16:FindFirstChild("Handle")

            if Handle2 ~= nil then
                Handle2 = Handle2:FindFirstChild("LineAttachment")
            end

            if not Handle2 or not Handle then
                return nil
            end

            local v17 = make("Beam", {
                Width0 = 0.06,
                Width1 = 0.06,
                LightEmission = 0.95,
                LightInfluence = 0.95,
                FaceCamera = true,
                Segments = 100,
                Parent = p6.projectile,
                Attachment0 = Handle,
                Attachment1 = Handle2,
                CurveSize0 = v1.C0,
                CurveSize1 = v1.C1,
                Transparency = NumberSequence.new(0),
                Color = ColorSequence.new(Color3.fromRGB(120, 120, 120))
            })
            local v18 = Maid.new()

            v18:GiveTask(v17)

            for _, v19 in { v17, v16, projectile } do
                v18:GiveTask(v19.Destroying:Connect(function() -- line: 258
                    -- upvalues: v18 (copy)
                    return v18:DoCleaning()
                end))
            end

            if PlayerByUserId == Players.LocalPlayer then
                v18:GiveTask(bindFirstPersonAttachment(Handle2, function(p7) -- line: 263
                    -- upvalues: v16 (copy)
                    if p7.Name ~= v16.Name then
                        return nil
                    end

                    local Handle = p7:FindFirstChild("Handle")

                    if Handle ~= nil then
                        Handle = Handle:FindFirstChild("LineAttachment")
                    end

                    return if if Handle == nil then Handle else Handle:IsA("Attachment") then Handle else nil
                end, function(p8) -- line: 277
                    -- upvalues: v17 (copy)
                    v17.Attachment1 = p8

                    return v17.Attachment1
                end))
            end

            v18:GiveTask(RunService.Heartbeat:Connect(function() -- line: 282
                -- upvalues: v16 (copy), projectile (copy), Handle (ref), v17 (copy), v18 (copy), v1 (copy)
                local Attachment1 = v17.Attachment1
                local v21 = not v16.Parent or not projectile.Parent or not Handle.Parent

                if not v21 then
                    v21 = not (if Attachment1 == nil then Attachment1 else Attachment1.Parent)
                end

                if v21 then
                    v18:DoCleaning()

                    return nil
                end

                local _math = math
                local v22 = (Attachment1.WorldPosition - Handle.WorldPosition).Magnitude / 15
                local v23 = _math.min(1, v22)

                v17.CurveSize0 = v1.C0 * v23
                v17.CurveSize1 = v1.C1 * v23
                Attachment1.WorldCFrame = CFrame.new(Attachment1.WorldCFrame.Position, Handle.WorldPosition) * CFrame.Angles(0, v1.YAngleRod, 1.5707963267948966)

                local v24 = CFrame.new(Handle.WorldCFrame.Position, Attachment1.WorldPosition)
                local v25 = CFrame.Angles(0, v1.YAngleBobber, 1.5707963267948966)

                Handle.WorldCFrame = v24 * v25
            end))
            task.spawn(function() -- line: 309
                -- upvalues: projectile (copy), RuntimeLib (copy), RunService (copy)
                if not projectile:GetAttribute("WaitingForFish") then
                    projectile:GetAttributeChangedSignal("WaitingForFish"):Wait()
                end

                RuntimeLib.Promise.delay(0.5):await()

                local v26 = projectile

                if projectile ~= nil then
                    v26 = projectile.PrimaryPart

                    if v26 ~= nil then
                        v26 = v26.Parent
                    end
                end

                if v26 == nil then
                    return nil
                end

                local elapsed = os.clock()
                local Position = projectile:GetPrimaryPartCFrame().Position
                local v27 = projectile:GetPrimaryPartCFrame() - Position
                local connection

                connection = RunService.Heartbeat:Connect(function() -- line: 328
                    -- upvalues: elapsed (copy), Position (copy), v27 (copy), connection (ref), projectile (copy)
                    if not projectile.Parent then
                        connection:Disconnect()

                        return nil
                    end

                    local v31 = Position + Vector3.new(0, math.sin((os.clock() - elapsed) * 3.141592653589793) * 0.5, 0)

                    projectile:PivotTo(CFrame.new(v31) * v27)
                end)
            end)

            return
        end

        return nil
    end)
end

KnitClient.CreateController(self.new())

return nil
