-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ComponentUtil, WatchPlayerCharacter = out.ComponentUtil, out.WatchPlayerCharacter
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "components", "billboard").default
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "MineWarsController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 24
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 28
    -- upvalues: GameKnitController (copy), GameType (copy)
    GameKnitController.constructor(p1, { GameType.MINE_WARS })
    p1.Name = "MineWarsController"
end

function self.KnitStart(p2) -- line: 32
    -- upvalues: GameKnitController (copy)
    GameKnitController.KnitStart(p2)
end

function self.onGameInit(p3) -- line: 35
    -- upvalues: ComponentUtil (copy), WatchPlayerCharacter (copy), KnitClient (copy), make (copy), Players (copy), ClientSyncEvents (copy), GameKnitController (copy), default (copy), MatchState (copy)
    GameKnitController.onGameInit(p3)
    ClientSyncEvents.MatchStateChange:connect(function(p4) -- line: 37
        -- upvalues: ComponentUtil (copy), KnitClient (copy), Players (copy), default (copy), MatchState (copy)
        if p4.matchState ~= MatchState.PRE then
            return nil
        end

        for _, v3 in KnitClient.Controllers.TeamController:getTeams() do
            if v3.members[Players.LocalPlayer.UserId] == nil then
                for _, v4 in { "item_shop", "upgrade_shop" } do
                    local v5 = KnitClient.Controllers.ShopkeeperController:getShopkeeperModel(v4, v3.id)

                    if v5 then
                        local v6 = ComponentUtil:extractComponent(v5, default, true)

                        if v6 then
                            local v7 = v6.instance:WaitForChild("roact_billboard", 3)

                            if v7 then
                                v7.AlwaysOnTop = false
                            end
                        end
                    end
                end
            end
        end
    end)
    ClientSyncEvents.MatchStateChange:connect(function(p5) -- line: 62
        -- upvalues: Players (copy), MatchState (copy)
        if p5.matchState ~= MatchState.RUNNING then
            return nil
        end

        local LocalPlayer = Players.LocalPlayer
        local Character = LocalPlayer.Character

        if not Character then
            return nil
        end

        local Humanoid = Character:FindFirstChildOfClass("Humanoid")

        if not Humanoid then
            return nil
        end

        LocalPlayer.CameraMaxZoomDistance = 14
        LocalPlayer.CameraMinZoomDistance = 0.5
        Humanoid.CameraOffset = Vector3.new(0, 0, 0)
        LocalPlayer.CameraMaxZoomDistance = 0.5
        LocalPlayer.CameraMaxZoomDistance = 14
    end)
    WatchPlayerCharacter(Players.LocalPlayer, function(p6, p7) -- line: 83
        -- upvalues: make (copy)
        task.spawn(function() -- line: 84
            -- upvalues: p6 (copy), p7 (copy), make (copy)
            local v8 = p6:WaitForChild("HumanoidRootPart", 5)

            if not v8 then
                return nil
            end

            p7:GiveTask((make("PointLight", {
                Range = 12,
                Brightness = 1.25,
                Color = Color3.fromRGB(255, 222, 150),
                Parent = v8
            })))
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
