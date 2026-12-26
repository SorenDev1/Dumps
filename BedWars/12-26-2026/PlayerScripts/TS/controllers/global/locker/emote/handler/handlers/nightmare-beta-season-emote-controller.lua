-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local GameQueryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").GameQueryUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, TweenService, Workspace = services.ReplicatedStorage, services.TweenService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local EmoteHandler = RuntimeLib.import(script, script.Parent.Parent, "emote-handler").EmoteHandler
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "NightmareBetaSeasonEmoteController"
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
    p1.Name = "NightmareBetaSeasonEmoteController"
end

function self.KnitStart(p2) -- line: 30
    -- upvalues: GameQueryUtil (copy), KnitClient (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), KnitController (copy), EmoteType (copy), EmoteHandler (copy)
    KnitController.KnitStart(p2)

    local EmoteHandlerController = KnitClient.Controllers.EmoteHandlerController
    local NIGHTMARE_1 = EmoteType.NIGHTMARE_1
    local self = setmetatable({}, {
        __tostring = function() -- __tostring | line: 38
            return "Anonymous"
        end,
        __index = EmoteHandler
    })

    self.__index = self

    function self.new(...) -- line: 44
        -- upvalues: self (copy)
        local self2 = setmetatable({}, self)

        return self2:constructor(...) or self2
    end

    function self.constructor(p3, ...) -- line: 48
        -- upvalues: EmoteHandler (copy)
        EmoteHandler.constructor(p3, ...)
    end

    function self.onEnable(_, _, p6, _, p8) -- line: 51
        -- upvalues: GameQueryUtil (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy)
        local clone = ReplicatedStorage.Assets.Effects.NightmareEmote:Clone()

        clone.Parent = Workspace
        clone:PivotTo(p6.LowerTorso.CFrame + Vector3.new(0, -2, 0))

        local Descendants = clone:GetDescendants()

        local function v5(p9) -- line: 59
            -- upvalues: GameQueryUtil (copy)
            if not p9:IsA("BasePart") then
                return
            end

            GameQueryUtil:setQueryIgnored(p9, true)
            p9.CanCollide = false
            p9.Anchored = true
        end

        for v6, v7 in Descendants do
            local _ = v6 - 1

            if v7:IsA("BasePart") then
                GameQueryUtil:setQueryIgnored(v7, true)
                v7.CanCollide = false
                v7.Anchored = true
            end
        end

        local Outer = clone:FindFirstChild("Outer")

        if Outer then
            TweenService:Create(Outer, TweenInfo.new(1.5, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1), {
                Orientation = Outer.Orientation + Vector3.new(0, 360, 0)
            }):Play()
        end

        local Middle = clone:FindFirstChild("Middle")

        if Middle then
            TweenService:Create(Middle, TweenInfo.new(12.5, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1), {
                Orientation = Middle.Orientation + Vector3.new(0, -360, 0)
            }):Play()
        end

        p8:GiveTask(function() -- line: 93
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
    end

    function self.onDisable(_, _, _, _) -- line: 97
    end

    EmoteHandlerController:registerHandler(NIGHTMARE_1, self)
end

KnitClient.CreateController(self.new())

return nil
