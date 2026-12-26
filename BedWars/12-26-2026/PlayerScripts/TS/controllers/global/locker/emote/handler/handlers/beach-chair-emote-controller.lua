-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local GameQueryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").GameQueryUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local EmoteHandler = RuntimeLib.import(script, script.Parent.Parent, "emote-handler").EmoteHandler
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "BeachChairEmoteController"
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
    p1.Name = "BeachChairEmoteController"
end

function self.KnitStart(p2) -- line: 30
    -- upvalues: GameQueryUtil (copy), KnitClient (copy), ReplicatedStorage (copy), Workspace (copy), KnitController (copy), EmoteType (copy), WeldUtil (copy), EmoteHandler (copy)
    KnitController.KnitStart(p2)

    local Children = Workspace:GetChildren()

    local function v3(p3) -- line: 34
        if p3.Name == "BlueBeachChair" and p3:IsA("Model") then
            local PrimaryPart = p3.PrimaryPart

            if PrimaryPart ~= nil then
                local _ = PrimaryPart.CFrame * CFrame.Angles(0, 3.141592653589793, 0)
            end
        end
    end

    for v4, v5 in Children do
        local _ = v4 - 1

        if v5.Name == "BlueBeachChair" and v5:IsA("Model") then
            local PrimaryPart = v5.PrimaryPart

            if PrimaryPart ~= nil then
                local _ = PrimaryPart.CFrame * CFrame.Angles(0, 3.141592653589793, 0)
            end
        end
    end

    local EmoteHandlerController = KnitClient.Controllers.EmoteHandlerController
    local BEACH_VACATION = EmoteType.BEACH_VACATION
    local self = setmetatable({}, {
        __tostring = function() -- __tostring | line: 53
            return "Anonymous"
        end,
        __index = EmoteHandler
    })

    self.__index = self

    function self.new(...) -- line: 59
        -- upvalues: self (copy)
        local self2 = setmetatable({}, self)

        return self2:constructor(...) or self2
    end

    function self.constructor(p4, ...) -- line: 63
        -- upvalues: EmoteHandler (copy)
        EmoteHandler.constructor(p4, ...)
    end

    function self.onEnable(_, _, p7, _, p9) -- line: 66
        -- upvalues: GameQueryUtil (copy), ReplicatedStorage (copy), Workspace (copy), WeldUtil (copy)
        ReplicatedStorage.Assets.Misc.BlueBeachChair:Clone()

        local clone = ReplicatedStorage.Assets.Misc.BlueBeachChair:Clone()
        local clone2 = ReplicatedStorage.Assets.Misc.CoconutDrink:Clone()

        clone.Parent = Workspace

        local _CFrame = p7.LowerTorso.CFrame
        local v8 = CFrame.Angles(0, 3.141592653589793, 0)

        clone:PivotTo((_CFrame + Vector3.new(0, 1.3, 0)) * v8)

        local Descendants = clone:GetDescendants()

        local function v9(p10) -- line: 77
            -- upvalues: GameQueryUtil (copy)
            if not p10:IsA("BasePart") then
                return
            end

            GameQueryUtil:setQueryIgnored(p10, true)
            p10.CanCollide = false
            p10.Anchored = true
        end

        for v10, v11 in Descendants do
            local _ = v10 - 1

            if v11:IsA("BasePart") then
                GameQueryUtil:setQueryIgnored(v11, true)
                v11.CanCollide = false
                v11.Anchored = true
            end
        end

        clone2.Parent = p7
        WeldUtil:weldCharacterAccessories(p7)
        p9:GiveTask(function() -- line: 89
            -- upvalues: clone (copy), clone2 (copy)
            clone:Destroy()
            clone2:Destroy()
        end)
    end

    function self.onDisable(_, _, _, _) -- line: 94
    end

    EmoteHandlerController:registerHandler(BEACH_VACATION, self)
end

KnitClient.CreateController(self.new())

return nil
