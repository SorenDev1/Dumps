-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, MobileButton = out.DeviceUtil, out.MobileButton
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local BedwarsUI = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "bedwars-ui").BedwarsUI
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local GuidedProjectileMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "projectile", "guided-projectile", "guided-projectile-meta").GuidedProjectileMeta
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 21
        return "GuidedProjectileSourceController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.constructor(p1, ...) -- line: 27
    -- upvalues: Maid (copy), HandKnitController (copy)
    HandKnitController.constructor(p1, ...)
    p1.maid = Maid.new()
end

function self.KnitStart(p2) -- line: 31
    -- upvalues: HandKnitController (copy)
    HandKnitController.KnitStart(p2)
end

function self.onEnable(p3, p4, p5) -- line: 34
    -- upvalues: Flamework (copy), DeviceUtil (copy), MobileButton (copy), KnitClient (copy), default (copy), src (copy), Players (copy), BedwarsUI (copy), getItemMeta (copy), GuidedProjectileMeta (copy), images (copy)
    p3.maid:DoCleaning()

    if GuidedProjectileMeta[getItemMeta(p4.itemType).guidedProjectileSource.guidedProjectile].persistent == true then
        local v2 = KnitClient.Controllers.GuidedProjectileController:getCurrentGuidedProjectile()

        if v2 ~= nil then
            v2 = v2.enabled
        end

        if v2 == false then
            KnitClient.Controllers.GuidedProjectileController:enableGuidedProjectile()
        else
            default.Debug("Launching guided projectile")
            p3:launchProjectile(p4.itemType, p5)
        end

        p3.maid:GiveTask(function() -- line: 51
            -- upvalues: KnitClient (copy)
            local v3 = KnitClient.Controllers.GuidedProjectileController:getCurrentGuidedProjectile()

            if v3 then
                v3.forces.antiGravity.Force = Vector3.new(0, 0, 0)
            end

            KnitClient.Controllers.GuidedProjectileController:disableGuidedProjectile(0.5)
        end)

        return nil
    end

    local v5 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        action = "Attack",
        actionId = "launch-guided-projectile",
        boundFunction = function(_, p7, _) -- boundFunction | line: 64
            -- upvalues: p3 (copy), p4 (copy), p5 (copy)
            if p7 == Enum.UserInputState.Begin then
                p3:launchProjectile(p4.itemType, p5)
            end
        end
    })

    p3.maid:GiveTask(v5)

    if DeviceUtil.isMobileControls() then
        p3:setupYield(function() -- line: 72
            -- upvalues: p3 (copy), p4 (copy), p5 (copy), MobileButton (copy), default (copy), src (copy), Players (copy), BedwarsUI (copy), images (copy)
            local v6 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

            if v6 then
                local v7 = src.mount(src.createElement("ScreenGui", {
                    ResetOnSpawn = false
                }, {
                    src.createElement(MobileButton, {
                        Image = images.ui.abilities.sword_swing_ability_icon,
                        Position = BedwarsUI:getActionMobileButtonPosition(),
                        OnClick = function() -- OnClick | line: 84
                            -- upvalues: p3 (copy), p4 (copy), p5 (copy)
                            p3:launchProjectile(p4.itemType, p5)
                        end
                    })
                }), v6)

                return function() -- line: 89
                    -- upvalues: v7 (copy), src (copy)
                    src.unmount(v7)
                end
            end

            default.Warn("GuidedProjectileSourceController: \"PlayerGui\" did not appear under " .. Players.LocalPlayer:GetFullName())

            return function() -- line: 76
            end
        end)
    end
end

function self.onDisable(p9) -- line: 95
    p9.maid:DoCleaning()
end

function self.launchProjectile(p10, p11, p12) -- line: 98
    -- upvalues: KnitClient (copy)
    p10:onLaunch(p12)
    KnitClient.Controllers.GuidedProjectileController:launch(p11)
end

return {
    GuidedProjectileSourceController = self
}
