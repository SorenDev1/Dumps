-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, ButtonComponent, DeviceUtil, Empty = out.AutoCanvasScrollingFrame, out.ButtonComponent, out.DeviceUtil, out.Empty
local ScaleComponent, StringUtil, WidgetComponent = out.ScaleComponent, out.StringUtil, out.WidgetComponent
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local CustomMatchHostPanelTab = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "global", "creative", "custom-match", "host-panel", "custom-match-host-panel-tabs").CustomMatchHostPanelTab
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local ClanMemberRank = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-member").ClanMemberRank
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local ClanProfileAuctionTab = RuntimeLib.import(script, script.Parent, "auction-tab", "clan-auction-tab").ClanProfileAuctionTab
local ClanAuditLogTab = RuntimeLib.import(script, script.Parent, "audit-log-tab", "clan-audit-log-tab").ClanAuditLogTab
local ClanProfileChatTab = RuntimeLib.import(script, script.Parent, "chat-tab", "clan-profile-chat-tab").ClanProfileChatTab
local ClanProfileGeneralTab = RuntimeLib.import(script, script.Parent, "general-tab", "clan-profile-general-tab").ClanProfileGeneralTab
local ClanProfileInviteTab = RuntimeLib.import(script, script.Parent, "invite-tab", "clan-profile-invite-tab").ClanProfileInviteTab
local ClanProfileManagementTab = RuntimeLib.import(script, script.Parent, "management-tab", "clan-profile-management-tab").ClanProfileManagementTab
local ClanProfileMembersTab = RuntimeLib.import(script, script.Parent, "members-tab", "clan-profile-members-tab").ClanProfileMembersTab
local ClanProfileShopTab = RuntimeLib.import(script, script.Parent, "shop-tab", "clan-profile-shop-tab").ClanProfileShopTab
local ClanProfileUpgradesTab = RuntimeLib.import(script, script.Parent, "upgrades-tab", "clan-profile-upgrades-tab").ClanProfileUpgradesTab
local ClanWarTab = RuntimeLib.import(script, script.Parent, "war-tab", "clan-war-tab").ClanWarTab
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.GENERAL = 1
t1[1] = "GENERAL"
self.MEMBERS = 2
t1[2] = "MEMBERS"
self.SHOP = 3
t1[3] = "SHOP"
self.CHAT = 4
t1[4] = "CHAT"
self.AUCTION = 5
t1[5] = "AUCTION"
self.UPGRADES = 6
t1[6] = "UPGRADES"
self.WAR = 7
t1[7] = "WAR"
self.INVITE = 8
t1[8] = "INVITE"
self.MANAGEMENT = 9
t1[9] = "MANAGEMENT"
self["AUDIT LOG"] = 10
t1[10] = "AUDIT LOG"

local function v3(p1, p2) -- line: 58
    -- upvalues: Flamework (copy), AutoCanvasScrollingFrame (copy), ButtonComponent (copy), DeviceUtil (copy), Empty (copy), ScaleComponent (copy), StringUtil (copy), WidgetComponent (copy), KnitClient (copy), v1 (copy), src (copy), CustomMatchHostPanelTab (copy), BedwarsAppIds (copy), ClanMemberRank (copy), Theme (copy), ClanProfileAuctionTab (copy), ClanAuditLogTab (copy), ClanProfileChatTab (copy), ClanProfileGeneralTab (copy), ClanProfileInviteTab (copy), ClanProfileManagementTab (copy), ClanProfileMembersTab (copy), ClanProfileShopTab (copy), ClanProfileUpgradesTab (copy), ClanWarTab (copy), self (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v4, v5 = useState(p1.tab or self.GENERAL)
    local v6, v7 = useState(nil)
    local v8 = p1.store.Clans.myClanId ~= p1.ClanId
    local t4 = {
        self.GENERAL,
        self.MEMBERS
    }

    useEffect(function() -- line: 65
        -- upvalues: p1 (copy), v7 (copy), v8 (copy), DeviceUtil (copy), KnitClient (copy)
        if p1.store.Clans.myClanId ~= p1.ClanId or v8 then
            if not DeviceUtil.isHoarceKat() then
                v7((KnitClient.Controllers.ClanController:fetchClanGuestDisplay(p1.ClanId)))
            end
        elseif p1.store.Clans.myClan then
            v7(p1.store.Clans.myClan)
        elseif not DeviceUtil.isHoarceKat() then
            KnitClient.Controllers.ClanController:getMyClanProfileData():andThen(function(p3) -- line: 73
                -- upvalues: v7 (copy)
                return v7(p3)
            end)
        end
    end, {})

    local t5 = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = Theme.widgetSize
    }
    local t6 = {
        src.createElement(ScaleComponent, {
            MaximumSize = Vector2.new(Theme.widgetSize.X.Offset * 1.3, Theme.widgetSize.Y.Offset * 1.3),
            ScreenPadding = Vector2.new(24, 24)
        })
    }
    local v10 = #t6
    local t7 = {
        ClipsDescendents = false,
        Title = "Clan Profile",
        AppId = p1.AppId,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        OnClose = function() -- OnClose | line: 107
            -- upvalues: p1 (copy), Flamework (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(p1.AppId)
        end,
        ContentUIPadding = src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 0),
            PaddingBottom = UDim.new(0, 0),
            PaddingLeft = UDim.new(0, 0),
            PaddingRight = UDim.new(0, 0)
        })
    }
    local t8 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            SortOrder = "LayoutOrder"
        })
    }
    local v11 = #t8
    local t9 = {
        LayoutOrder = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(0.2, 1),
        BackgroundColor3 = Theme.backgroundTertiary
    }
    local t10 = {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 15),
            PaddingBottom = UDim.new(0, 15)
        })
    }
    local v12 = #t10
    local v13 = v1.entries(self)

    local function v14(p4, p5) -- line: 138
        -- upvalues: p1 (copy), v4 (copy), v5 (copy), t4 (copy), v8 (copy), StringUtil (copy), src (copy), CustomMatchHostPanelTab (copy), ClanMemberRank (copy), self (copy)
        local v15 = p4[1]
        local v16 = p4[2]

        if v8 and table.find(t4, v16) == nil then
            return nil
        end

        if v16 == self.INVITE then
            local v17 = not p1.store.Clans.myClanMember

            if not v17 then
                local myClanMember = p1.store.Clans.myClanMember

                if myClanMember ~= nil then
                    myClanMember = myClanMember.rank
                end

                v17 = myClanMember < ClanMemberRank.OFFICER
            end

            if v17 then
                return nil
            end
        elseif v16 == self.MANAGEMENT then
            local v18 = not p1.store.Clans.myClanMember

            if not v18 then
                local myClanMember = p1.store.Clans.myClanMember

                if myClanMember ~= nil then
                    myClanMember = myClanMember.rank
                end

                v18 = myClanMember < ClanMemberRank.ADMIN
            end

            if v18 then
                return nil
            end
        end

        return src.createElement(CustomMatchHostPanelTab, {
            Name = StringUtil.capitalizeFirstLetter(string.lower(v15)),
            Tab = v16,
            ActiveTab = v4,
            SetTab = v5,
            LayoutOrder = v16,
            GamepadShouldAutoSelect = p5 == 0
        })
    end

    local t11 = {}
    local n1 = 0

    for v19, v20 in v13 do
        local v21 = v14(v20, v19 - 1, v13)

        if v21 ~= nil then
            n1 += 1
            t11[n1] = v21
        end
    end

    local t12 = {
        ScrollingFrameProps = {
            Name = "Tabs",
            LayoutOrder = 2,
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0.8, -5)
        }
    }
    local t13 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            HorizontalAlignment = "Center",
            Padding = UDim.new(0, 10)
        })
    }
    local v22 = #t13

    for v23, v24 in t11 do
        t13[v22 + v23] = v24
    end

    t10[v12 + 1] = src.createElement(AutoCanvasScrollingFrame, t12, t13)

    local v25

    if v8 then
        v25 = p1.store.Clans.incomingClanInvites[p1.ClanId]
        v25 = v25 and src.createElement(ButtonComponent, {
            Text = "Join Clan",
            AnchorPoint = Vector2.new(0.5, 1),
            Position = UDim2.fromScale(0.5, 1),
            BackgroundColor3 = Theme.backgroundSuccess,
            OnClick = function() -- OnClick | line: 221
                -- upvalues: p1 (copy), KnitClient (copy)
                KnitClient.Controllers.ClanController:clanInviteDecision(p1.ClanId, true)
            end
        })
    else
        v25 = v8
    end

    local t15 = {
        Size = UDim2.fromScale(1, 0.2),
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.fromScale(0, 1)
    }
    local t16 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            HorizontalAlignment = "Center",
            VerticalAlignment = "Bottom",
            Padding = UDim.new(0.05, 0)
        })
    }
    local v26 = #t16

    if v25 then
        t16[v26 + 1] = v25
    end

    local v27 = #t16
    local v28

    if v8 then
        v28 = p1.store.Clans.incomingClanInvites[p1.ClanId]
        v28 = v28 and src.createElement(ButtonComponent, {
            Text = "Deny Clan",
            AnchorPoint = Vector2.new(0.5, 1),
            Position = UDim2.fromScale(0.5, 1),
            BackgroundColor3 = Theme.backgroundError,
            OnClick = function() -- OnClick | line: 257
                -- upvalues: p1 (copy), KnitClient (copy)
                KnitClient.Controllers.ClanController:clanInviteDecision(p1.ClanId, false)
            end
        })
    else
        v28 = v8
    end

    if v28 then
        t16[v27 + 1] = v28
    end

    local v29 = #t16

    t16[v29 + 1] = src.createElement(ButtonComponent, {
        Text = "Search Clans",
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.fromScale(0.5, 1),
        BackgroundColor3 = Theme.backgroundSecondary,
        OnClick = function() -- OnClick | line: 272
            -- upvalues: Flamework (copy), BedwarsAppIds (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.CLAN_MENU, {})
        end
    })

    local v30 = not v8 and src.createElement(ButtonComponent, {
        Text = "Leave Clan",
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.fromScale(0.5, 1),
        BackgroundColor3 = Theme.backgroundSecondary,
        OnClick = function() -- OnClick | line: 281
            -- upvalues: KnitClient (copy)
            KnitClient.Controllers.ClanController:leaveClan()
        end
    })

    if v30 then
        t16[v29 + 2] = v30
    end

    t10.SidebarActionButtons = src.createElement(Empty, t15, t16)
    t8.Sidebar = src.createElement("Frame", t9, t10)

    local t18 = {
        LayoutOrder = 2,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.8, 1)
    }
    local t19 = {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 15),
            PaddingLeft = UDim.new(0.06, 0),
            PaddingRight = UDim.new(0.06, 0)
        })
    }
    local v31 = #t19
    local v32 = v4 == self.GENERAL and v6 and src.createElement(ClanProfileGeneralTab, {
        Clan = v6,
        GuestView = v8,
        store = p1.store
    })

    if v32 then
        t19[v31 + 1] = v32
    end

    local v33 = #t19
    local v34 = v4 == self.MEMBERS and v6 and src.createElement(ClanProfileMembersTab, {
        ClanId = p1.ClanId,
        Members = v6.members,
        store = p1.store
    })

    if v34 then
        t19[v33 + 1] = v34
    end

    local v35 = #t19
    local v36 = v4 == self.CHAT and v6 and src.createElement(ClanProfileChatTab, {
        ClanId = p1.ClanId
    })

    if v36 then
        t19[v35 + 1] = v36
    end

    local v37 = #t19
    local v38 = v4 == self.SHOP and p1.store.Clans.myClanMember and src.createElement(ClanProfileShopTab, {
        Clan = p1.store.Clans.myClan or v6,
        store = p1.store
    })

    if v38 then
        t19[v37 + 1] = v38
    end

    local v39 = #t19
    local v40 = v4 == self.AUCTION and p1.store.Clans.myClanMember and src.createElement(ClanProfileAuctionTab, {
        Clan = p1.store.Clans.myClan or v6,
        store = p1.store
    })

    if v40 then
        t19[v39 + 1] = v40
    end

    local v41 = #t19
    local v42 = v4 == self.UPGRADES and p1.store.Clans.myClanMember and src.createElement(ClanProfileUpgradesTab, {
        Clan = p1.store.Clans.myClan or v6,
        store = p1.store
    })

    if v42 then
        t19[v41 + 1] = v42
    end

    local v43 = #t19
    local v44 = v4 == self.WAR and p1.store.Clans.myClanMember and src.createElement(ClanWarTab, {
        store = p1.store
    })

    if v44 then
        t19[v43 + 1] = v44
    end

    local v45 = #t19
    local v46 = v4 == self.INVITE and p1.store.Clans.myClanMember and src.createElement(ClanProfileInviteTab)

    if v46 then
        t19[v45 + 1] = v46
    end

    local v47 = #t19
    local v48 = v4 == self.MANAGEMENT and p1.store.Clans.myClanMember and src.createElement(ClanProfileManagementTab, {
        Clan = p1.store.Clans.myClan or v6,
        store = p1.store
    })

    if v48 then
        t19[v47 + 1] = v48
    end

    local v49 = #t19
    local myClanMember

    if v4 == self["AUDIT LOG"] then
        myClanMember = p1.store.Clans.myClanMember

        if myClanMember then
            myClanMember = p1.store.Clans.myClanMember.rank >= 2 and src.createElement(ClanAuditLogTab, {
                store = p1.store
            })
        end
    else
        myClanMember = false
    end

    if myClanMember then
        t19[v49 + 1] = myClanMember
    end

    t8[v11 + 1] = src.createElement(Empty, t18, t19)
    t6[v10 + 1] = src.createElement(WidgetComponent, t7, t8)

    return src.createElement("Frame", t5, t6)
end

return {
    ClanProfileTab = self,
    ClanProfileCore = src2.new(src)(v3)
}
