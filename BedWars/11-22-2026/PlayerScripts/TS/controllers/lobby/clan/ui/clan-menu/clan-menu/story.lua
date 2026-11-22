-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local ClanMemberRank = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-member").ClanMemberRank
local ClanWarMedal = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-war", "clan-war-medals").ClanWarMedal
local ClanMenu = RuntimeLib.import(script, script.Parent, "clan-menu-core").ClanMenu
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

return function(p1) -- line: 10
    -- upvalues: src (copy), CreateRoduxApp (copy), ClientStore (copy), ClanMemberRank (copy), ClanWarMedal (copy), ClanMenu (copy), images (copy)
    local t1 = {
        contribution = 2346,
        dateJoined = 1,
        offlinePlayer = {
            name = "oiogy",
            userId = 123,
            displayName = "Sprux"
        },
        rank = ClanMemberRank.LEADER
    }
    local _ = {
        name = "Doms Clan",
        tag = "Dom",
        introduction = "string",
        level = 1,
        maxMembers = 10,
        image = images.locker.emotes.Event.lunar.lunar_tiger_builder_image,
        leader = t1,
        members = {
            ["123"] = t1
        },
        clanWar = {
            medals = {
                CLAN_WAR_60 = ClanWarMedal.GOLD
            }
        }
    }

    ClientStore:dispatch({
        type = "ClanInviteIncoming",
        clanInvite = {
            clanId = "1",
            clanName = "DOM DOBO CLAN",
            clanTag = "DOM",
            inviter = 2149384,
            targetUserId = 29348456,
            time = os.time() - 86400
        }
    })

    local v1 = CreateRoduxApp("ClanMenu", ClanMenu, {}, {}, {
        Parent = p1
    })

    return function() -- line: 53
        -- upvalues: v1 (copy), src (copy)
        return src.unmount(v1)
    end
end
