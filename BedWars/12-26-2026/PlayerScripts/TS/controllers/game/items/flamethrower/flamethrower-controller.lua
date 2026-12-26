-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, GamepadAction, MobileButton, UIUtil = out.DeviceUtil, out.GamepadAction, out.MobileButton, out.UIUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ContextActionService, Players = services.ContextActionService, services.Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local BedwarsUI = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "bedwars-ui").BedwarsUI
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local CooldownId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cooldown", "cooldown-id").CooldownId
local PyroUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "pyro", "pyro-util").PyroUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local FLAMETHROWER_USE = CooldownId.FLAMETHROWER_USE
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 33
        return "FlamethrowerController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 39
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 43
    -- upvalues: Maid (copy), HandKnitController (copy)
    HandKnitController.constructor(p1, ...)
    p1.Name = "FlamethrowerController"
    p1.maid = Maid.new()
    p1.inUse = false
end

function self.KnitStart(p2) -- line: 49
    -- upvalues: HandKnitController (copy)
    HandKnitController.KnitStart(p2)
end

function self.useFlamethrower(p3) -- line: 52
    -- upvalues: Flamework (copy), KnitClient2 (copy), Players (copy), ClientSyncEvents (copy), AnimationType (copy), GameAnimationUtil (copy), PyroUtil (copy), default2 (copy), FLAMETHROWER_USE (copy)
    if Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):isOnCooldown(FLAMETHROWER_USE) then
        if Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):getRemainingCooldown(FLAMETHROWER_USE) < 0.25 then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):registerBufferedCallback(FLAMETHROWER_USE, "buffer", function() -- line: 55
                -- upvalues: p3 (copy)
                if p3:isEnabled() then
                    p3:useFlamethrower()
                end
            end)
        end

        return nil
    end

    local FLAMETHROWER_COOLDOWN_SEC = PyroUtil.FLAMETHROWER_COOLDOWN_SEC
    local cooldown = ClientSyncEvents.ItemCooldownModifierCheck:fire(FLAMETHROWER_COOLDOWN_SEC).cooldown

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):setOnCooldown(FLAMETHROWER_USE, cooldown)

    if p3.inUse then
        return nil
    end

    p3.inUse = true
    task.delay(cooldown, function() -- line: 70
        -- upvalues: p3 (copy)
        p3.inUse = false
    end)
    default2.Client:Get("UseFlamethrower"):CallServerAsync()

    local v3 = KnitClient2.Controllers.SprintController:getMovementStatusModifier():addModifier({
        moveSpeedMultiplier = 0.2
    })

    p3.maid:GiveTask(v3)

    local v4 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.FLAMETHROWER_USE)

    if not v4 then
        return
    end

    p3.maid:GiveTask(v4)
    p3.maid:GiveTask(v4.Destroying:Connect(function() -- line: 81
        -- upvalues: v3 (copy)
        v3.Destroy()
    end))
end

function self.upgrade(p4) -- line: 86
    -- upvalues: Players (copy), AnimationType (copy), GameAnimationUtil (copy)
    if not p4:isEnabled() then
        return
    end

    local v5 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.FLAMETHROWER_UPGRADE)

    p4.maid:GiveTask(function() -- line: 89
        -- upvalues: v5 (copy)
        if v5 ~= nil then
            v5:Stop()
        end
    end)
end

function self.onEnable(p5, _) -- line: 97
    -- upvalues: Flamework (copy), default (copy), DeviceUtil (copy), GamepadAction (copy), MobileButton (copy), UIUtil (copy), KnitClient (copy), Maid (copy), src2 (copy), ContextActionService (copy), Players (copy), BedwarsUI (copy), AnimationType (copy), GameAnimationUtil (copy), images (copy), FLAMETHROWER_USE (copy)
    p5:setupYield(function() -- line: 98
        -- upvalues: Flamework (copy), Maid (copy), FLAMETHROWER_USE (copy)
        local v6 = Maid.new()

        v6:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):createCooldownBar(FLAMETHROWER_USE))

        return function() -- line: 101
            -- upvalues: v6 (copy)
            v6:DoCleaning()
        end
    end)
    p5:setupYield(function() -- line: 105
        -- upvalues: Players (copy), AnimationType (copy), GameAnimationUtil (copy)
        local v8 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.FLAMETHROWER_IDLE, {
            looped = true
        })

        return function() -- line: 109
            -- upvalues: v8 (copy)
            if v8 ~= nil then
                v8:Stop()
            end
        end
    end)

    local v10 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        action = "Attack",
        actionId = "use-flamethrower",
        boundFunction = function(_, p8, _) -- boundFunction | line: 120
            -- upvalues: p5 (copy)
            if p8 == Enum.UserInputState.Begin then
                p5:useFlamethrower()
            end
        end
    })

    p5.maid:GiveTask(v10)

    if DeviceUtil.isMobileControls() then
        p5:setupYield(function() -- line: 128
            -- upvalues: p5 (copy), default (copy), MobileButton (copy), src2 (copy), Players (copy), BedwarsUI (copy), images (copy)
            local v11 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

            if v11 then
                local v12 = src2.mount(src2.createElement("ScreenGui", {
                    ResetOnSpawn = false
                }, {
                    src2.createElement(MobileButton, {
                        Image = images.ui.abilities.sword_swing_ability_icon,
                        Position = BedwarsUI:getActionMobileButtonPosition(),
                        OnClick = function() -- OnClick | line: 140
                            -- upvalues: p5 (copy)
                            p5:useFlamethrower()
                        end
                    })
                }), v11)

                return function() -- line: 145
                    -- upvalues: v12 (copy), src2 (copy)
                    src2.unmount(v12)
                end
            end

            default.Warn("FlamethrowerController: \"PlayerGui\" did not appear under " .. Players.LocalPlayer:GetFullName())

            return function() -- line: 132
            end
        end)
    end

    local v13 = "[X] "

    if DeviceUtil.isGamepadControls() then
        v13 = "[B] "
    end

    if DeviceUtil.isMobileControls() then
        v13 = ""
    end

    p5:setupYield(function() -- line: 158
        -- upvalues: v13 (ref), default (copy), UIUtil (copy), KnitClient (copy), src2 (copy), Players (copy)
        local v14 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

        if v14 then
            local v15 = src2.mount(src2.createElement("ScreenGui", {
                ResetOnSpawn = false
            }, {
                src2.createElement("ImageButton", {
                    Size = UDim2.fromScale(0.08, 0.1),
                    Position = UIUtil:getActionBarPosition(),
                    AnchorPoint = Vector2.new(0.5, 1),
                    BackgroundColor3 = Color3.fromRGB(0, 0, 0),
                    BackgroundTransparency = 0.6,
                    BorderSizePixel = 0,
                    [src2.Event.MouseButton1Down] = function() -- line: 174
                        -- upvalues: KnitClient (copy)
                        KnitClient.Controllers.PyroController:openUpgradeMenu()
                    end
                }, {
                    src2.createElement("UIAspectRatioConstraint", {
                        AspectRatio = 4.675675675675675
                    }),
                    src2.createElement("TextLabel", {
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        Font = "Roboto",
                        RichText = true,
                        TextScaled = true,
                        Size = UDim2.fromScale(0.8, 0.5),
                        Position = UDim2.fromScale(0.5, 0.5),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Text = "<b>" .. v13 .. "Upgrade Flamethrower</b>",
                        TextColor3 = Color3.fromRGB(255, 255, 255)
                    })
                })
            }), v14)

            return function() -- line: 195
                -- upvalues: v15 (copy), src2 (copy)
                src2.unmount(v15)
            end
        end

        default.Warn("FlamethrowerController: \"PlayerGui\" did not appear under " .. Players.LocalPlayer:GetFullName())

        return function() -- line: 162
        end
    end)
    ContextActionService:BindAction("open-upgrades", function(_, p11, _) -- line: 199
        -- upvalues: KnitClient (copy)
        if p11 == Enum.UserInputState.Begin then
            KnitClient.Controllers.PyroController:openUpgradeMenu()
        end
    end, false, Enum.KeyCode.X, GamepadAction.Interact)
    p5.maid:GiveTask(function() -- line: 204
        -- upvalues: ContextActionService (copy)
        ContextActionService:UnbindAction("open-upgrades")
    end)
end

function self.onDisable(p13) -- line: 208
    p13.maid:DoCleaning()
end

function self.isRelevantItem(_, p15) -- line: 211
    -- upvalues: ItemType (copy)
    return p15.itemType == ItemType.FLAMETHROWER
end

KnitClient.CreateController(self.new())

return nil
