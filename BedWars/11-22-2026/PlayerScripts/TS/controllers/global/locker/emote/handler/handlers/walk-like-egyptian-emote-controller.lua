-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local EmoteHandler = RuntimeLib.import(script, script.Parent.Parent, "emote-handler").EmoteHandler
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "WalkLikeEgyptianEmoteController"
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
    p1.Name = "WalkLikeEgyptianEmoteController"
end

function self.KnitStart(p2) -- line: 26
    -- upvalues: KnitClient (copy), Players (copy), KnitController (copy), EmoteType (copy), EmoteHandler (copy)
    KnitController.KnitStart(p2)

    local EmoteHandlerController = KnitClient.Controllers.EmoteHandlerController
    local WALK_LIKE_EGYPTIAN = EmoteType.WALK_LIKE_EGYPTIAN
    local self = setmetatable({}, {
        __tostring = function() -- __tostring | line: 34
            return "Anonymous"
        end,
        __index = EmoteHandler
    })

    self.__index = self

    function self.new(...) -- line: 40
        -- upvalues: self (copy)
        local self2 = setmetatable({}, self)

        return self2:constructor(...) or self2
    end

    function self.constructor(p3, ...) -- line: 44
        -- upvalues: EmoteHandler (copy)
        EmoteHandler.constructor(p3, ...)
    end

    function self.onEnable(_, p5, _, _, p8) -- line: 47
        -- upvalues: KnitClient (copy), Players (copy)
        if p5 ~= Players.LocalPlayer.UserId then
            return nil
        end

        p8:GiveTask(KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
            constantSpeedMultiplier = 0.3,
            blockSprint = true
        }))
    end

    function self.onDisable(_, _, _, _) -- line: 56
    end

    EmoteHandlerController:registerHandler(WALK_LIKE_EGYPTIAN, self)
end

KnitClient.CreateController(self.new())

return nil
