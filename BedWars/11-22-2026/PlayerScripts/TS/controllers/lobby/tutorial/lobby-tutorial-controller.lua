-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService = services.Players, services.RunService
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local LobbyPlayMenuPage = RuntimeLib.import(script, script.Parent.Parent, "lobby-hud", "lobby-play-menu", "lobby-play-menu-pages").LobbyPlayMenuPage
local BeginnerKitRentalPopup = RuntimeLib.import(script, script.Parent, "kit-rental-ui", "beginner-kit-rental-popup").BeginnerKitRentalPopup
local TutorialLoadingScreen = RuntimeLib.import(script, script.Parent, "tutorial-loading-screen").TutorialLoadingScreen
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 22
        return "LobbyTutorialController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 28
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 32
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "LobbyTutorialController"
end

function self.KnitStart(p2) -- line: 36
    -- upvalues: Flamework (copy), KnitClient (copy), KnitClient2 (copy), Players (copy), KnitController (copy), BedwarsAppIds (copy), default (copy), LobbyPlayMenuPage (copy), BeginnerKitRentalPopup (copy)
    KnitController.KnitStart(p2)

    if Players.LocalPlayer:GetAttribute("LoadingTutorialTeleport") == true then
        task.spawn(function() -- line: 39
            -- upvalues: p2 (copy)
            p2:mountTutorialLoadingHUD()
        end)
    end

    Players.LocalPlayer:GetAttributeChangedSignal("LoadingTutorialTeleport"):Connect(function() -- line: 43
        -- upvalues: p2 (copy), Players (copy)
        if Players.LocalPlayer:GetAttribute("LoadingTutorialTeleport") == true then
            p2:mountTutorialLoadingHUD()
        end
    end)
    default.Client:OnEvent("OpenBeginnerKitRentalPopup", function() -- line: 48
        -- upvalues: KnitClient (copy), BeginnerKitRentalPopup (copy)
        KnitClient.Controllers.UiQueueManagerController:queueApp({
            app = {
                appId = "BeginnerKitRentalPopup",
                app = BeginnerKitRentalPopup
            },
            props = {}
        })
    end)
    default.Client:OnEvent("PromptTutorial", function() -- line: 57
        -- upvalues: Flamework (copy), KnitClient2 (copy), BedwarsAppIds (copy), LobbyPlayMenuPage (copy)
        local v3 = KnitClient2.Controllers.LobbyTutorialController:hasCompletedTutorial()

        if not v3 then
            local v4 = KnitClient2.Controllers.PlayerLevelController:getPlayerLevel()

            if v4 == nil then
                v4 = 0
            end

            v3 = v4 >= 2
        end

        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.LOBBY_PLAY_MENU_APP, {
            Page = if v3 then LobbyPlayMenuPage.GAME_SELECT else LobbyPlayMenuPage.WELCOME
        })
    end)
end

function self.mountTutorialLoadingHUD(_) -- line: 73
    -- upvalues: Flamework (copy), TutorialLoadingScreen (copy)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
        appId = "TutorialLoadingScreen",
        app = TutorialLoadingScreen
    }, {})
end

function self.unmountTutorialLoadingHUD(_) -- line: 79
    -- upvalues: Flamework (copy)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("TutorialLoadingScreen")
end

function self.hasCompletedTutorial(_) -- line: 82
    -- upvalues: Players (copy)
    return Players.LocalPlayer:GetAttribute("HasCompletedTutorial") == true
end

function self.selectKitRental(p6, p7) -- line: 85
    -- upvalues: default (copy)
    if default.Client:Get("PlayerSelectedBeginnerKit"):CallServer(p7) then
        p6:closeKitRentalPopup()
    end
end

function self.closeKitRentalPopup(_) -- line: 91
    -- upvalues: Flamework (copy)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("BeginnerKitRentalPopup")
end

function self.respondToTutorialPrompt(p9, p10) -- line: 94
    -- upvalues: src2 (copy), default (copy)
    default.Client:Get("RespondedToTutorialPrompt"):CallServer(p10)

    if p9.promptTree then
        src2.unmount(p9.promptTree)
        p9.promptTree = nil
    end
end

function self.shouldHideLobbyContent(_) -- line: 101
    -- upvalues: Players (copy)
    return Players.LocalPlayer:GetAttribute("HideLobbyContentForBeginner")
end

function self.isFirstTimePlayer(_) -- line: 104
    -- upvalues: Players (copy), RunService (copy)
    if RunService:IsStudio() then
        return false
    end

    return (Players.LocalPlayer:GetAttribute("FirstTimePlayer"))
end

KnitClient.CreateController(self.new())

return nil
