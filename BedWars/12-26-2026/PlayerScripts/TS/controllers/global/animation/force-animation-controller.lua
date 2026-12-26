-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AnimationUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "ForceAnimationController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 18
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 22
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "ForceAnimationController"
end

function self.KnitStart(p2) -- line: 26
    -- upvalues: AnimationUtil (copy), Players (copy), KnitController (copy), default (copy)
    KnitController.KnitStart(p2)
    default.Client:OnEvent("ForcePlayAnimation", function(p3) -- line: 28
        -- upvalues: AnimationUtil (copy), Players (copy)
        local v3 = AnimationUtil:playAnimation(Players.LocalPlayer, p3.animation, {
            looped = p3.looped ~= nil
        })

        if p3.priority and v3 then
            v3.Priority = p3.priority
        end

        if p3.adjustWeight and v3 then
            v3:AdjustWeight(p3.adjustWeight.weight, p3.adjustWeight.fadeTime)
        end

        local v4 = p3.looped ~= nil and p3.looped ~= true

        if v4 then
            local looped = p3.looped

            if looped ~= nil then
                looped = looped.duration
            end

            v4 = looped
        end

        if v4 ~= 0 and v4 == v4 and v4 then
            task.delay(p3.looped.duration, function() -- line: 47
                -- upvalues: v3 (copy)
                if v3 ~= nil then
                    v3:Stop()
                end
            end)
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
