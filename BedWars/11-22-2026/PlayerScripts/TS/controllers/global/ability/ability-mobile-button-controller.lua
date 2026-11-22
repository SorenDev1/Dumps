-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, MobileButton = out.DeviceUtil, out.MobileButton
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "AbilityMobileButtonController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 23
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 27
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "AbilityMobileButtonController"
end

function self.KnitStart(p2) -- line: 31
    -- upvalues: Flamework (copy), default (copy), DeviceUtil (copy), MobileButton (copy), src (copy), Players (copy), ClientSyncEvents (copy), KnitController (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.AbilityEnabled:connect(function(p3) -- line: 33
        -- upvalues: Flamework (copy), default (copy), DeviceUtil (copy), MobileButton (copy), src (copy), Players (copy)
        local triggerConfig = p3.ability.triggerConfig

        if triggerConfig ~= nil then
            triggerConfig = triggerConfig.mobileButton
        end

        if triggerConfig and DeviceUtil.isMobileControls() then
            local v3 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

            if v3 then
                local v4 = src.mount(src.createElement("ScreenGui", {
                    ResetOnSpawn = false
                }, {
                    src.createElement(MobileButton, {
                        Image = triggerConfig.icon,
                        Position = triggerConfig.position,
                        OnPressDown = function() -- OnPressDown | line: 56
                            -- upvalues: p3 (copy), Flamework (copy)
                            Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):useAbility(p3.ability.abilityId)
                        end
                    })
                }), v3)

                p3.ability.maid:GiveTask(function() -- line: 61
                    -- upvalues: v4 (copy), src (copy)
                    src.unmount(v4)
                end)

                return
            end

            default.Warn("[AbilityMobileButtonController] PlayerGui was not available after 5 seconds.")
        end

        return nil
    end)
end

KnitClient.CreateController(self.new())

return nil
