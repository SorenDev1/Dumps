-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local WatchPlayerCharacter = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchPlayerCharacter
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local PvPArenaConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "pvp-arena", "pvp-arena-config").PvPArenaConfig
local PvPArenaGameState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "pvp-arena", "pvp-arena-types").PvPArenaGameState
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local PvPArenaShopButton = RuntimeLib.import(script, script.Parent.Parent, "ui", "pvp-arena-shop-button").PvPArenaShopButton
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 19
        return "PvpArenaShopController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 25
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 29
    -- upvalues: GameKnitController (copy), GameType (copy)
    GameKnitController.constructor(p1, { GameType.PVP_ARENA })
    p1.Name = "PvpArenaShopController"
end

function self.KnitStart(p2) -- line: 33
    -- upvalues: GameKnitController (copy)
    GameKnitController.KnitStart(p2)
end

function self.onGameInit(p3) -- line: 36
    -- upvalues: WatchPlayerCharacter (copy), KnitClient (copy), Players (copy), PvPArenaConfig (copy), PvPArenaGameState (copy), default (copy)
    default.Client:Get("PvPArenaGameStateChanged"):Connect(function(p4) -- line: 37
        -- upvalues: p3 (copy), PvPArenaGameState (copy)
        if p4.gameState == PvPArenaGameState.INTERMISSION then
            p3:mountShopUI()
        end

        if p4.gameState == PvPArenaGameState.IN_PROGRESS then
            p3:unMountShopUI()
        end
    end)
    WatchPlayerCharacter(Players.LocalPlayer, function(_, _) -- line: 45
        -- upvalues: p3 (copy), KnitClient (copy), PvPArenaGameState (copy)
        if KnitClient.Controllers.PvpArenaController:getGameState() == PvPArenaGameState.IN_PROGRESS then
            p3:mountShopUI()
        end
    end)
    default.Client:Get("PvPArenaMatchupCompleted"):Connect(function(p7) -- line: 50
        -- upvalues: p3 (copy), Players (copy), PvPArenaConfig (copy)
        if p7.roundEnded then
            return
        end

        local winningTeamMembers = p7.winningTeamMembers
        local LocalPlayer = Players.LocalPlayer

        if table.find(winningTeamMembers, LocalPlayer) ~= nil then
            task.delay(PvPArenaConfig.ROUND_END_DELAY - 0.1, function() -- line: 55
                -- upvalues: p3 (copy)
                p3:mountShopUI()
            end)
        end
    end)
end

function self.mountShopUI(_) -- line: 62
    -- upvalues: Flamework (copy), PvPArenaShopButton (copy)
    if Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):isAppOpen("PvPArenaShopUI") then
        return nil
    end

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
        appId = "PvPArenaShopUI",
        app = PvPArenaShopButton
    }, {})
end

function self.unMountShopUI(_) -- line: 71
    -- upvalues: Flamework (copy), BedwarsAppIds (copy)
    if not Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):isAppOpen("PvPArenaShopUI") then
        return nil
    end

    if Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):isAppOpen(BedwarsAppIds.BEDWARS_ITEM_SHOP) then
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.BEDWARS_ITEM_SHOP)
    end

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("PvPArenaShopUI")
end

KnitClient.CreateController(self.new())

return nil
