-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Empty = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local ClanProfilePageLayout = RuntimeLib.import(script, script.Parent.Parent, "clan-profile-page-layout").ClanProfilePageLayout
local ClanProfileInviteInput = RuntimeLib.import(script, script.Parent, "clan-profile-invite-input").ClanProfileInviteInput
local ClanProfileInviteTabs = RuntimeLib.import(script, script.Parent, "clan-profile-invite-tabs").ClanProfileInviteTabs
local ClanProfileInviteOutgoingInvites = RuntimeLib.import(script, script.Parent, "outgoing-invites", "clan-profile-invite-outgoing-invites").ClanProfileInviteOutgoingInvites
local ClanProfileInvitePlayersInServer = RuntimeLib.import(script, script.Parent, "players-in-server", "clan-profile-invite-players-in-server").ClanProfileInvitePlayersInServer

local function v1(_, p2) -- line: 11
    -- upvalues: Empty (copy), src (copy), ClanProfilePageLayout (copy), ClanProfileInviteInput (copy), ClanProfileInviteTabs (copy), ClanProfileInviteOutgoingInvites (copy), ClanProfileInvitePlayersInServer (copy)
    local v2, v3 = p2.useState(0)
    local t1 = {
        Title = "INVITE TO CLAN"
    }
    local t2 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 12)
        }),
        src.createElement(ClanProfileInviteInput, {
            Size = UDim2.new(1, 0, 0, 40)
        }),
        src.createElement(ClanProfileInviteTabs, {
            AppId = "ClanProfileInviteTabs",
            subTab = v2,
            setSubTab = v3
        })
    }
    local v4 = #t2
    local t3 = {
        Size = UDim2.new(1, 0, 1, -82)
    }
    local t4 = {}
    local v5 = #t4
    local v6 = v2 == 0 and src.createElement(ClanProfileInvitePlayersInServer)

    if v6 then
        t4[v5 + 1] = v6
    end

    local v7 = #t4
    local v8 = v2 == 1 and src.createElement(ClanProfileInviteOutgoingInvites, {
        AppId = "ClanProfileInviteOutgoingInvites"
    })

    if v8 then
        t4[v7 + 1] = v8
    end

    t2[v4 + 1] = src.createElement(Empty, t3, t4)

    return src.createElement(ClanProfilePageLayout, t1, t2)
end

return {
    ClanProfileInviteTab = src2.new(src)(v1)
}
