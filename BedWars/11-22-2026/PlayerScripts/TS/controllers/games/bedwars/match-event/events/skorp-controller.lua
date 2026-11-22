-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, WatchCollectionTag = out.AnimationUtil, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 15
        return "SkorpController"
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
    p1.Name = "SkorpController"
end

function self.KnitStart(p2) -- line: 29
    -- upvalues: AnimationUtil (copy), WatchCollectionTag (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy), default (copy)
    KnitController.KnitStart(p2)
    default.Client:Get("SkorpAttack"):Connect(function(p3) -- line: 31
        -- upvalues: AnimationUtil (copy), AnimationType (copy), GameAnimationUtil (copy)
        if not p3.spider then
            return nil
        end

        local v3 = p3.spider:WaitForChild("Humanoid", 3)

        if v3 ~= nil then
            v3 = v3:WaitForChild("Animator", 3)
        end

        if not v3 then
            return nil
        end

        local v4 = GameAnimationUtil:getAssetId(AnimationType.SKORP_ATTACK)
        local v5

        for v6, v7 in (v3:GetPlayingAnimationTracks()) do
            local _ = v6 - 1
            local Animation = v7.Animation

            if Animation ~= nil then
                Animation = Animation.AnimationId
            end

            if Animation == v4 == true then
                v5 = v7
                break
            end

            v5 = nil
        end

        if v5 then
            v5.TimePosition = 0
            v5:AdjustSpeed(1)

            return nil
        end

        AnimationUtil:playAnimation(v3, v4)
    end)
    WatchCollectionTag("skorp", function(p4) -- line: 69
        -- upvalues: AnimationUtil (copy), AnimationType (copy), GameAnimationUtil (copy)
        local v8 = p4:WaitForChild("Humanoid", 3)

        if v8 ~= nil then
            v8 = v8:WaitForChild("Animator", 3)
        end

        if not v8 then
            return nil
        end

        local v9 = AnimationUtil:playAnimation(v8, GameAnimationUtil:getAssetId(AnimationType.SKORP_MOVE), {
            looped = true
        })

        print("LENGTH: " .. tostring(v9))
    end)
end

KnitClient.CreateController(self.new())

return nil
