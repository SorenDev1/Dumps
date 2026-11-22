-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage = services.Players, services.ReplicatedStorage
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local EmoteHandler = RuntimeLib.import(script, script.Parent.Parent, "emote-handler").EmoteHandler
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 15
        return "CongaLineEmoteController"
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
    p1.Name = "CongaLineEmoteController"
end

function self.KnitStart(p2) -- line: 29
    -- upvalues: KnitClient (copy), make (copy), Players (copy), ReplicatedStorage (copy), KnitController (copy), EmoteType (copy), EmoteHandler (copy)
    KnitController.KnitStart(p2)

    local EmoteHandlerController = KnitClient.Controllers.EmoteHandlerController
    local CONGA_LINE = EmoteType.CONGA_LINE
    local self = setmetatable({}, {
        __tostring = function() -- __tostring | line: 37
            return "Anonymous"
        end,
        __index = EmoteHandler
    })

    self.__index = self

    function self.new(...) -- line: 43
        -- upvalues: self (copy)
        local self2 = setmetatable({}, self)

        return self2:constructor(...) or self2
    end

    function self.constructor(p3, ...) -- line: 47
        -- upvalues: EmoteHandler (copy)
        EmoteHandler.constructor(p3, ...)
    end

    function self.onEnable(_, p5, p6, _, p8) -- line: 50
        -- upvalues: KnitClient (copy), make (copy), Players (copy), ReplicatedStorage (copy)
        if p6.PrimaryPart then
            local clone = ReplicatedStorage.Assets.Effects.CongaConfetti:Clone()

            clone.Parent = p6.PrimaryPart
            clone.Position = p6.PrimaryPart.Position
            make("WeldConstraint", {
                Part0 = clone,
                Part1 = p6.PrimaryPart,
                Parent = p6
            })
            p8:GiveTask(clone)
        end

        if p5 ~= Players.LocalPlayer.UserId then
            return nil
        end

        p8:GiveTask(KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
            constantSpeedMultiplier = 0.3,
            blockSprint = true
        }))
    end

    function self.onDisable(_, _, _, _) -- line: 70
    end

    EmoteHandlerController:registerHandler(CONGA_LINE, self)
end

KnitClient.CreateController(self.new())

return nil
