-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local RankDivision = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-division").RankDivision
local RankedProgressBarCore = RuntimeLib.import(script, script.Parent, "ranked-progress-bar-core").RankedProgressBarCore

return function(p1) -- line: 7
    -- upvalues: src (copy), CreateRoduxApp (copy), RankDivision (copy), RankedProgressBarCore (copy)
    local v1 = CreateRoduxApp("RankedProgressBarApp", RankedProgressBarCore, {
        RankChangeData = {
            rpDelta = 0,
            rankVisible = true,
            matchesPlayed = 10,
            demotionShieldActive = true,
            oldDivision = {
                rankPoints = 0,
                division = RankDivision.DIAMOND_3
            },
            newDivision = {
                rankPoints = 0,
                division = RankDivision.DIAMOND_3
            }
        }
    }, {}, {
        Parent = p1
    })

    return function() -- line: 27
        -- upvalues: v1 (copy), src (copy)
        src.unmount(v1)
    end
end
