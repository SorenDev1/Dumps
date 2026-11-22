-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local DeviceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").DeviceUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Logger = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").Logger
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local t1 = {}

function t1.shouldShowNewPlayerBundle() -- line: 12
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

function t1.getNewPlayerBundleExpireTime() -- line: 40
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
