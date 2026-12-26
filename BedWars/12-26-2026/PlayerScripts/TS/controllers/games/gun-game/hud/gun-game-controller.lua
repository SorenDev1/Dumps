-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local GameQueryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").GameQueryUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService, Workspace = services.Players, services.RunService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local HudProgressWrapper = RuntimeLib.import(script, script.Parent, "ui", "hud-progress").HudProgressWrapper
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 23
        return "GunGameController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 29
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 33
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "GunGameController"
    p1.rayMap = {}
end

function self.KnitStart(p2) -- line: 38
    -- upvalues: Maid (copy), src (copy), default (copy), Players (copy), RunService (copy), KnitController (copy), ClientStore (copy), QueueType (copy), MatchState (copy), default2 (copy), HudProgressWrapper (copy)
    KnitController.KnitStart(p2)

    local v3 = Maid.new()

    default2.Client:WaitFor("MatchStateEvent"):expect():Connect(function(p3, _, _) -- line: 42
        -- upvalues: v3 (copy), src (copy), default (copy), Players (copy), ClientStore (copy), QueueType (copy), MatchState (copy), HudProgressWrapper (copy)
        local queueType = ClientStore:getState().Game.queueType

        if p3 == MatchState.RUNNING and queueType == QueueType.GUN_GAME then
            local v4 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

            if not v4 then
                default.Warn("Timed out waiting for " .. Players.LocalPlayer:GetFullName() .. ".PlayerGui")

                return nil
            end

            local v5 = src.mount(HudProgressWrapper(), v4)

            v3:GiveTask(function() -- line: 51
                -- upvalues: v5 (copy), src (copy)
                src.unmount(v5)
            end)
        end

        if p3 == MatchState.POST then
            v3:DoCleaning()
        end
    end)
    default2.Client:WaitFor("GunGameLastWeaponUpdate"):expect():Connect(function(p6) -- line: 60
        -- upvalues: p2 (copy)
        if p6.onLastWeapon then
            p2:createRay(p6.player)
        else
            local v6 = p2.rayMap[p6.player]

            if v6 then
                v6:Destroy()
            end
        end
    end)
    RunService.Heartbeat:Connect(function() -- line: 73
        -- upvalues: p2 (copy)
        local rayMap = p2.rayMap

        local function v7(p7, p8) -- line: 75
            local Character

            if p8 ~= nil then
                Character = p8.Character

                if Character ~= nil then
                    Character = Character.PrimaryPart

                    if Character ~= nil then
                        Character = Character.Position
                    end
                end
            else
                Character = p8
            end

            if p7 and Character then
                p7.Position = Character
            end
        end

        for v8, v9 in rayMap do
            local Character

            if v8 ~= nil then
                Character = v8.Character

                if Character ~= nil then
                    Character = Character.PrimaryPart

                    if Character ~= nil then
                        Character = Character.Position
                    end
                end
            else
                Character = v8
            end

            if v9 and Character then
                v9.Position = Character
            end
        end
    end)
end

function self.createRay(p9, p10) -- line: 96
    -- upvalues: GameQueryUtil (copy), make (copy), Workspace (copy)
    local t4 = {
        Parent = Workspace
    }
    local Character = p10.Character

    t4.CFrame = if Character ~= nil then Character:GetPrimaryPartCFrame() else Character
    t4.Shape = Enum.PartType.Cylinder
    t4.Color = Color3.fromRGB(230, 255, 0)
    t4.Material = Enum.Material.ForceField
    t4.CastShadow = false
    t4.Size = Vector3.new(1200, 6, 6)
    t4.Orientation = Vector3.new(0, 0, 90)
    t4.Transparency = 0.25
    t4.Anchored = true
    t4.CanCollide = false
    t4.CanQuery = false
    t4.CanTouch = false

    local v10 = make("Part", t4)

    GameQueryUtil:setQueryIgnored(v10, true)
    p9.rayMap[p10] = v10
end

KnitClient.CreateController(self.new())

return nil
