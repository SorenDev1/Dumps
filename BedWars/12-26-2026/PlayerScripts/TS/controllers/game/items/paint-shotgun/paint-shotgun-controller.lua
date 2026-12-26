-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local MobileButton = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").MobileButton
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local HttpService, Players, UserInputService, Workspace = services.HttpService, services.Players, services.UserInputService, services.Workspace
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local BedwarsUI = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "bedwars-ui").BedwarsUI
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local CooldownId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cooldown", "cooldown-id").CooldownId
local PaintShotgunConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "items", "paint-shotgun", "paint-shotgun-constants").PaintShotgunConstants
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 29
        return "PaintShotgunController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 35
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 39
    -- upvalues: Maid (copy), HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "PaintShotgunController"
    p1.maid = Maid.new()
end

function self.KnitStart(p2) -- line: 44
    -- upvalues: HandKnitController (copy)
    HandKnitController.KnitStart(p2)
end

function self.isRelevantItem(_, p4) -- line: 47
    -- upvalues: ItemType (copy)
    return p4.itemType == ItemType.PAINT_SHOTGUN
end

function self.onEnable(p5, _, _) -- line: 50
    -- upvalues: Flamework (copy), default (copy), MobileButton (copy), src2 (copy), HttpService (copy), Players (copy), UserInputService (copy), BedwarsUI (copy), AnimationType (copy), GameAnimationUtil (copy), images (copy)
    p5:setupYield(function() -- line: 51
        -- upvalues: p5 (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy)
        local v3 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.PAINT_SHOTGUN_IDLE)

        if v3 then
            p5.maid:GiveTask(function() -- line: 54
                -- upvalues: v3 (copy)
                v3:Stop()
            end)
        end

        return function() -- line: 58
            -- upvalues: v3 (copy)
            if v3 ~= nil then
                v3:Stop()
            end
        end
    end)

    if UserInputService.TouchEnabled then
        p5.maid:GiveTask(UserInputService.TouchTapInWorld:Connect(function(_, p9) -- line: 67
            -- upvalues: p5 (copy)
            if not p9 then
                p5:fire()
            end
        end))
        p5:setupYield(function() -- line: 72
            -- upvalues: p5 (copy), default (copy), MobileButton (copy), src2 (copy), Players (copy), BedwarsUI (copy), images (copy)
            local v4 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

            if v4 then
                local v5 = src2.mount(src2.createElement("ScreenGui", {
                    ResetOnSpawn = false
                }, {
                    src2.createElement(MobileButton, {
                        Image = images.ui.abilities.sword_swing_ability_icon,
                        Position = BedwarsUI:getActionMobileButtonPosition(),
                        OnPressDown = function() -- OnPressDown | line: 84
                            -- upvalues: p5 (copy)
                            p5:fire()
                        end
                    })
                }), v4)

                return function() -- line: 89
                    -- upvalues: v5 (copy), src2 (copy)
                    src2.unmount(v5)
                end
            end

            default.Warn("PaintShotgunController: \"PlayerGui\" did not appear under " .. Players.LocalPlayer:GetFullName())

            return function() -- line: 76
            end
        end)
    end

    local v6 = "shoot-shotgun:" .. HttpService:GenerateGUID(false)
    local v8 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        action = "Attack",
        actionId = v6,
        boundFunction = function(_, p11, _) -- boundFunction | line: 99
            -- upvalues: p5 (copy)
            if p11 == Enum.UserInputState.Begin then
                p5:fire()
            end
        end
    })

    p5.maid:GiveTask(v8)
end

function self.onDisable(p13) -- line: 107
    p13.maid:DoCleaning()
end

function self.fire(p14) -- line: 110
    -- upvalues: Flamework (copy), KnitClient (copy), KnitClient2 (copy), Players (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), CooldownId (copy), PaintShotgunConstants (copy), default2 (copy)
    if Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):isOnCooldown(CooldownId.PAINT_SHOTGUN) then
        if Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):getRemainingCooldown(CooldownId.PAINT_SHOTGUN) < 0.2 then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):registerBufferedCallback(CooldownId.PAINT_SHOTGUN, "buffered-paint-shot", function() -- line: 113
                -- upvalues: p14 (copy)
                p14:fire()
            end)
        end

        return nil
    end

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):setOnCooldown(CooldownId.PAINT_SHOTGUN, PaintShotgunConstants.COOLDOWN)

    local Character = Players.LocalPlayer.Character

    if not Character then
        return
    end

    local CurrentCamera = Workspace.CurrentCamera

    if CurrentCamera ~= nil then
        CurrentCamera = CurrentCamera.CFrame.LookVector
    end

    if not CurrentCamera then
        return nil
    end

    local Position, Position2 = Character:GetPrimaryPartCFrame().Position, Character:GetPrimaryPartCFrame().Position
    local v9 = CurrentCamera * Vector3.new(1, 0, 1)

    Character:PivotTo(CFrame.new(Position, Position2 + v9))

    local PrimaryPartCFrame = Character:GetPrimaryPartCFrame()

    default2.Client:Get("ShootShotgun"):SendToServer(PrimaryPartCFrame.Position, CurrentCamera)

    local function v10() -- line: 138
        -- upvalues: Character (copy), PrimaryPartCFrame (copy), KnitClient (copy), KnitClient2 (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy)
        if PrimaryPartCFrame then
            KnitClient2.Controllers.ScreenShakeController:shake(PrimaryPartCFrame.Position, PrimaryPartCFrame * Vector3.new(-0.25, 0, -1) - PrimaryPartCFrame.Position, {
                magnitude = 0.07,
                duration = 0.15,
                cycles = 2
            })
        end

        KnitClient.Controllers.ViewmodelController:playAnimation(AnimationType.FP_PAINT_SHOTGUN_SHOOT)
        GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.PAINT_SHOTGUN_SHOOT)
        KnitClient2.Controllers.PaintShotgunEffectsController:playShotgunEffect(Character)
    end

    v10()
    task.delay(0.15, function() -- line: 156
        -- upvalues: v10 (copy)
        v10()
    end)
end

KnitClient.CreateController(self.new())

return nil
