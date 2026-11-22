-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ProjectileSourceController = RuntimeLib.import(script, script.Parent.Parent.Parent, "combat", "projectile", "projectile-source-controller").ProjectileSourceController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local NinjaKitUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "ninja", "ninja-kit-util").NinjaKitUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "NinjaChakramSourceController"
    end,
    __index = ProjectileSourceController
})

self.__index = self

function self.new(...) -- line: 20
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 24
    -- upvalues: Maid (copy), ProjectileSourceController (copy)
    ProjectileSourceController.constructor(p1, ...)
    p1.Name = "NinjaChakramSourceController"
    p1.chargingMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 29
    -- upvalues: ProjectileSourceController (copy)
    ProjectileSourceController.KnitStart(p2)
end

function self.isRelevantItem(_, p4) -- line: 32
    -- upvalues: NinjaKitUtil (copy)
    return NinjaKitUtil:isItemTypeChakram(p4.itemType)
end

function self.onStartCharging(p5) -- line: 35
    -- upvalues: Players (copy), AnimationType (copy), GameAnimationUtil (copy)
    local v3 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.SPEAR_STARTUP)

    if not v3 then
        return
    end

    p5.chargingMaid:GiveTask(v3)
    p5.chargingMaid:GiveTask(v3.Stopped:Connect(function() -- line: 39
        -- upvalues: p5 (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy)
        local v4 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.SPEAR_IDLE, {
            looped = true
        })

        if v4 then
            p5.chargingMaid:GiveTask(function() -- line: 44
                -- upvalues: v4 (copy)
                v4:Stop()
            end)
        end
    end))
end

function self.onStopCharging(p6) -- line: 51
    p6.chargingMaid:DoCleaning()
end

function self.onLaunch(_) -- line: 54
    -- upvalues: Players (copy), AnimationType (copy), GameAnimationUtil (copy)
    GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.NINJA_THROW_CHAKRAM_SHORTENED)
end

function self.onStartReload(_) -- line: 66
end

function self.onMaxCharge(_) -- line: 68
end

KnitClient.CreateController(self.new())

return nil
