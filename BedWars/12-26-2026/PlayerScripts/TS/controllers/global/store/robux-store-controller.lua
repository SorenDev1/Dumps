-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local DevProduct = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "place", "devproduct").DevProduct
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local getDailyStoreItemMetadata = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "store", "robux-daily-store", "robux-daily-store-items").getDailyStoreItemMetadata
local UIAlert = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ui", "ui-alert").UIAlert
local NewPlayerBundleClientUtil = RuntimeLib.import(script, script.Parent, "ui", "new-player-bundle-util-client").NewPlayerBundleClientUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 23
        return "RobuxStoreController"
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
    p1.Name = "RobuxStoreController"
    p1.dailyStorePurchaseHistoryRequseted = false
    p1.dailyStoreItemsRequested = false
    p1.newPlayerBundlePopupScheduled = false
    p1.newPlayerBundlePurchasedThisSession = false
end

function self.KnitStart(p2) -- line: 41
    -- upvalues: Flamework (copy), ClientSyncEvents (copy), KnitController (copy), ClientStore (copy), BedwarsAppIds (copy), DevProduct (copy), default2 (copy), UIAlert (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.NewUIAlert:connect(function(p3) -- line: 44
        -- upvalues: p2 (copy), UIAlert (copy)
        if p3.uiAlert == UIAlert.NEW_PLAYER_BUNDLE and p3.data.alerts > 0 then
            p2:scheduleNewPlayerBundlePopup()
        end
    end)
    default2.Client:Get("SendNewPlayerBundleData"):Connect(function(p4, p5) -- line: 49
        -- upvalues: p2 (copy), ClientStore (copy)
        ClientStore:dispatch({
            type = "LobbySetNewPlayerBundleData",
            newPlayerBundleData = {
                expiresAt = p4,
                purchased = p5 or p2.newPlayerBundlePurchasedThisSession
            }
        })
        p2:scheduleNewPlayerBundlePopup()
    end)
    default2.Client:Get("RobuxPurchaseSuccess"):Connect(function(p6) -- line: 59
        -- upvalues: p2 (copy), Flamework (copy), ClientStore (copy), BedwarsAppIds (copy), DevProduct (copy)
        if p6.devProductId ~= DevProduct.NEW_PLAYER_BUNDLE then
            return
        end

        p2.newPlayerBundlePurchasedThisSession = true

        local v3 = p2:getNewPlayerBundleData()

        if v3 then
            local t6 = {
                type = "LobbySetNewPlayerBundleData"
            }
            local t7 = {}

            for v4, v5 in v3 do
                t7[v4] = v5
            end

            t7.purchased = true
            t6.newPlayerBundleData = t7
            ClientStore:dispatch(t6)
        end

        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.NEW_PLAYER_STARTER_PACK_MODAL)
    end)
    default2.Client:Get("DailyStoreSendPurchaseUpdate"):Connect(function(p7) -- line: 80
        -- upvalues: ClientStore (copy)
        ClientStore:dispatch({
            type = "RobuxStoreAddDailyPurchaseHistory",
            item = p7
        })
    end)
    default2.Client:Get("DailyStoreSendItemsUpdate"):Connect(function(p8) -- line: 86
        -- upvalues: ClientStore (copy)
        ClientStore:dispatch({
            type = "RobuxStoreSetDailyItems",
            items = p8
        })
    end)
    ClientSyncEvents.DailyReset:connect(function() -- line: 92
        -- upvalues: ClientStore (copy)
        ClientStore:dispatch({
            type = "RobuxStoreSetDailyPurchaseHistory",
            dailyPurchaseHistory = {}
        })
    end)
end

function self.openNewPlayerStarterPackModal(_, p10) -- line: 100
    -- upvalues: Flamework (copy), BedwarsAppIds (copy)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.NEW_PLAYER_STARTER_PACK_MODAL, {
        expiresAt = p10
    })
end

function self.getNewPlayerBundleData(_) -- line: 105
    -- upvalues: ClientStore (copy)
    return ClientStore:getState().Lobby.robuxStore.newPlayerBundleData
end

function self.requestDailyStorePurchaseHistory(p12) -- line: 108
    -- upvalues: ClientStore (copy), default2 (copy)
    if p12.dailyStorePurchaseHistoryRequseted then
        return ClientStore:getState().Lobby.robuxStore.dailyPurchaseHistory
    end

    local v6 = default2.Client:Get("DailyStoreRequestPurchaseHistory"):CallServer()

    if not v6 then
        return ClientStore:getState().Lobby.robuxStore.dailyPurchaseHistory
    end

    ClientStore:dispatch({
        type = "RobuxStoreSetDailyPurchaseHistory",
        dailyPurchaseHistory = v6
    })
    p12.dailyStorePurchaseHistoryRequseted = true

    return v6
end

function self.requestDailyStoreItems(p13) -- line: 123
    -- upvalues: ClientStore (copy), default2 (copy)
    if p13.dailyStoreItemsRequested then
        return ClientStore:getState().Lobby.robuxStore.dailyStoreItems
    end

    local v7 = default2.Client:Get("DailyStoreRequestItems"):CallServer()

    if not v7 then
        return ClientStore:getState().Lobby.robuxStore.dailyStoreItems
    end

    ClientStore:dispatch({
        type = "RobuxStoreSetDailyItems",
        items = v7
    })
    p13.dailyStoreItemsRequested = true

    return v7
end

function self.purchaseDailyStoreItem(_, p15, p16) -- line: 138
    -- upvalues: AudioManager (copy), default (copy), default2 (copy), GameSound (copy), getDailyStoreItemMetadata (copy)
    local v8 = default2.Client:Get("DailyStoreRequestPurchase"):CallServerAsync(p15, p16)

    v8:andThen(function(p17) -- line: 140
        -- upvalues: p15 (copy), AudioManager (copy), default (copy), GameSound (copy), getDailyStoreItemMetadata (copy)
        if if p17 == nil then p17 else p17.success then
            if getDailyStoreItemMetadata(p15).freeItem then
                AudioManager:playAudio(GameSound.BEDWARS_UPGRADE_SUCCESS)
            end
        else
            local v9 = if p17 == nil then p17 else p17.error

            if v9 == nil then
                v9 = "Daily store purchase got no response"
            end

            default.Info(v9)
        end
    end)

    return v8
end

function self.requestDailyStoreRefresh(_) -- line: 166
    -- upvalues: KnitClient2 (copy)
    KnitClient2.Controllers.BedCoinProductPurchaseController:purchase({
        productId = 64
    })
end

function self.scheduleNewPlayerBundlePopup(p19) -- line: 171
    if p19.newPlayerBundlePopupScheduled then
        return nil
    end

    p19.newPlayerBundlePopupScheduled = true
    task.delay(5, function() -- line: 176
        -- upvalues: p19 (copy)
        p19.newPlayerBundlePopupScheduled = false
        p19:attemptNewPlayerBundlePopup()
    end)
end

function self.attemptNewPlayerBundlePopup(p20) -- line: 181
    -- upvalues: KnitClient (copy), ClientStore (copy), UIAlert (copy), NewPlayerBundleClientUtil (copy)
    local uiAlerts = ClientStore:getState().GameUpdates.uiAlerts

    if uiAlerts ~= nil then
        uiAlerts = uiAlerts[UIAlert.NEW_PLAYER_BUNDLE]
    end

    local v10 = p20:getNewPlayerBundleData()

    if NewPlayerBundleClientUtil.shouldShowNewPlayerBundle() and v10 and uiAlerts and uiAlerts.alerts > 0 then
        p20:openNewPlayerStarterPackModal(v10.expiresAt)
        KnitClient.Controllers.UiAlertController:confirmUIAlert(UIAlert.NEW_PLAYER_BUNDLE)
    end
end

KnitClient.CreateController(self.new())

return nil
