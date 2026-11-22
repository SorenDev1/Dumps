-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local OfflinePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").OfflinePlayerUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local TrackType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "stat-tracking", "stat-tracking").TrackType
local PlayerHighlightsWrapper = RuntimeLib.import(script, script.Parent, "player-highlights").PlayerHighlightsWrapper

return function(p1) -- line: 8
    -- upvalues: OfflinePlayerUtil (copy), src (copy), CreateRoduxApp (copy), TrackType (copy), PlayerHighlightsWrapper (copy)
    local v1 = CreateRoduxApp("PlayerHighlights", PlayerHighlightsWrapper, {
        cards = {
            {
                amount = 33,
                trackType = TrackType.BLOCKBREAKS,
                player = OfflinePlayerUtil.Dummy.Asen
            },
            {
                amount = 420,
                trackType = TrackType.DAMAGE,
                player = OfflinePlayerUtil.Dummy.oiogy
            },
            {
                amount = 7,
                trackType = TrackType.KILLS,
                player = OfflinePlayerUtil.Dummy.Bryan3838
            }
        }
    }, {}, {
        Parent = p1
    })

    return function() -- line: 26
        -- upvalues: v1 (copy), src (copy)
        return src.unmount(v1)
    end
end
