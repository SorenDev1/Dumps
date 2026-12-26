-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local RateMapModal = RuntimeLib.import(script, script.Parent.Parent.Parent, "map", "published-maps", "rate-map-modal").RateMapModal
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local MapBrowser = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "map", "map-browser", "map-browser-constants").MapBrowser
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "CustomMapBrowserController"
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
    -- upvalues: KnitController (copy), default (copy)
    KnitController.constructor(p1)
    p1.Name = "CustomMapBrowserController"
    p1.remotes = default.Client:GetNamespace("CustomMapBrowser")
end

function self.KnitStart(p2) -- line: 29
    -- upvalues: Flamework (copy), RateMapModal (copy), KnitController (copy), ClientStore (copy)
    KnitController.KnitStart(p2)
    p2.remotes:Get("ClearBatchData"):Connect(function() -- line: 31
        -- upvalues: ClientStore (copy)
        local Lobby = ClientStore:getState().Lobby
        local t4 = {
            type = "LobbySetMapBrowserProfileData"
        }
        local t5 = {
            joinedMaps = Lobby.mapBrowserProfileData.joinedMaps
        }
        local t6 = {}
        local v3 = #t6

        for v4, v5 in Lobby.mapBrowserProfileData.ratings do
            v3 += 1
            t6[v3] = { v4, v5 }
        end

        for v6, v7 in Lobby.pendingMapRatings do
            v3 += 1
            t6[v3] = { v6, v7 }
        end

        local t7 = {}

        for _, v8 in t6 do
            t7[v8[1]] = v8[2]
        end

        t5.ratings = t7
        t4.mapBrowserProfileData = t5
        ClientStore:dispatch(t4)
        ClientStore:dispatch({
            type = "LobbyClearPendingMapData"
        })
    end)
    p2.remotes:Get("DisplayRateMapPopup"):Connect(function(p3) -- line: 65
        -- upvalues: Flamework (copy), RateMapModal (copy)
        if Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):isAppOpen("RateMapModal") then
            return nil
        end

        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
            appId = "RateMapModal",
            app = RateMapModal
        }, {
            AppId = "RateMapModal",
            mapData = p3
        })
    end)
end

function self.getExistingLocalRatings(p4) -- line: 78
    -- upvalues: ClientStore (copy)
    if p4.existingMapData then
        return p4.existingMapData
    end

    local v9 = p4.remotes:Get("GetMyMapBrowserData"):CallServer()

    if not v9 then
        return {
            ratings = {},
            joinedMaps = {}
        }
    end

    p4.existingMapData = v9
    ClientStore:dispatch({
        type = "LobbySetMapBrowserProfileData",
        mapBrowserProfileData = p4.existingMapData
    })

    return p4.existingMapData
end

function self.getPublishedMapCount(p5) -- line: 96
    return p5.remotes:Get("MapBrowserGetPublishedCount"):CallServerAsync()
end

function self.getFeaturedList(p6) -- line: 99
    return p6.remotes:Get("MapBrowserGetFeaturedList"):CallServerAsync(8)
end

function self.searchMap(p7, p8) -- line: 102
    return p7.remotes:Get("MapBrowserSearchMap"):CallServerAsync(p8)
end

function self.publishMap(p9, p10, p11) -- line: 105
    return p9.remotes:Get("MapBrowserPublishMap"):CallServerAsync(p10, p11)
end

function self.updateMapMetadata(p12, p13, p14) -- line: 108
    p12.remotes:Get("MapBrowserUpdateMap"):SendToServer({
        mapId = p13,
        patchDto = p14
    })
end

function self.userRateMap(p15, p16) -- line: 114
    -- upvalues: Flamework (copy), ClientStore (copy), MapBrowser (copy)
    if MapBrowser.MAP_RATING_DISABLED then
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
            message = "Rating a map is temporarily disabled. Check back soon!"
        })

        return {
            success = false,
            errorMessage = "Rating a map is temporarily disabled. Check back soon!"
        }
    end

    if ClientStore:getState().Lobby.mapBrowserProfileData.joinedMaps[p16.mapId] == nil then
        return {
            success = false,
            errorMessage = "You must play the map before rating it."
        }
    end

    ClientStore:dispatch({
        type = "LobbySetMapRating",
        rating = p16
    })
    p15.remotes:Get("MapBrowserRateMap"):SendToServer(p16)

    return {
        success = true
    }
end

KnitClient.CreateController(self.new())

return nil
