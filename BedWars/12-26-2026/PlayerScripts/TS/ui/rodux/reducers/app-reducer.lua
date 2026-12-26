-- https://lua.expert

local PlaceUtil = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.NONE = 0
t1[0] = "NONE"
self.PARTY = 1
t1[1] = "PARTY"
self.INVITES = 2
t1[2] = "INVITES"
self.INVENTORY = 3
t1[3] = "INVENTORY"
self.BEDWARS_UPGRADE_SHOP = 4
t1[4] = "BEDWARS_UPGRADE_SHOP"
self.BEDWARS_ITEM_SHOP = 5
t1[5] = "BEDWARS_ITEM_SHOP"
self.LOCKER = 6
t1[6] = "LOCKER"
self.MISSIONS = 7
t1[7] = "MISSIONS"
self.BATTLEPASS = 8
t1[8] = "BATTLEPASS"
self.TAB_LIST = 9
t1[9] = "TAB_LIST"
self.CUSTOM_MATCHES = 10
t1[10] = "CUSTOM_MATCHES"
self.FLAMETHROWER_UPGRADES = 11
t1[11] = "FLAMETHROWER_UPGRADES"
self.GIFTING = 12
t1[12] = "GIFTING"
self.GIFTED = 13
t1[13] = "GIFTED"
self.SOCIAL_CONNECTIONS = 14
t1[14] = "SOCIAL_CONNECTIONS"
self.GAME_UPDATES = 15
t1[15] = "GAME_UPDATES"
self.RANKED_PAID_RESTRICTION = 16
t1[16] = "RANKED_PAID_RESTRICTION"
self.CUSTOM_MATCH_HOST_PANEL = 17
t1[17] = "CUSTOM_MATCH_HOST_PANEL"

local t4 = {
    scaleComponentValue = 0,
    shownApp = self.NONE,
    showHotbarPartyControls = not PlaceUtil.isGameServer()
}

return {
    AppReducer = function(p1, p2) -- AppReducer | line: 52
        -- upvalues: t4 (copy)
        local v2 = if p1 == nil then t4 else p1

        if p2.type == "SetShownApp" then
            local t5 = {}

            for v3, v4 in v2 do
                t5[v3] = v4
            end

            t5.shownApp = p2.app

            return t5
        end

        if p2.type == "SetShowHotbarPartyControls" then
            local t6 = {}

            for v5, v6 in v2 do
                t6[v5] = v6
            end

            t6.showHotbarPartyControls = p2.value

            return t6
        end

        if p2.type ~= "SetScaleComponentValue" then
            return v2
        end

        local t7 = {}

        for v7, v8 in v2 do
            t7[v7] = v8
        end

        t7.scaleComponentValue = p2.scale

        return t7
    end,
    App = self
}
