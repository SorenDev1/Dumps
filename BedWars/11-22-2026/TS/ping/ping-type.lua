-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.GENERIC = 0
t1[0] = "GENERIC"
self.HELP = 1
t1[1] = "HELP"
self.ATTACK = 2
t1[2] = "ATTACK"
self.DANGER = 3
t1[3] = "DANGER"
self.ON_MY_WAY = 4
t1[4] = "ON_MY_WAY"
self.POINT_CAPTURED_BY_ENEMY = 5
t1[5] = "POINT_CAPTURED_BY_ENEMY"
self.POINT_CAPTURING_BY_ENEMY = 6
t1[6] = "POINT_CAPTURING_BY_ENEMY"
self.POINT_CAPTURED_BY_TEAM = 7
t1[7] = "POINT_CAPTURED_BY_TEAM"

local t4 = {
    [self.GENERIC] = {
        title = "Ping",
        image = BedwarsImageId.INDICATOR_ICON,
        color = Color3.fromRGB(255, 255, 255),
        sound = GameSound.PING
    },
    [self.HELP] = {
        title = "Help",
        slot = 1,
        image = BedwarsImageId.FLAG_ICON,
        color = Color3.fromRGB(173, 255, 209),
        sound = GameSound.PING_HELP
    },
    [self.ATTACK] = {
        title = "Attack",
        slot = 2,
        image = BedwarsImageId.SWORD_ICON,
        color = Color3.fromRGB(255, 242, 150),
        sound = GameSound.PING_ATTACK
    },
    [self.DANGER] = {
        title = "Danger",
        slot = 3,
        image = BedwarsImageId.DIAMOND_CAUTION_ICON,
        sound = GameSound.PING_DANGER,
        color = Color3.fromRGB(255, 148, 148)
    },
    [self.ON_MY_WAY] = {
        title = "On my way",
        slot = 4,
        image = BedwarsImageId.DOWN_ON_LINE_ICON,
        color = Color3.fromRGB(140, 176, 255),
        sound = GameSound.PING_HELP
    },
    [self.POINT_CAPTURED_BY_ENEMY] = {
        title = "Point Captured By Enemy Team",
        image = BedwarsImageId.INDICATOR_ICON,
        color = Color3.fromRGB(247, 0, 0),
        sound = GameSound.PING_DANGER
    },
    [self.POINT_CAPTURING_BY_ENEMY] = {
        title = "On my way",
        image = BedwarsImageId.FLAG_ICON,
        color = Color3.fromRGB(255, 0, 0),
        sound = GameSound.PING_HELP
    },
    [self.POINT_CAPTURED_BY_TEAM] = {
        title = "Point Captured",
        image = BedwarsImageId.INDICATOR_ICON,
        color = Color3.fromRGB(0, 255, 18),
        sound = GameSound.PING
    }
}

return {
    PING_SLOTS = 4,
    PingType = self,
    Pings = t4,
    getPingFromSlot = function(p1) -- line: 84
        -- upvalues: v1 (copy), self (copy), t4 (copy)
        local v3

        for v4, v5 in (v1.entries(t4)) do
            local _ = v4 - 1
            local _ = v5[1]

            if v5[2].slot == p1 == true then
                v3 = v5
                break
            end

            v3 = nil
        end

        if v3 then
            return {
                pingType = v3[1],
                data = v3[2]
            }
        end

        return {
            pingType = self.GENERIC,
            data = t4[self.GENERIC]
        }
    end
}
