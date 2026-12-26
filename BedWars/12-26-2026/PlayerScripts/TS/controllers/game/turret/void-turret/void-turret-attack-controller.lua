-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local GameQueryUtil, AudioManager = out.GameQueryUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, RunService, UserInputService = services.CollectionService, services.Players, services.RunService, services.UserInputService
local Workspace = services.Workspace
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EntityDamageEventZap = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "network").EntityDamageEventZap
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local TurretId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "turret", "turret-id").TurretId
local getProjectileTypeByEncoding = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "encoding", "projectile-type-encoding").getProjectileTypeByEncoding
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local GameWorldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "game-world-util").GameWorldUtil
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 37
        return "VoidTurretAttackController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 43
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 47
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "VoidTurretAttackController"
    p1.maid = Maid.new()
end

function self.KnitStart(p2) -- line: 52
    -- upvalues: Flamework (copy), GameQueryUtil (copy), KnitClient (copy), Maid (copy), make (copy), CollectionService (copy), Players (copy), RunService (copy), UserInputService (copy), Workspace (copy), ClientSyncEvents (copy), KnitController (copy), EntityDamageEventZap (copy), ClientStore (copy), AbilityId (copy), TurretId (copy), getProjectileTypeByEncoding (copy), EntityUtil (copy), GameWorldUtil (copy), images (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.AbilityUsed:connect(function(p3) -- line: 54
        -- upvalues: p2 (copy), Players (copy), AbilityId (copy)
        if p3.ability ~= AbilityId.VOID_TURRET_FIRE then
            return nil
        end

        local extra = p3.extra

        p2:playAttackAnimation(extra.fromTurret, extra.target, p3.userCharacter == Players.LocalPlayer.Character)
    end)
    ClientStore.changed:connect(function(p4, p5) -- line: 61
        -- upvalues: p2 (copy), Flamework (copy), GameQueryUtil (copy), make (copy), CollectionService (copy), RunService (copy), UserInputService (copy), Workspace (copy), AbilityId (copy), TurretId (copy), EntityUtil (copy), GameWorldUtil (copy), images (copy)
        local selectedTurret = p4.Game.selectedTurret

        if selectedTurret == p5.Game.selectedTurret then
            return nil
        end

        p2.maid:DoCleaning()

        local v3 = selectedTurret == nil

        if not v3 then
            local Tags = CollectionService:GetTags(selectedTurret)
            local VOID_TURRET = TurretId.VOID_TURRET

            v3 = table.find(Tags, VOID_TURRET) == nil
        end

        if v3 then
            return nil
        end

        task.spawn(function() -- line: 77
            -- upvalues: p2 (copy), Flamework (copy), AbilityId (copy)
            p2.maid:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.VOID_TURRET_FIRE, nil):expect())
        end)
        p2.maid:GiveTask(UserInputService.InputBegan:Connect(function(p6, p7) -- line: 80
            -- upvalues: selectedTurret (copy), p2 (copy), Flamework (copy), AbilityId (copy)
            if not p7 and p2:isAcceptableInput(p6) and p6.UserInputState == Enum.UserInputState.Begin then
                if not p2.target then
                    return nil
                end

                if Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):canUseAbility(AbilityId.VOID_TURRET_FIRE) then
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):useAbility(AbilityId.VOID_TURRET_FIRE, p6, {
                        target = p2.target,
                        fromTurret = selectedTurret
                    })
                end
            end
        end))
        p2.maid:GiveTask(function() -- line: 97
            -- upvalues: p2 (copy)
            p2:removeTarget()
        end)
        p2.maid:GiveTask(RunService.Heartbeat:Connect(function() -- line: 100
            -- upvalues: p2 (copy), make (copy), Workspace (copy), EntityUtil (copy), GameWorldUtil (copy), images (copy)
            local CurrentCamera = Workspace.CurrentCamera

            if CurrentCamera ~= nil then
                CurrentCamera = CurrentCamera.CFrame
            end

            if CurrentCamera then
                local v4 = EntityUtil:getLocalPlayerEntity()

                if v4 then
                    local v5 = CurrentCamera * Vector3.new(0, 0, -20)
                    local v6 = GameWorldUtil.getEntitiesWithinRadius(v5, 20)
                    local Unit = Ray.new(CurrentCamera.Position, CurrentCamera.LookVector).Unit
                    local n1 = 1e999
                    local v7

                    for _, v8 in v6 do
                        if v4:canAttack(v8) then
                            local Position = v8:getInstance():GetPrimaryPartCFrame().Position
                            local v9 = Unit:ClosestPoint(Position)
                            local Magnitude = (Position - v9).Magnitude

                            if not (Magnitude > 6) then
                                local v10 = Magnitude + (Unit.Origin - v9).Magnitude / 3

                                if v10 < n1 then
                                    n1 = v10
                                    v7 = v8:getInstance()
                                end
                            end
                        end
                    end

                    if p2.target ~= v7 then
                        p2:removeTarget()

                        if v7 then
                            p2.targetIcon = make("BillboardGui", {
                                AlwaysOnTop = true,
                                Parent = v7.PrimaryPart,
                                Size = UDim2.new(0.8, 10, 0.8, 10),
                                Children = {
                                    make("ImageLabel", {
                                        BackgroundTransparency = 1,
                                        Image = images.ui.hud.world_indicator_icon,
                                        Size = UDim2.fromScale(1, 1),
                                        ScaleType = Enum.ScaleType.Fit,
                                        ImageColor3 = Color3.fromRGB(255, 37, 222)
                                    })
                                }
                            })
                        end
                    end

                    p2.target = v7

                    return
                end
            end

            p2:removeTarget()

            return nil
        end))
        CollectionService:GetInstanceAddedSignal(TurretId.VULCAN_TURRET):Connect(function(p8) -- line: 158
            -- upvalues: GameQueryUtil (copy)
            p8:SetAttribute("ProjectilesIgnore", true)

            for _, descendant in p8:GetDescendants() do
                GameQueryUtil:setQueryIgnored(descendant, true)
            end
        end)
    end)
    EntityDamageEventZap.On(function(p9, _, _, _, _, _, _, p16, _, _, _, _, _, _) -- line: 165
        -- upvalues: KnitClient (copy), Maid (copy), Players (copy), getProjectileTypeByEncoding (copy)
        local v11 = if p16 == nil then p16 else p16.projectileData
        local v12 = true

        if v11 then
            local v13 = getProjectileTypeByEncoding(p16.projectileData.projectileType)

            v12 = v13 ~= "turretBullet" and v13 ~= "turretArtilleryBullet"
        end

        if not v12 and p9 == Players.LocalPlayer.Character then
            local v14 = Maid.new()

            v14:GiveTask(KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
                moveSpeedMultiplier = 0.5
            }))
            task.delay(0.1, function() -- line: 178
                -- upvalues: v14 (copy)
                v14:DoCleaning()
            end)
        end
    end)
end

function self.removeTarget(p23) -- line: 186
    p23.target = nil

    local targetIcon = p23.targetIcon

    if targetIcon ~= nil then
        targetIcon:Destroy()
    end
end

function self.isAcceptableInput(_, p25) -- line: 193
    -- upvalues: KnitClient2 (copy)
    local v15 = KnitClient2.Controllers.KeybindLoadController:getKeybinds()
    local keyboard

    if v15 ~= nil then
        keyboard = v15.keyboard

        if keyboard ~= nil then
            keyboard = keyboard.controlActions.Attack
        end
    else
        keyboard = v15
    end

    local v16 = keyboard or Enum.UserInputType.MouseButton1

    if v15 ~= nil then
        v15 = v15.gamepad

        if v15 ~= nil then
            v15 = v15.controlActions.Attack
        end
    end

    local v17 = v15 or Enum.KeyCode.ButtonR2

    return p25.UserInputType == v16 or p25.KeyCode == v16 or p25.UserInputType == Enum.UserInputType.Touch or p25.KeyCode == v17
end

function self.playAttackAnimation(_, p27, p28, p29) -- line: 237
    -- upvalues: RuntimeLib (copy), default (copy), AudioManager (copy), Linear (copy), Maid (copy), default2 (copy), GameSound (copy)
    local v18 = Maid.new()
    local v19 = AudioManager:playAudio(GameSound.VOID_CRAB_BEAM_ATTACK, {
        rollOffMaxDistance = 100,
        parent = if p29 then nil else p27
    })

    v18:GiveTask(function() -- line: 243
        -- upvalues: v19 (copy)
        if v19 ~= nil then
            v19:Stop()
        end

        if v19 ~= nil then
            v19:Destroy()
        end
    end)
    v18:GiveTask(p27.AncestryChanged:Connect(function() -- line: 253
        -- upvalues: p27 (copy), v18 (copy)
        if p27.Parent then
            return nil
        end

        v18:DoCleaning()
    end))
    v18:GiveTask(p28.AncestryChanged:Connect(function() -- line: 259
        -- upvalues: p28 (copy), v18 (copy)
        if p28.Parent then
            return nil
        end

        v18:DoCleaning()
    end))

    local v20 = p27:WaitForChild("Head", 5)

    if v20 then
        local v21 = v20:WaitForChild("BulletOrigin", 5)

        if v21 then
            local v22 = v21:WaitForChild("TargetBeam", 5)

            if v22 then
                local v23 = v21:WaitForChild("BlastBeam", 5)

                if v23 then
                    v22.Enabled = true

                    local UpperTorso

                    if p28 ~= nil then
                        UpperTorso = p28:FindFirstChild("UpperTorso")

                        if UpperTorso ~= nil then
                            UpperTorso = UpperTorso:FindFirstChild("BodyFrontAttachment")
                        end
                    else
                        UpperTorso = p28
                    end

                    v22.Attachment1 = UpperTorso
                    v23.Attachment1 = UpperTorso

                    local v24 = RuntimeLib.Promise.delay(1.8):andThen(function() -- line: 304
                        -- upvalues: v18 (copy), v22 (copy), v23 (copy), Linear (copy), default2 (copy)
                        v22.Enabled = false
                        v23.Enabled = true

                        local v25 = default2(0.1, Linear, function(p30) -- line: 307
                            -- upvalues: v23 (copy)
                            v23.Width0 = 0.1 + p30 * 0.4
                            v23.Width1 = 0.2 + p30 * 0.6
                        end)

                        v18:GiveTask(function() -- line: 311
                            -- upvalues: v25 (copy)
                            return v25:Cancel()
                        end)
                        task.delay(0.3, function() -- line: 314
                            -- upvalues: v18 (copy), v23 (copy), Linear (copy), default2 (copy)
                            if not v23.Parent then
                                return nil
                            end

                            local v26 = default2(0.05, Linear, function(p31) -- line: 318
                                -- upvalues: v23 (copy)
                                v23.Width0 = 0.5 * (1 - p31)
                                v23.Width1 = 0.8 * (1 - p31)
                            end)

                            v18:GiveTask(function() -- line: 322
                                -- upvalues: v26 (copy)
                                return v26:Cancel()
                            end)
                        end)
                    end)

                    v18:GiveTask(function() -- line: 328
                        -- upvalues: v24 (copy)
                        return v24:cancel()
                    end)

                    return
                end

                default.Warn("VoidTurretAttackController: \"BlastBeam\" did not appear under " .. v21:GetFullName())
            else
                default.Warn("VoidTurretAttackController: \"TargetBeam\" did not appear under " .. v21:GetFullName())
            end
        else
            default.Warn("VoidTurretAttackController: \"BulletOrigin\" did not appear under " .. v20:GetFullName())
        end
    else
        default.Warn("VoidTurretAttackController: \"Head\" did not appear under " .. p27:GetFullName())
    end

    v18:DoCleaning()

    return nil
end

KnitClient.CreateController(self.new())

return nil
