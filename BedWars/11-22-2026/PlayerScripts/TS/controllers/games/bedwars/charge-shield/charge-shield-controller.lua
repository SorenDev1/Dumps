-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, MobileButton = out.DeviceUtil, out.MobileButton
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, StarterPlayer = services.Players, services.ReplicatedStorage, services.RunService, services.StarterPlayer
local Workspace = services.Workspace
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local BedwarsUI = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "bedwars-ui").BedwarsUI
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local CooldownId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cooldown", "cooldown-id").CooldownId
local ChargeShieldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "charge-shield", "charge-shield-util").ChargeShieldUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local CHARGE_SHIELD = CooldownId.CHARGE_SHIELD
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 34
        return "ChargeShieldController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 40
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 44
    -- upvalues: Maid (copy), HandKnitController (copy), default2 (copy)
    HandKnitController.constructor(p1)
    p1.Name = "ChargeShieldController"
    p1.maid = Maid.new()
    p1.missingEffectAssetWarnings = {}
    p1.remotes = default2.Client:GetNamespace("ChargeShield")
    p1.chargeShieldUse = p1.remotes:WaitFor("ChargeShieldUse")
    p1.chargeShieldHit = p1.remotes:WaitFor("ChargeShieldHit")
    p1.chargeShieldActivated = p1.remotes:WaitFor("ChargeShieldActivated")
end

function self.KnitStart(p2) -- line: 54
    -- upvalues: RuntimeLib (copy), Players (copy), HandKnitController (copy), ChargeShieldUtil (copy)
    HandKnitController.KnitStart(p2)
    p2.chargeShieldActivated:andThen(function(p3) -- line: 57
        -- upvalues: p2 (copy), RuntimeLib (copy), Players (copy), ChargeShieldUtil (copy)
        p3:Connect(function(p4) -- line: 58
            -- upvalues: p2 (copy), RuntimeLib (copy), Players (copy), ChargeShieldUtil (copy)
            local Character = p4.player.Character

            if not Character or p4.player == Players.LocalPlayer then
                return nil
            end

            local v3 = p2:attachParticlesToCharacter(p4.player, Character)

            RuntimeLib.Promise.delay(ChargeShieldUtil.CHARGE_DURATION):andThen(function() -- line: 65
                -- upvalues: v3 (copy), p2 (copy)
                p2:cleanupParticles(v3)
            end)
        end)
    end)
end

function self.useChargeShield(p5) -- line: 73
    -- upvalues: Flamework (copy), KnitClient2 (copy), make (copy), Players (copy), RunService (copy), StarterPlayer (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), ChargeShieldUtil (copy), CHARGE_SHIELD (copy)
    if Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):isOnCooldown(CHARGE_SHIELD) then
        if Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):getRemainingCooldown(CHARGE_SHIELD) < 0.25 then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):registerBufferedCallback(CHARGE_SHIELD, "buffer", function() -- line: 76
                -- upvalues: p5 (copy)
                if p5:isEnabled() then
                    p5:useChargeShield()
                end
            end)
        end
    else
        local Character = Players.LocalPlayer.Character

        if not (Character and Character.PrimaryPart and Character:IsDescendantOf(Workspace)) then
            return nil
        end

        local Humanoid = Character:FindFirstChildOfClass("Humanoid")

        if Humanoid then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):setOnCooldown(CHARGE_SHIELD, ChargeShieldUtil.CHARGE_SHIELD_COOLDOWN_SEC)
            p5.chargeShieldUse:andThen(function(p6) -- line: 95
                p6:SendToServer()
            end)

            local v4 = KnitClient2.Controllers.SprintController:getMovementStatusModifier():addModifier({
                blockSprint = true,
                moveSpeedMultiplier = 2.85
            })

            p5.maid:GiveTask(v4)
            KnitClient2.Controllers.JumpHeightController:setJumpHeight(0)

            local v5 = p5:attachParticlesToCharacter(Players.LocalPlayer, Character)
            local v6 = v5

            if p5:isEnabled() and Players.LocalPlayer.Character == Character and Character.PrimaryPart and Character:IsDescendantOf(Workspace) and Humanoid:IsDescendantOf(Character) then
                local cleanUpRenderStepped
                local connection = p5.chargeShieldHit:expect():Connect(function() -- line: 125
                    -- upvalues: cleanUpRenderStepped (ref)
                    cleanUpRenderStepped()

                    return nil
                end)

                p5.maid:GiveTask(function() -- line: 129
                    -- upvalues: connection (copy)
                    connection:Disconnect()
                end)

                local v7 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.CHARGE_SHIELD_CHARGE, {
                    looped = true
                })

                p5.maid:GiveTask(function() -- line: 136
                    -- upvalues: v7 (copy)
                    if v7 ~= nil then
                        v7:Stop()
                    end
                end)

                local PrimaryPart = Character.PrimaryPart

                if PrimaryPart ~= nil then
                    PrimaryPart = PrimaryPart.AssemblyMass
                end

                if PrimaryPart == nil then
                    PrimaryPart = 0
                end

                local n1 = 0
                local v8 = PrimaryPart * 110
                local v9 = make("BodyForce", {
                    Name = "ChargeForce",
                    Force = Vector3.new(),
                    Parent = Character.PrimaryPart
                })

                RunService:BindToRenderStep("charge", 300, function(p7) -- line: 160
                    -- upvalues: Character (copy), Humanoid (copy), cleanUpRenderStepped (ref), PrimaryPart (ref), n1 (ref), v8 (ref), v9 (copy), ChargeShieldUtil (copy)
                    if n1 >= ChargeShieldUtil.CHARGE_DURATION then
                        cleanUpRenderStepped()

                        return nil
                    end

                    local v11 = Vector3.new(Character.PrimaryPart.CFrame.LookVector.X, 0, Character.PrimaryPart.CFrame.LookVector.Z)

                    v8 = PrimaryPart * 110
                    v9.Force = v11 * Vector3.new(v8, 1, v8)
                    Humanoid:Move(Vector3.new(0, 0, -1), true)
                    n1 += p7
                end)
                p5.maid:GiveTask(function() -- line: 175
                    -- upvalues: cleanUpRenderStepped (ref)
                    cleanUpRenderStepped()
                end)

                function cleanUpRenderStepped() -- line: 179
                    -- upvalues: Character (copy), v4 (copy), v6 (ref), connection (copy), v7 (copy), n1 (ref), KnitClient2 (copy), RunService (copy), StarterPlayer (copy)
                    RunService:UnbindFromRenderStep("charge")

                    if Character.Parent then
                        local PrimaryPart = Character.PrimaryPart

                        if PrimaryPart ~= nil then
                            PrimaryPart = PrimaryPart:FindFirstChild("ChargeForce")
                        end

                        if PrimaryPart then
                            PrimaryPart:Destroy()
                        end

                        local v15 = v6

                        local function v16(p8) -- line: 192
                            p8:Destroy()
                        end

                        for v17, v18 in v15 do
                            local _ = v17 - 1

                            v18:Destroy()
                        end

                        v6 = {}
                    end

                    if v7 ~= nil then
                        v7:Stop()
                    end

                    connection:Disconnect()
                    v4.Destroy()
                    n1 = 0
                    KnitClient2.Controllers.JumpHeightController:setJumpHeight(StarterPlayer.CharacterJumpHeight)
                end

                return
            end

            p5:cleanupParticles(v5)
            v4.Destroy()
            KnitClient2.Controllers.JumpHeightController:setJumpHeight(StarterPlayer.CharacterJumpHeight)
        end
    end

    return nil
end

function self.onEnable(p9, _, _) -- line: 211
    -- upvalues: Flamework (copy), DeviceUtil (copy), MobileButton (copy), Maid (copy), src2 (copy), default (copy), Players (copy), BedwarsUI (copy), BedwarsImageId (copy), CHARGE_SHIELD (copy)
    p9:setupYield(function() -- line: 212
        -- upvalues: Flamework (copy), Maid (copy), CHARGE_SHIELD (copy)
        local v19 = Maid.new()

        v19:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):createCooldownBar(CHARGE_SHIELD))

        return function() -- line: 215
            -- upvalues: v19 (copy)
            v19:DoCleaning()
        end
    end)

    local v22 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        action = "Attack",
        actionId = "use-charge-shield",
        boundFunction = function(_, p13, _) -- boundFunction | line: 224
            -- upvalues: p9 (copy)
            if p13 == Enum.UserInputState.Begin then
                p9:useChargeShield()
            end
        end
    })

    p9.maid:GiveTask(v22)

    if DeviceUtil.isMobileControls() then
        p9:setupYield(function() -- line: 233
            -- upvalues: p9 (copy), MobileButton (copy), src2 (copy), default (copy), Players (copy), BedwarsUI (copy), BedwarsImageId (copy)
            local v23 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

            if v23 then
                local v24 = src2.mount(src2.createElement("ScreenGui", {
                    ResetOnSpawn = false
                }, {
                    src2.createElement(MobileButton, {
                        Image = BedwarsImageId.SHIELD_OFF_MOBILE,
                        Position = BedwarsUI:getActionMobileButtonPosition(),
                        OnClick = function() -- OnClick | line: 245
                            -- upvalues: p9 (copy)
                            p9:useChargeShield()
                        end
                    })
                }), v23)

                return function() -- line: 250
                    -- upvalues: v24 (copy), src2 (copy)
                    src2.unmount(v24)
                end
            end

            default.Warn("Timed out waiting for " .. Players.LocalPlayer:GetFullName() .. ".PlayerGui")

            return function() -- line: 237
            end
        end)
    end
end

function self.onDisable(p15) -- line: 256
    p15.maid:DoCleaning()
end

function self.isRelevantItem(_, p17) -- line: 259
    -- upvalues: ItemType (copy)
    return p17.itemType == ItemType.CHARGE_SHIELD
end

function self.attachParticlesToCharacter(p18, p19, p20) -- line: 262
    -- upvalues: ReplicatedStorage (copy), Workspace (copy)
    local t5 = {}
    local v25 = ReplicatedStorage:WaitForChild("Assets", 10)

    if not v25 then
        p18:warnMissingEffectAsset("ReplicatedStorage.Assets")

        return t5
    end

    local v26 = v25:WaitForChild("Effects", 3)

    if not v26 then
        p18:warnMissingEffectAsset("ReplicatedStorage.Assets.Effects")

        return t5
    end

    local v27 = v26:WaitForChild("ChargeShieldFireParticle", 3)

    if not v27 then
        p18:warnMissingEffectAsset("ReplicatedStorage.Assets.Effects.ChargeShieldFireParticle")

        return t5
    end

    local v28 = v26:WaitForChild("ChargeShieldShoeTrail", 3)

    if not v28 then
        p18:warnMissingEffectAsset("ReplicatedStorage.Assets.Effects.ChargeShieldShoeTrail")

        return t5
    end

    if p19.Character ~= p20 or not p20:IsDescendantOf(Workspace) then
        return t5
    end

    local PrimaryPart = p20.PrimaryPart
    local LeftFoot = p20:FindFirstChild("LeftFoot")
    local RightFoot = p20:FindFirstChild("RightFoot")
    local v29 = not PrimaryPart

    if not v29 then
        v29 = not (if LeftFoot == nil then LeftFoot else LeftFoot:IsA("BasePart"))

        if not v29 then
            v29 = not (if RightFoot == nil then RightFoot else RightFoot:IsA("BasePart"))
        end
    end

    if not v29 then
        local Attachment = v27:FindFirstChildWhichIsA("Attachment")

        if Attachment then
            local clone = Attachment:Clone()

            table.insert(t5, clone)
            clone.Parent = PrimaryPart

            for v30, child in (v28:GetChildren()) do
                local _ = v30 - 1
                local clone = child:Clone()
                local clone2 = child:Clone()

                table.insert(t5, clone)
                table.insert(t5, clone2)
                clone.Parent = LeftFoot
                clone2.Parent = RightFoot
            end

            LeftFoot:FindFirstChild("TrailTop").Attachment0 = LeftFoot:FindFirstChild("TrailAttachmentTop")
            LeftFoot:FindFirstChild("TrailTop").Attachment1 = LeftFoot:FindFirstChild("TrailAttachmentMid")
            LeftFoot:FindFirstChild("TrailBottom").Attachment0 = LeftFoot:FindFirstChild("TrailAttachmentMid")
            LeftFoot:FindFirstChild("TrailBottom").Attachment1 = LeftFoot:FindFirstChild("TrailAttachmentBottom")
            RightFoot:FindFirstChild("TrailTop").Attachment0 = RightFoot:FindFirstChild("TrailAttachmentTop")
            RightFoot:FindFirstChild("TrailTop").Attachment1 = RightFoot:FindFirstChild("TrailAttachmentMid")
            RightFoot:FindFirstChild("TrailBottom").Attachment0 = RightFoot:FindFirstChild("TrailAttachmentMid")
            RightFoot:FindFirstChild("TrailBottom").Attachment1 = RightFoot:FindFirstChild("TrailAttachmentBottom")
        else
            p18:warnMissingEffectAsset("ReplicatedStorage.Assets.Effects.ChargeShieldFireParticle.Attachment")
        end
    end

    return t5
end

function self.warnMissingEffectAsset(p21, p22) -- line: 346
    -- upvalues: default (copy)
    if p21.missingEffectAssetWarnings[p22] ~= nil then
        return nil
    end

    p21.missingEffectAssetWarnings[p22] = true
    default.Warn("[ChargeShieldController] Required effect asset is unavailable: " .. p22)
end

function self.cleanupParticles(_, p24) -- line: 357
    local function v31(p25) -- line: 359
        p25:Destroy()
    end

    for v32, v33 in p24 do
        local _ = v32 - 1

        v33:Destroy()
    end
end

KnitClient.CreateController(self.new())

return nil
