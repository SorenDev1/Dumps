-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local DummyProfileData = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lobby", "player-profile", "dummy-player-profile-data").DummyProfileData
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local AchievementsApp = RuntimeLib.import(script, script.Parent, "achievements-app").AchievementsApp

return function(p1) -- line: 9
    -- upvalues: src (copy), DummyProfileData (copy), CreateRoduxApp (copy), ClientStore (copy), BedwarsAppIds (copy), AchievementsApp (copy)
    ClientStore:dispatch({
        type = "LobbySetProfileData",
        profileData = DummyProfileData
    })

    local v1 = CreateRoduxApp(BedwarsAppIds.Achievements, AchievementsApp, {}, {}, {
        Parent = p1
    })

    return function() -- line: 17
        -- upvalues: v1 (copy), src (copy)
        src.unmount(v1)
    end
end
