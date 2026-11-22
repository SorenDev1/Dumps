-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, DeviceUtil, MobileButton = out.AnimationUtil, out.DeviceUtil, out.MobileButton
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "flipper", "src")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ContextActionService, Players, RunService, UserInputService = services.ContextActionService, services.Players, services.RunService, services.UserInputService
local Workspace = services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BedwarsUI = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "bedwars-ui").BedwarsUI
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 30
        return "FlyController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 36
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 40
    -- upvalues: src (copy), Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "FlyController"
    p1.flyEnabled = false
    p1.isFlying = false
    p1.flyEnabledMaid = Maid.new()
    p1.flyingMaid = Maid.new()
    p1.upHeld = false
    p1.downHeld = false
    p1.targetVerticalVelocity = src.SingleMotor.new(0)
    p1.forceFlying = false
    p1.lastMobileJumpRequest = 0
end

function self.KnitStart(p2) -- line: 53
    -- upvalues: ContextActionService (copy), UserInputService (copy), KnitController (copy), default2 (copy)
    KnitController.KnitStart(p2)
    default2.Client:Get("SetFlyEnabled"):Connect(function(p3) -- line: 55
        -- upvalues: p2 (copy)
        p2:setFlyEnabled(p3.enabled, p3.forceFlying)
    end)
    UserInputService.InputBegan:Connect(function(p4, p5) -- line: 58
        -- upvalues: p2 (copy)
        if p5 then
            return nil
        end

        if p4.KeyCode == Enum.KeyCode.Space then
            p2.upHeld = true
        end
    end)
    UserInputService.InputEnded:Connect(function(p6) -- line: 66
        -- upvalues: p2 (copy)
        if p6.KeyCode == Enum.KeyCode.Space then
            p2.upHeld = false
        end
    end)
    ContextActionService:BindActionAtPriority("fly-downward", function(_, p8, _) -- line: 71
        -- upvalues: p2 (copy)
        if p8 == Enum.UserInputState.Begin then
            p2.downHeld = true
        elseif p8 == Enum.UserInputState.End or p8 == Enum.UserInputState.Cancel then
            p2.downHeld = false
        end

        return Enum.ContextActionResult.Pass
    end, false, 10, Enum.KeyCode.LeftShift)

    if p2.flyEnabled then
        p2:handleEnabledFly()
    end
end

function self.setFlyEnabled(p10, p11, p12) -- line: 83
    if p10.flyEnabled == p11 then
        return nil
    end

    if p12 ~= nil then
        p10.forceFlying = p12
    else
        p10.forceFlying = false
    end

    if p12 then
        if p11 then
            p10:setFlying(true)
        else
            p10:setFlying(false)
        end
    end

    p10.flyEnabled = p11

    if p11 then
        p10:handleEnabledFly()
    else
        p10.flyEnabledMaid:DoCleaning()
        p10.flyingMaid:DoCleaning()
    end
end

function self.handleEnabledFly(p13) -- line: 107
    -- upvalues: DeviceUtil (copy), UserInputService (copy)
    local n1 = 0

    p13.flyEnabledMaid:GiveTask(UserInputService.InputBegan:Connect(function(p14, p15) -- line: 109
        -- upvalues: p13 (copy), n1 (ref)
        if p15 or p13.forceFlying or p14.KeyCode ~= Enum.KeyCode.Space then
            return nil
        end

        if os.clock() - n1 < 0.25 then
            p13:setFlying(not p13.isFlying)
            n1 = 0
        else
            n1 = os.clock()
        end
    end))
    p13.flyEnabledMaid:GiveTask(UserInputService.JumpRequest:Connect(function() -- line: 126
        -- upvalues: p13 (copy), DeviceUtil (copy)
        if not DeviceUtil.isMobileControls() or p13.forceFlying or os.time() - p13.lastMobileJumpRequest < 0.25 then
            return nil
        end

        p13.lastMobileJumpRequest = os.time()
        p13:setFlying(not p13.isFlying)
    end))
end

function self.setFlying(p16, p17) -- line: 141
    -- upvalues: default (copy), AnimationUtil (copy), DeviceUtil (copy), MobileButton (copy), KnitClient (copy), src (copy), make (copy), src2 (copy), Players (copy), RunService (copy), Workspace (copy), BedwarsUI (copy), AnimationType (copy), GameAnimationUtil (copy), BedwarsImageId (copy)
    if p16.isFlying == p17 then
        return nil
    end

    p16.isFlying = p17

    if p17 then
        local Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character = Character.PrimaryPart

            if Character ~= nil then
                Character = Character.AssemblyLinearVelocity.Y
            end
        end

        if Character == nil then
            Character = 0
        end

        p16.targetVerticalVelocity = src.SingleMotor.new(Character)

        local v3 = AnimationUtil:playAnimation(Players.LocalPlayer, GameAnimationUtil:getAssetId(AnimationType.ROBLOX_GHOST_FLOATING))

        if v3 then
            p16.flyingMaid:GiveTask(function() -- line: 169
                -- upvalues: v3 (copy)
                v3:Stop()
                v3:Destroy()
            end)
        end

        local Character2 = Players.LocalPlayer.Character

        if Character2 ~= nil then
            Character2 = Character2.PrimaryPart
        end

        if Character2 then
            local v5 = make("BodyForce", {
                Parent = Character2,
                Force = Vector3.new(0, Character2.AssemblyMass * Workspace.Gravity, 0)
            })
            local flyingMaid = p16.flyingMaid
            local Character = Character2

            flyingMaid:GiveTask(function() -- line: 185
                -- upvalues: v5 (copy), Character (copy)
                if not Character.Parent then
                    return nil
                end

                v5:Destroy()
            end)
        end

        if DeviceUtil.isMobileControls() then
            local v6 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

            if not v6 then
                default.Warn("[FlyController] PlayerGui was not available after 5 seconds.")

                return nil
            end

            local v7 = src2.mount(src2.createElement("ScreenGui", {
                ResetOnSpawn = false
            }, {
                src2.createElement(MobileButton, {
                    Image = BedwarsImageId.UP_MOBILE,
                    Position = BedwarsUI:getActionMobileButtonPosition(),
                    OnPressDown = function() -- OnPressDown | line: 205
                        -- upvalues: p16 (copy)
                        p16.upHeld = true
                        p16.downHeld = false
                    end,
                    OnPressUp = function() -- OnPressUp | line: 209
                        -- upvalues: p16 (copy)
                        p16.upHeld = false
                        p16.downHeld = false
                    end
                })
            }), v6)
            local t7 = {
                ResetOnSpawn = false
            }
            local t8 = {}
            local v8 = #t8
            local t9 = {
                Image = BedwarsImageId.DOWN_MOBILE
            }

            t9.Position = BedwarsUI:getActionMobileButtonPosition() - UDim2.fromScale(0.08, 0)

            t9.OnPressDown = function() -- line: 227
                -- upvalues: p16 (copy)
                p16.upHeld = false
                p16.downHeld = true
            end

            t9.OnPressUp = function() -- line: 231
                -- upvalues: p16 (copy)
                p16.upHeld = false
                p16.downHeld = false
            end

            t8[v8 + 1] = src2.createElement(MobileButton, t9)

            local v9 = src2.mount(src2.createElement("ScreenGui", t7, t8), v6)

            p16.flyingMaid:GiveTask(function() -- line: 237
                -- upvalues: v7 (copy), src2 (copy)
                return src2.unmount(v7)
            end)
            p16.flyingMaid:GiveTask(function() -- line: 240
                -- upvalues: v9 (copy), src2 (copy)
                return src2.unmount(v9)
            end)
        end

        local v10 = KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
            constantSpeedMultiplier = 2
        })

        p16.flyingMaid:GiveTask(v10)
        p16.flyingMaid:GiveTask(RunService.Heartbeat:Connect(function() -- line: 248
            -- upvalues: p16 (copy), src (copy), Players (copy)
            if not p16.upHeld or p16.downHeld then
                if p16.upHeld or not p16.downHeld then
                    p16.targetVerticalVelocity:setGoal(src.Spring.new(0, {
                        frequency = 1,
                        dampingRatio = 0.45
                    }))
                else
                    p16.targetVerticalVelocity:setGoal(src.Spring.new(-40, {
                        frequency = 1,
                        dampingRatio = 0.45
                    }))
                end
            else
                p16.targetVerticalVelocity:setGoal(src.Spring.new(40, {
                    frequency = 1,
                    dampingRatio = 0.45
                }))
            end

            local Character = Players.LocalPlayer.Character

            if not (if Character == nil then Character else Character.PrimaryPart) then
                return nil
            end

            local AssemblyLinearVelocity = Character.PrimaryPart.AssemblyLinearVelocity
            local v12 = Vector3.new(0, p16.targetVerticalVelocity:getValue(), 0)

            Character.PrimaryPart.AssemblyLinearVelocity = AssemblyLinearVelocity * Vector3.new(1, 0, 1) + v12
        end))

        return
    end

    p16.flyingMaid:DoCleaning()

    return nil
end

KnitClient.CreateController(self.new())

return nil
