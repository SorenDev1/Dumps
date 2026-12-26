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
        return "CrabDanceEmoteController"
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
    p1.Name = "CrabDanceEmoteController"
end

function self.KnitStart(p2) -- line: 28
    -- upvalues: GameQueryUtil (copy), KnitClient (copy), ReplicatedStorage (copy), KnitController (copy), EmoteType (copy), WeldUtil (copy), EmoteHandler (copy)
    KnitController.KnitStart(p2)

    local EmoteHandlerController = KnitClient.Controllers.EmoteHandlerController
    local CRAB_DANCE = EmoteType.CRAB_DANCE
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
        local t7 = {}
        local LeftHand = p6:FindFirstChild("LeftHand")
        local RightHand = p6:FindFirstChild("RightHand")

        table.insert(t7, LeftHand)
        table.insert(t7, RightHand)

        local function v5(p9) -- line: 59
            if p9:IsA("MeshPart") then
                p9.Transparency = 1
            end
        end

        for v6, v7 in t7 do
            local _ = v6 - 1

            if v7:IsA("MeshPart") then
                v7.Transparency = 1
            end
        end

        p8:GiveTask(function() -- line: 67
            -- upvalues: t7 (copy)
            local function v8(p10) -- line: 69
                if p10:IsA("MeshPart") then
                    p10.Transparency = 0
                end
            end

            for v9, v10 in t7 do
                local _ = v9 - 1

                if v10:IsA("MeshPart") then
                    v10.Transparency = 0
                end
            end
        end)

        local clone = ReplicatedStorage.Assets.Misc.Summer2024.CrabClawLeft:Clone()
        local clone2 = ReplicatedStorage.Assets.Misc.Summer2024.CrabClawRight:Clone()

        clone.Parent = p6
        clone2.Parent = p6

        local Descendants = clone:GetDescendants()

        local function v11(p11) -- line: 84
            -- upvalues: GameQueryUtil (copy)
            if p11:IsA("BasePart") then
                GameQueryUtil:setQueryIgnored(p11, true)
            end
        end

        for v12, v13 in Descendants do
            local _ = v12 - 1

            if v13:IsA("BasePart") then
                GameQueryUtil:setQueryIgnored(v13, true)
            end
        end

        local Descendants2 = clone2:GetDescendants()

        local function v14(p12) -- line: 93
            -- upvalues: GameQueryUtil (copy)
            if p12:IsA("BasePart") then
                GameQueryUtil:setQueryIgnored(p12, true)
            end
        end

        for v15, v16 in Descendants2 do
            local _ = v15 - 1

            if v16:IsA("BasePart") then
                GameQueryUtil:setQueryIgnored(v16, true)
            end
        end

        WeldUtil:weldCharacterAccessories(p6)
        p8:GiveTask(function() -- line: 102
            -- upvalues: clone (copy), clone2 (copy)
            clone:Destroy()
            clone2:Destroy()
        end)
    end

    function self.onDisable(_, _, _, _) -- line: 107
    end

    EmoteHandlerController:registerHandler(CRAB_DANCE, self)
end

KnitClient.CreateController(self.new())

return nil
