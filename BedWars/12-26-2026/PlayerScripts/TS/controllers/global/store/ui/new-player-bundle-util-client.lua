-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local DeviceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").DeviceUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Logger = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").Logger
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local BundleType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "bundle", "bundle-type").BundleType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local confirmBundlePurchase = RuntimeLib.import(script, script.Parent.Parent, "bundle-confirmation").confirmBundlePurchase
local shouldShowNewPlayerBundle
local t1 = {}

function t1.requestPurchase() -- line: 16
    -- upvalues: BundleType (copy), default (copy), confirmBundlePurchase (copy), shouldShowNewPlayerBundle (ref)
    confirmBundlePurchase(BundleType.NEW_PLAYER_BUNDLE, function() -- line: 17
        -- upvalues: default (copy), shouldShowNewPlayerBundle (ref)
        if shouldShowNewPlayerBundle() then
            default.Client:Get("RequestPurchaseNewPlayerBundle"):SendToServer()
        end
    end)
end

function shouldShowNewPlayerBundle() -- line: 24
    -- upvalues: DeviceUtil (copy), KnitClient (copy), Logger (copy), Workspace (copy), PlaceUtil (copy)
    if DeviceUtil.isHoarceKat() then
        return true
    end

    if PlaceUtil.isLobbyServer() then
        local v1 = KnitClient.Controllers.RobuxStoreController:getNewPlayerBundleData()

        if v1 then
            local expiresAt = v1.expiresAt

            if expiresAt ~= 0 and expiresAt == expiresAt and expiresAt then
                if v1.expiresAt <= Workspace:GetServerTimeNow() then
                    Logger:default():Info("[NPB] OFFER EXPIRED")
                else
                    if not v1.purchased then
                        return true
                    end

                    Logger:default():Info("[NPB] USER ALREADY OWNED")
                end

                return false
            end

            Logger:default():Info("[NPB] EXPIRY DATA NOT FOUND")
        else
            Logger:default():Info("[NPB] USER DATA NOT FOUND")
        end
    end

    return false
end

t1.shouldShowNewPlayerBundle = shouldShowNewPlayerBundle

function t1.getNewPlayerBundleExpireTime() -- line: 52
    -- upvalues: DeviceUtil (copy), KnitClient (copy), Workspace (copy)
    if DeviceUtil.isHoarceKat() then
        return Workspace:GetServerTimeNow() + 86400
    end

    local v2 = KnitClient.Controllers.RobuxStoreController:getNewPlayerBundleData()

    if v2 ~= nil then
        v2 = v2.expiresAt
    end

    if v2 == nil then
        v2 = 0
    end

    return v2
end

return {
    NewPlayerBundleClientUtil = t1
}
