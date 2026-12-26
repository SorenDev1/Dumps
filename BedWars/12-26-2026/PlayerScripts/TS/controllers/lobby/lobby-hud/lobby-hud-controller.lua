-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local LobbyHudMain = RuntimeLib.import(script, script.Parent, "lobby-hud-main", "lobby-hud-main").LobbyHudMain
local LobbyHudSide = RuntimeLib.import(script, script.Parent, "lobby-hud-side", "lobby-hud-side").LobbyHudSide
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "LobbyHudController"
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
    p1.Name = "LobbyHudController"
    p1.lobbyHudHiddenIds = {}
end

function self.KnitStart(p2) -- line: 29
    -- upvalues: KnitClient (copy), KnitController (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    task.spawn(function() -- line: 31
        -- upvalues: p2 (copy)
        while not game:IsLoaded() do
            task.wait(0.5)
        end

        p2:mountLobbyHud()
    end)
    KnitClient.Controllers.PreloadController:runPreload({
        sounds = {
            GameSound.UI_HOVER,
            GameSound.UI_CLICK_2,
            GameSound.UI_OPEN_2,
            GameSound.UI_CLOSE_2
        }
    })
end

function self.mountLobbyHud(_) -- line: 41
    -- upvalues: Flamework (copy), LobbyHudMain (copy), LobbyHudSide (copy)
    if not Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):isAppOpen("LobbyHudMain") then
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
            appId = "LobbyHudMain",
            app = LobbyHudMain
        }, {})
    end

    if not Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):isAppOpen("LobbyHudSide") then
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
            appId = "LobbyHudSide",
            app = LobbyHudSide
        }, {})
    end
end

function self.unmountLobbyHud(_) -- line: 55
    -- upvalues: Flamework (copy)
    if Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):isAppOpen("LobbyHudSide") then
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("LobbyHudSide")
    end

    if Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):isAppOpen("LobbyHudMain") then
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("LobbyHudMain")
    end
end

function self.openLobbyPlayMenu(_) -- line: 63
    -- upvalues: Flamework (copy), BedwarsAppIds (copy)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.LOBBY_PLAY_MENU_APP, {})
end

function self.hideLobbyHud(p6, p7) -- line: 66
    table.insert(p6.lobbyHudHiddenIds, p7)
    p6:unmountLobbyHud()
end

function self.unhideLobbyHud(p8, p9) -- line: 72
    local lobbyHudHiddenIds = p8.lobbyHudHiddenIds
    local v3 = (table.find(lobbyHudHiddenIds, p9) or 0) - 1

    if v3 ~= -1 then
        table.remove(p8.lobbyHudHiddenIds, v3 + 1)
    end

    if #p8.lobbyHudHiddenIds == 0 then
        p8:mountLobbyHud()
    end
end

KnitClient.CreateController(self.new())

return nil
