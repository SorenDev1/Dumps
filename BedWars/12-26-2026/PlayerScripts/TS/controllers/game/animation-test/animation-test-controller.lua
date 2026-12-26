-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local ProdAnimations = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "definitions", "prod-animations").ProdAnimations
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local AnimationTestApp = RuntimeLib.import(script, script.Parent, "animation-test-app").AnimationTestApp
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 15
        return "AnimationTestController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 21
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 25
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "AnimationTestController"
end

function self.KnitStart(p2) -- line: 29
    -- upvalues: Flamework (copy), v1 (copy), KnitController (copy), AnimationType (copy), ProdAnimations (copy), default (copy), AnimationTestApp (copy)
    KnitController.KnitStart(p2)
    default.Client:Get("OpenAnimationTest"):Connect(function() -- line: 31
        -- upvalues: Flamework (copy), v1 (copy), AnimationType (copy), ProdAnimations (copy), AnimationTestApp (copy)
        local v4 = v1.keys(ProdAnimations)
        local v5 = v1.values(ProdAnimations)
        local v7 = table.create(#v4)

        for v8, v9 in v4 do
            local v10 = v8 - 1

            v7[v8] = {
                Key = AnimationType[v9],
                AssetId = v5[v10 + 1]
            }
        end

        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
            appId = "AnimationTestApp",
            app = AnimationTestApp
        }, {
            AnimationMap = v7
        })
    end)
end

KnitClient.CreateController(self.new())

return nil
