-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local SetUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "data-structure", "out").SetUtil
local WatchCharacterAnimation = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCharacterAnimation
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, Workspace = services.Players, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BlacklistedAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "blacklisted-animation-util").BlacklistedAnimationUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "AnimationBlacklistController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 22
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 26
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "AnimationBlacklistController"
end

function self.KnitStart(p2) -- line: 30
    -- upvalues: default (copy), SetUtil (copy), WatchCharacterAnimation (copy), Players (copy), Workspace (copy), KnitController (copy), BlacklistedAnimationUtil (copy)
    KnitController.KnitStart(p2)

    for _, player in Players:GetPlayers() do
        local Character = player.Character

        if Character then
            task.spawn(function() -- line: 37
                -- upvalues: p2 (copy), player (copy), Character (copy), default (copy), Workspace (copy)
                local v3 = Character:WaitForChild("Humanoid", 10)

                if if v3 == nil then v3 else v3:IsA("Humanoid") then
                    local v4 = v3:WaitForChild("Animator", 10)

                    if if v4 == nil then v4 else v4:IsA("Animator") then
                        for _, v5 in v4:GetPlayingAnimationTracks() do
                            p2:validateAnimation(v5)
                        end

                        return
                    end

                    if player.Character == Character and Character:IsDescendantOf(Workspace) then
                        default.Warn("[AnimationBlacklistController] Animator was not available for " .. Character:GetFullName() .. ".")
                    end
                elseif player.Character == Character and Character:IsDescendantOf(Workspace) then
                    default.Warn("[AnimationBlacklistController] Humanoid was not available for " .. Character:GetFullName() .. ".")
                end

                return nil
            end)
        end
    end

    WatchCharacterAnimation(SetUtil.values(BlacklistedAnimationUtil.ANIMATION_ID_BLACKLIST), function(_, p4) -- line: 67
        -- upvalues: p2 (copy)
        p2:validateAnimation(p4)
    end)
end

function self.validateAnimation(_, p6) -- line: 71
    -- upvalues: BlacklistedAnimationUtil (copy)
    local Animation = p6.Animation

    if Animation ~= nil then
        Animation = Animation.AnimationId
    end

    if Animation == "" or not Animation or BlacklistedAnimationUtil.ANIMATION_ID_BLACKLIST[Animation] == nil then
        return nil
    end

    p6:Stop()
end

KnitClient.CreateController(self.new())

return nil
