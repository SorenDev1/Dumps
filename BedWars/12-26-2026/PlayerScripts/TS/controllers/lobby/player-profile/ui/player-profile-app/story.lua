-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "lobby", "out")
local PartyInvitesReducer, PartyReducer = out.PartyInvitesReducer, out.PartyReducer
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "rodux", "src")
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local ClansReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "clan-reducer").ClansReducer
local EventReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "event-reducer").EventReducer
local BedwarsReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "bedwars-reducer").BedwarsReducer
local DummyProfileData = RuntimeLib.import(script, script.Parent.Parent, "dummy-player-profile-data").DummyProfileData
local v1 = RuntimeLib.import(script, script.Parent, "player-profile-app")
local PlayerProfileApp, PlayerProfileTab = v1.PlayerProfileApp, v1.PlayerProfileTab

return function(p1) -- line: 16
    -- upvalues: PartyInvitesReducer (copy), PartyReducer (copy), src (copy), src2 (copy), CreateRoduxApp (copy), ClansReducer (copy), EventReducer (copy), BedwarsReducer (copy), DummyProfileData (copy), PlayerProfileApp (copy), PlayerProfileTab (copy)
    src2.Store.new(src2.combineReducers({
        Bedwars = BedwarsReducer,
        Party = PartyReducer,
        PartyInvites = PartyInvitesReducer,
        Clans = ClansReducer,
        Event = EventReducer
    }))

    local v2 = CreateRoduxApp("PlayerProfileApp", PlayerProfileApp, {
        AppId = "PlayerProfile",
        ProfileData = DummyProfileData,
        DefaultTab = PlayerProfileTab.ACHIEVEMENTS
    }, {}, {
        Parent = p1
    })

    return function() -- line: 52
        -- upvalues: v2 (copy), src (copy)
        src.unmount(v2)
    end
end
