-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local GameQueryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").GameQueryUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local ReplicatedStorage = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").ReplicatedStorage
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local EmoteHandler = RuntimeLib.import(script, script.Parent.Parent, "emote-handler").EmoteHandler
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "KnightsBowEmoteController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 20
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 24
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "KnightsBowEmoteController"
end

function self.KnitStart(p2) -- line: 28
    -- upvalues: GameQueryUtil (copy), KnitClient (copy), ReplicatedStorage (copy), KnitController (copy), EmoteType (copy), WeldUtil (copy), EmoteHandler (copy)
    KnitController.KnitStart(p2)

    local EmoteHandlerController = KnitClient.Controllers.EmoteHandlerController
    local KNIGHTS_BOW = EmoteType.KNIGHTS_BOW
    local self = setmetatable({}, {
        __tostring = function() -- __tostring | line: 36
            return "Anonymous"
        end,
        __index = EmoteHandler
    })

    self.__index = self

    function self.new(...) -- line: 42
        -- upvalues: self (copy)
        local self2 = setmetatable({}, self)

        return self2:constructor(...) or self2
    end

    function self.constructor(p3, ...) -- line: 46
        -- upvalues: EmoteHandler (copy)
        EmoteHandler.constructor(p3, ...)
    end

    function self.onEnable(_, _, p6, _, p8) -- line: 49
        -- upvalues: GameQueryUtil (copy), ReplicatedStorage (copy), WeldUtil (copy)
        local clone = ReplicatedStorage.Assets.Misc.LightSword:Clone()

        clone.Parent = p6

        local Descendants = clone:GetDescendants()

        local function v5(p9) -- line: 53
            -- upvalues: GameQueryUtil (copy)
            if p9:IsA("BasePart") then
                GameQueryUtil:setQueryIgnored(p9, true)
            end
        end

        for v6, v7 in Descendants do
            local _ = v6 - 1

            if v7:IsA("BasePart") then
                GameQueryUtil:setQueryIgnored(v7, true)
            end
        end

        WeldUtil:weldCharacterAccessories(p6)
        p8:GiveTask(function() -- line: 62
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
    end

    function self.onDisable(_, _, _, _) -- line: 66
    end

    EmoteHandlerController:registerHandler(KNIGHTS_BOW, self, true)
end

KnitClient.CreateController(self.new())

return nil
