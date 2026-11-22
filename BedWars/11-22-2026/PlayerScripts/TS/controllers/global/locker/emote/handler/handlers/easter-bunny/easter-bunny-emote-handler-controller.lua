-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ConstantManager, GameQueryUtil = out.ConstantManager, out.GameQueryUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local EmoteHandler = RuntimeLib.import(script, script.Parent.Parent.Parent, "emote-handler").EmoteHandler
local v1 = ConstantManager.registerConstants(script, {
    PlayerAnimStartTime = 0.5
})
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 24
        return "EasterBunnyEmoteHandlerController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 30
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 34
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "EasterBunnyEmoteHandlerController"
end

function self.KnitStart(p2) -- line: 38
    -- upvalues: default (copy), GameQueryUtil (copy), KnitClient (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy), EmoteType (copy), EmoteHandler (copy), v1 (copy)
    KnitController.KnitStart(p2)

    local EmoteHandlerController = KnitClient.Controllers.EmoteHandlerController
    local EASTER_BUNNY = EmoteType.EASTER_BUNNY
    local self = setmetatable({}, {
        __tostring = function() -- __tostring | line: 46
            return "Anonymous"
        end,
        __index = EmoteHandler
    })

    self.__index = self

    function self.new(...) -- line: 52
        -- upvalues: self (copy)
        local self2 = setmetatable({}, self)

        return self2:constructor(...) or self2
    end

    function self.constructor(p3, ...) -- line: 56
        -- upvalues: EmoteHandler (copy)
        EmoteHandler.constructor(p3, ...)
    end

    function self.onEnable(_, p5, p6, _, p8) -- line: 59
        -- upvalues: default (copy), GameQueryUtil (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), v1 (copy)
        if not p6.PrimaryPart then
            return nil
        end

        local PlayerByUserId = Players:GetPlayerByUserId(p5)
        local clone = ReplicatedStorage.Assets.Misc.EasterBunny:Clone()

        for _, descendant in clone:GetDescendants() do
            if descendant:IsA("BasePart") then
                descendant.CanCollide = false
                GameQueryUtil:setQueryIgnored(descendant, true)
            end
        end

        clone.Parent = Workspace

        local v6 = clone:WaitForChild("Humanoid", 5)

        if not v6 then
            default.Warn("[EasterBunnyEmoteHandlerController] Missing Humanoid on bunny model")
            clone:Destroy()

            return nil
        end

        local v7 = v6:WaitForChild("Animator", 5)

        if not v7 then
            default.Warn("[EasterBunnyEmoteHandlerController] Missing Animator on bunny model")
            clone:Destroy()

            return nil
        end

        local track = v7:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.EASTER_BUNNY_EMOTE_BUNNY))
        local v8 = p6:WaitForChild("Humanoid", 5)

        if v8 then
            local v9 = v8:WaitForChild("Animator", 5)

            if v9 then
                local track2 = v9:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.EASTER_BUNNY_EMOTE_PLAYER))

                clone:PivotTo(p6.PrimaryPart.CFrame - Vector3.new(0, p6.Humanoid.HipHeight + p6.PrimaryPart.Size.Y / 2, 0) + Vector3.new(0, 0.2, 0))
                track:Play()
                track2:Play()
                track2.TimePosition = v1.PlayerAnimStartTime
                p8:GiveTask(function() -- line: 112
                    -- upvalues: clone (copy), track (copy), track2 (copy)
                    clone:Destroy()
                    track:Stop()
                    track:Destroy()
                    track2:Stop()
                    track2:Destroy()
                end)

                return
            end

            if PlayerByUserId and PlayerByUserId.Character == p6 and p6:IsDescendantOf(Workspace) then
                default.Warn("[EasterBunnyEmoteHandlerController] Missing Animator for user " .. tostring(p5))
            end
        elseif PlayerByUserId and PlayerByUserId.Character == p6 and p6:IsDescendantOf(Workspace) then
            default.Warn("[EasterBunnyEmoteHandlerController] Missing Humanoid for user " .. tostring(p5))
        end

        clone:Destroy()
        track:Destroy()

        return nil
    end

    function self.onDisable(_, _, _, _) -- line: 120
    end

    EmoteHandlerController:registerHandler(EASTER_BUNNY, self)
end

KnitClient.CreateController(self.new())

return nil
