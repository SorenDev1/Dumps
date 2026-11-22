-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, DeviceUtil, MobileButton, AudioManager = out.AudioCategory, out.DeviceUtil, out.MobileButton, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, StarterPlayer = services.Players, services.StarterPlayer
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local EntityDamageEventZap = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "network").EntityDamageEventZap
local BedwarsUI = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "bedwars-ui").BedwarsUI
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local CooldownId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cooldown", "cooldown-id").CooldownId
local DamageType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "damage", "damage-type").DamageType
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 35
        return "VoidAxeController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 41
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 45
    -- upvalues: Maid (copy), HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "VoidAxeController"
    p1.maid = Maid.new()
end

function self.KnitStart(p2) -- line: 50
    -- upvalues: AudioCategory (copy), AudioManager (copy), Players (copy), HandKnitController (copy), EntityDamageEventZap (copy), DamageType (copy), default2 (copy), GameSound (copy)
    HandKnitController.KnitStart(p2)
    default2.Client:OnEvent("VoidAxeLeap", function(p3) -- line: 52
        -- upvalues: AudioManager (copy), Players (copy), GameSound (copy)
        if p3.entity.PrimaryPart then
            if p3.entity == Players.LocalPlayer.Character then
                return nil
            end

            AudioManager:playAudio(GameSound.VOID_AXE_LEAP, {
                position = p3.entity.PrimaryPart.Position,
                parent = p3.entity.PrimaryPart
            })
        end
    end)
    EntityDamageEventZap.On(function(p4, _, p6, _, _, _, _, _, _, _, _, _, _, _) -- line: 64
        -- upvalues: AudioCategory (copy), AudioManager (copy), Players (copy), DamageType (copy), GameSound (copy)
        if p6 ~= DamageType.VOID_AXE_SLASH then
            return
        end

        local v3 = Players.LocalPlayer.Character == p4
        local VOID_AXE_HIT = GameSound.VOID_AXE_HIT
        local PrimaryPart

        if not v3 then
            PrimaryPart = p4.PrimaryPart

            if PrimaryPart ~= nil then
                PrimaryPart = PrimaryPart.Position
            end
        end

        local t4 = {
            position = PrimaryPart
        }

        t4.category = AudioCategory.COSMETICS
        AudioManager:playAudio(VOID_AXE_HIT, t4)
    end)
end

function self.useVoidAxe(p18) -- line: 87
    -- upvalues: Flamework (copy), AudioManager (copy), KnitClient (copy), KnitClient2 (copy), Players (copy), StarterPlayer (copy), AbilityId (copy), AnimationType (copy), GameAnimationUtil (copy), CooldownId (copy), EntityUtil (copy), ItemType (copy), default2 (copy), GameSound (copy)
    if Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):isOnCooldown(CooldownId.VOID_AXE) then
        if Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):getRemainingCooldown(CooldownId.VOID_AXE) < 0.25 then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):registerBufferedCallback(CooldownId.VOID_AXE, "buffer", function() -- line: 90
                -- upvalues: p18 (copy)
                if p18:isEnabled() then
                    p18:useVoidAxe()
                end
            end)
        end

        return nil
    end

    if not Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):canUseAbility(AbilityId.VOID_AXE_JUMP) then
        return nil
    end

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):useAbility(AbilityId.VOID_AXE_JUMP)
    AudioManager:playAudio(GameSound.VOID_AXE_LEAP)

    local v4 = KnitClient2.Controllers.SprintController:getMovementStatusModifier():addModifier({
        moveSpeedMultiplier = 0,
        blockSprint = true
    })

    p18.maid:GiveTask(v4)

    local Character = Players.LocalPlayer.Character
    local PrimaryPart = Character.PrimaryPart
    local Humanoid = Character:FindFirstChildOfClass("Humanoid")

    Humanoid.JumpHeight = 3
    Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)

    local connection

    connection = Humanoid.Jumping:Connect(function() -- line: 115
        -- upvalues: PrimaryPart (copy), connection (ref), KnitClient2 (copy), StarterPlayer (copy)
        local _CFrame = PrimaryPart.CFrame
        local v5 = CFrame.new((Vector3.new(0, 0, -5)))
        local PrimaryPartPosition = PrimaryPart.Position

        PrimaryPart:ApplyImpulse((_CFrame * v5 - PrimaryPartPosition).Position * 13 * PrimaryPart.AssemblyMass)
        connection:Disconnect()
        KnitClient2.Controllers.JumpHeightController:setJumpHeight(StarterPlayer.CharacterJumpHeight)
    end)
    p18.maid:GiveTask(connection)
    p18.maid:GiveTask(function() -- line: 127
        -- upvalues: KnitClient2 (copy), StarterPlayer (copy)
        KnitClient2.Controllers.JumpHeightController:setJumpHeight(StarterPlayer.CharacterJumpHeight)
    end)
    KnitClient.Controllers.ViewmodelController:playAnimation(AnimationType.FP_USE_ITEM)

    local v7 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.JADE_HAMMER_SLAM)

    p18.maid:GiveTask(function() -- line: 132
        -- upvalues: v7 (copy)
        if v7 ~= nil then
            v7:Stop()
        end
    end)

    if v7 ~= nil then
        v7.Stopped:Connect(function() -- line: 140
            -- upvalues: v4 (copy), EntityUtil (copy), ItemType (copy), default2 (copy)
            local v8 = EntityUtil:getLocalPlayerEntity()

            if v8 ~= nil then
                v8 = v8:getItemTypeInHand()
            end

            if v8 == ItemType.VOID_AXE then
                default2.Client:Get("UseVoidAxeSlash"):SendToServer()
            end

            v4.Destroy()
        end)
    end
end

function self.onEnable(p19, _, p21) -- line: 152
    -- upvalues: Flamework (copy), default (copy), DeviceUtil (copy), MobileButton (copy), src2 (copy), Players (copy), BedwarsUI (copy), AbilityId (copy), AnimationType (copy), GameAnimationUtil (copy), BedwarsImageId (copy)
    p19:setupDestroyableYield(function() -- line: 153
        -- upvalues: Flamework (copy), AbilityId (copy)
        return Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.VOID_AXE_JUMP, nil):expect()
    end)
    task.spawn(function() -- line: 156
        -- upvalues: p19 (copy), p21 (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy)
        local v9 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.JADE_HAMMER_IDLE, {
            looped = true
        })

        if p21() then
            p19.maid:GiveTask(function() -- line: 161
                -- upvalues: v9 (copy)
                if v9 ~= nil then
                    v9:Stop()
                end
            end)
        elseif v9 ~= nil then
            v9:Stop()
        end
    end)

    local v11 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        action = "Attack",
        actionId = "use-void-axe",
        boundFunction = function(_, p23, _) -- boundFunction | line: 178
            -- upvalues: p19 (copy)
            if p23 == Enum.UserInputState.Begin then
                p19:useVoidAxe()
            end
        end
    })

    p19.maid:GiveTask(v11)

    if DeviceUtil.isMobileControls() then
        local v12 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/mobile-layout/mobile-layout-controller@MobileLayoutController"):getMobileButtonPosition("ItemPrimary") or BedwarsUI:getActionMobileButtonPosition()
        local ItemPrimary = Flamework.resolveDependency("@easy-games/game-core:client/controllers/mobile-layout/mobile-layout-controller@MobileLayoutController"):getMobileButtonSize("ItemPrimary")

        p19:setupYield(function() -- line: 188
            -- upvalues: p19 (copy), ItemPrimary (copy), v12 (copy), default (copy), MobileButton (copy), src2 (copy), Players (copy), BedwarsImageId (copy)
            local v13 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

            if v13 then
                local v14 = src2.mount(src2.createElement("ScreenGui", {
                    ResetOnSpawn = false
                }, {
                    src2.createElement(MobileButton, {
                        Image = BedwarsImageId.SHOOT_MOBILE,
                        Position = v12,
                        Size = ItemPrimary,
                        OnClick = function() -- OnClick | line: 203
                            -- upvalues: p19 (copy)
                            p19:useVoidAxe()
                        end
                    })
                }), v13)

                return function() -- line: 208
                    -- upvalues: v14 (copy), src2 (copy)
                    src2.unmount(v14)
                end
            end

            default.Warn("[VoidAxeController] PlayerGui was not available after 5 seconds.")

            return function() -- line: 192
                return nil
            end
        end)
    end
end

function self.onDisable(p25) -- line: 214
    p25.maid:DoCleaning()
end

function self.isRelevantItem(_, p27) -- line: 217
    -- upvalues: ItemType (copy)
    return p27.itemType == ItemType.VOID_AXE
end

KnitClient.CreateController(self.new())

return nil
