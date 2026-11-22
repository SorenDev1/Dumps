-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType

return {
    StyxKitBalance = {
        GHOST_STATE_DURATION = 7,
        BLOCK_TRANSPARENCY = 0.8,
        BLOCK_CULL_RADIUS = 50,
        PORTAL_UNOPENED_LIFETIME = 15,
        PORTAL_OPENED_LIFETIME = 30,
        PORTAL_OPEN_COOLDOWN_SECONDS = 15,
        TELEPORT_SPEED = 110,
        PORTAL_USE_COUNT_MAX = 5,
        GIVE_SHIELD_AFTER_TELEPORT = true,
        SHIELD_AMOUNT = 10,
        SHIELD_DURATION = 5,
        GIVE_SPEED_BOOST_AFTER_TELEPORT = true,
        SPEED_BOOST_MULTIPLIER = 1.1,
        SPEED_BOOST_DURATION = 5,
        getBlockHealth = function(p1, p2) -- getBlockHealth | line: 37
            -- upvalues: getQueueMeta (copy), getItemMeta (copy), ItemType (copy)
            local teamGenSpeedMultipliers = getQueueMeta(p2).teamGenSpeedMultipliers

            if teamGenSpeedMultipliers ~= nil then
                teamGenSpeedMultipliers = teamGenSpeedMultipliers.all
            end

            if teamGenSpeedMultipliers == nil then
                teamGenSpeedMultipliers = 1
            end

            local v2 = 1 - math.clamp((teamGenSpeedMultipliers - 1) / 2, 0, 0.3)
            local health = getItemMeta(ItemType.STYX_ENTRANCE_PORTAL).block.health
            local t2 = {
                {
                    maxDuration = 2,
                    healthMultiplier = 1
                },
                {
                    healthMultiplier = 1.5,
                    maxDuration = 360 * v2
                },
                {
                    healthMultiplier = 2,
                    maxDuration = 660 * v2
                },
                {
                    healthMultiplier = 2.5,
                    maxDuration = 960 * v2
                }
            }
            local v3

            for v4, v5 in t2 do
                local _ = v4 - 1

                if p1 <= v5.maxDuration == true then
                    v3 = v5
                    break
                end

                v3 = nil
            end

            if v3 == nil then
                v3 = t2[#t2 - 1 + 1]
            end

            if v3 ~= nil then
                v3 = v3.healthMultiplier
            end

            if v3 == nil then
                v3 = 1
            end

            return health * v3
        end
    }
}
