-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local UILayers = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").UILayers
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local PlayerProfileApp = RuntimeLib.import(script, script.Parent.Parent.Parent, "lobby", "player-profile", "ui", "player-profile-app").PlayerProfileApp
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "PlayerProfileUIController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 23
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 27
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "PlayerProfileUIController"
end

function self.KnitStart(p2) -- line: 31
    -- upvalues: default (copy), Players (copy), KnitController (copy), ClientStore (copy), default2 (copy), PlaceUtil (copy)
    KnitController.KnitStart(p2)
    task.spawn(function() -- line: 33
        -- upvalues: default (copy), Players (copy), ClientStore (copy), default2 (copy), PlaceUtil (copy)
        while not game:IsLoaded() do
            task.wait(0.5)
        end

        if PlaceUtil.isLobbyServer() then
            default2.Client:Get("RequestProfileData"):CallServerAsync(Players.LocalPlayer):andThen(function(p3) -- line: 39
                -- upvalues: default (copy), Players (copy), ClientStore (copy)
                if p3 then
                    default.Info("Successfully retrieved profile data for " .. Players.LocalPlayer.Name)
                    ClientStore:dispatch({
                        type = "LobbySetProfileData",
                        profileData = p3
                    })
                end
            end)
        end
    end)
    default2.Client:Get("OpenPlayerProfile"):Connect(function(p4) -- line: 51
        -- upvalues: p2 (copy), ClientStore (copy), PlaceUtil (copy)
        local profileData = p4.profileData
        local v3

        if profileData then
            v3 = PlaceUtil.isLobbyServer()
        else
            p2:openPlayerProfileLoading()
        end

        if (not profileData or v3) and profileData then
            ClientStore:dispatch({
                type = "LobbySetCurrentlyViewingProfileData",
                profileData = p4.profileData
            })
        end
    end)
end

function self.openPlayerProfileFromData(_, p6) -- line: 64
    -- upvalues: Flamework (copy), UILayers (copy), KnitClient (copy), PlayerProfileApp (copy), PlaceUtil (copy)
    if PlaceUtil.isLobbyServer() then
        KnitClient.Controllers.PlayerProfileHighlightController:unmountPlayerInfoBillboard()
    end

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
        appId = "PlayerProfile",
        app = PlayerProfileApp,
        layer = UILayers.MAIN
    }, {
        AppId = "PlayerProfile",
        ProfileData = p6
    })
end

function self.openPlayerProfileLoading(_) -- line: 77
    -- upvalues: Flamework (copy), UILayers (copy), KnitClient (copy), PlayerProfileApp (copy), ClientStore (copy), PlaceUtil (copy)
    if PlaceUtil.isLobbyServer() then
        KnitClient.Controllers.PlayerProfileHighlightController:unmountPlayerInfoBillboard()
        ClientStore:dispatch({
            type = "LobbySetCurrentlyViewingProfileData",
            profileData = nil
        })
    end

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
        appId = "PlayerProfile",
        app = PlayerProfileApp,
        layer = UILayers.MAIN
    }, {
        AppId = "PlayerProfile"
    })
end

function self.openPlayerProfile(p8, p9) -- line: 93
    -- upvalues: Flamework (copy), ClientStore (copy), default2 (copy)
    p8:openPlayerProfileLoading()
    default2.Client:Get("RequestProfileData"):CallServerAsync(p9):andThen(function(p10) -- line: 96
        -- upvalues: Flamework (copy), ClientStore (copy)
        if p10 then
            ClientStore:dispatch({
                type = "LobbySetCurrentlyViewingProfileData",
                profileData = p10
            })
        else
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("PlayerProfile")
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
