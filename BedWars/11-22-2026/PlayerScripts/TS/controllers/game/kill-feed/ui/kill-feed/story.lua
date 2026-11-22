-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local KillFeed = RuntimeLib.import(script, script.Parent, "kill-feed-app").KillFeed
local KillFeedCard = RuntimeLib.import(script, script.Parent, "kill-feed-card", "kill-feed-card").KillFeedCard

return function(p1) -- line: 9
    -- upvalues: Maid (copy), src (copy), BedwarsImageId (copy), ItemType (copy), KillFeed (copy), KillFeedCard (copy)
    local v1 = Maid.new()
    local t1 = {
        localPlayerIsKiller = true,
        multiKillCount = 6,
        killer = {
            name = "Spleenhook",
            teamId = "4"
        },
        victim = {
            name = "Luke",
            teamId = "1"
        },
        killIcons = { BedwarsImageId.killfeed.sword },
        killPayout = {
            [ItemType.IRON] = {
                amount = 354
            },
            [ItemType.EMERALD] = {
                amount = 35
            },
            [ItemType.DIAMOND] = {
                amount = 16
            }
        }
    }
    local t2 = {
        multiKillCount = 2,
        killer = {
            name = "Spleenhook_Spleenhook",
            teamId = "4"
        },
        victim = {
            name = "Sprux",
            teamId = "1"
        },
        killIcons = {
            BedwarsImageId.killfeed.sword,
            BedwarsImageId.SKULL_LINE_ICON
        }
    }
    local v2 = src.mount(src.createElement(KillFeed, {}, {
        src.createElement(KillFeedCard, {
            KillFeedData = t1
        }),
        src.createElement(KillFeedCard, {
            KillFeedData = t2
        })
    }), p1)

    task.delay(1, function() -- line: 55
        -- upvalues: p1 (copy), src (copy), BedwarsImageId (copy), KillFeedCard (copy)
        local t3 = {
            killer = {
                name = "Sprux",
                teamId = "1"
            },
            victim = {
                name = "Bryan3838",
                teamId = "2"
            },
            killIcons = { BedwarsImageId.killfeed.sword }
        }

        src.mount(src.createElement(KillFeedCard, {
            KillFeedData = t3
        }), p1:FindFirstChild("KillFeedContainer"))
    end)
    task.delay(2, function() -- line: 71
        -- upvalues: p1 (copy), src (copy), BedwarsImageId (copy), KillFeedCard (copy)
        local t4 = {
            killer = {
                name = "Spleenhook_Spleenhook",
                teamId = "3"
            },
            victim = {
                name = "Sprux",
                teamId = "1"
            },
            killIcons = { BedwarsImageId.killfeed.sword }
        }

        src.mount(src.createElement(KillFeedCard, {
            KillFeedData = t4
        }), p1:FindFirstChild("KillFeedContainer"))
    end)

    return function() -- line: 87
        -- upvalues: v1 (copy), v2 (copy), src (copy)
        src.unmount(v2)
        v1:DoCleaning()
    end
end
