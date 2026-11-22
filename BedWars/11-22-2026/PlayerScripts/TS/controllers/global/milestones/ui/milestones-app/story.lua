-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local MilestoneRewards = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "milestones", "milestones").MilestoneRewards
local PlayerLevelUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player-level", "player-level-util").PlayerLevelUtil
local MilestonesApp = RuntimeLib.import(script, script.Parent, "milestones-app").MilestonesApp

return function(p1) -- line: 9
    -- upvalues: src (copy), CreateRoduxApp (copy), ClientStore (copy), MilestoneRewards (copy), PlayerLevelUtil (copy), MilestonesApp (copy)
    ClientStore:dispatch({
        type = "BedwarsSetSome",
        data = {
            playerLevel = 17,
            playerLevelTotalExperience = PlayerLevelUtil.levelSystem:getTotalExperienceForLevel(17),
            milestoneRewardsClaimed = { MilestoneRewards[2].id }
        }
    })

    local v1 = CreateRoduxApp("MilestonesApp", MilestonesApp, {}, {}, {
        Parent = p1
    })

    return function() -- line: 21
        -- upvalues: v1 (copy), src (copy)
        src.unmount(v1)
    end
end
