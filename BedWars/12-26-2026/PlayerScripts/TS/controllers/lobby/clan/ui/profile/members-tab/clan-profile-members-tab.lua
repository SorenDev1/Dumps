-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local MapUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "data-structure", "out").MapUtil
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, ColorUtil, Empty, OfflinePlayerUtil = out.AutoCanvasScrollingFrame, out.ColorUtil, out.Empty, out.OfflinePlayerUtil
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local AutoCompleteSearchbar = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "auto-complete-searchbar").AutoCompleteSearchbar
local ToggleButton = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "settings", "button-group", "toggle-button").ToggleButton
local ToggleButtonGroup = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "settings", "button-group", "toggle-button-group").ToggleButtonGroup
local ClanMemberRank = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-member").ClanMemberRank
local ClanProfilePageLayout = RuntimeLib.import(script, script.Parent.Parent, "clan-profile-page-layout").ClanProfilePageLayout
local ClanMemberDisplay = RuntimeLib.import(script, script.Parent, "clan-member-display").ClanMemberDisplay
local ClanProfileMembersRow = RuntimeLib.import(script, script.Parent, "clan-profile-members-row").ClanProfileMembersRow

local function v2(p1, p2) -- line: 19
    -- upvalues: MapUtil (copy), AutoCanvasScrollingFrame (copy), ColorUtil (copy), Empty (copy), OfflinePlayerUtil (copy), v1 (copy), src (copy), AutoCompleteSearchbar (copy), ToggleButton (copy), ToggleButtonGroup (copy), ClanMemberRank (copy), ClanProfilePageLayout (copy), ClanMemberDisplay (copy), ClanProfileMembersRow (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v3, v4 = useState({})
    local v5, v6 = useState({})
    local v7, v8 = useState({})
    local v9, v10 = useState({
        {
            text = "Player",
            width = 0.275
        },
        {
            text = "Rank",
            width = 0.125
        },
        {
            text = "Level",
            width = 0.15
        },
        {
            text = "Season Rank",
            width = 0.15
        },
        {
            text = "Total Wins",
            width = 0.15
        },
        {
            text = "",
            width = 0.15
        }
    })
    local v11, v12 = useState(ClanMemberDisplay.STATS)
    local v13 = (#v9 - 1) * 0.05 / #v9

    useEffect(function() -- line: 47
        -- upvalues: v9 (copy), v10 (copy), v11 (copy), ClanMemberDisplay (copy)
        if v11 == ClanMemberDisplay.STATS then
            v9[3].text = "Level"
            v9[3].width = 0.15
            v9[4].text = "Season Rank"
            v9[4].width = 0.15
            v9[5].text = "Total Wins"
            v9[5].width = 0.15
        elseif v11 == ClanMemberDisplay.CLAN_WAR then
            v9[3].text = "Missions Completed"
            v9[3].width = 0.45
            v9[4].text = ""
            v9[5].text = ""
            v9[4].width = 0
            v9[5].width = 0
        else
            v9[3].text = "Contribution"
            v9[3].width = 0.15
            v9[4].text = "Daily Cont."
            v9[4].width = 0.15
            v9[5].text = "Weekly Cont."
            v9[5].width = 0.15
        end

        v10(v9)
    end, { v11 })
    useEffect(function() -- line: 73
        -- upvalues: p1 (copy), v4 (copy), v6 (copy), v8 (copy), MapUtil (copy), OfflinePlayerUtil (copy), v1 (copy)
        local t1 = {}
        local v14 = #t1

        for v15, v16 in p1.Members do
            v14 += 1
            t1[v14] = { v15, v16 }
        end

        local t2 = {}

        for _, v17 in t1 do
            t2[v17[1]] = v17[2]
        end

        local t3 = {}
        local v18 = v1.values(t2)

        local function v19(p3) -- line: 89
            return p3.offlinePlayer.userId
        end

        local v21 = table.create(#v18)

        for v22, v23 in v18 do
            local _ = v22 - 1

            v21[v22] = v23.offlinePlayer.userId
        end

        OfflinePlayerUtil.getOfflinePlayersByUserIds(v21):andThen(function(p4) -- line: 99
            -- upvalues: t2 (copy)
            for v24, v25 in p4 do
                local _ = v24 - 1
                local v27 = t2[tostring(v25.userId)]

                if v27 then
                    local v28 = tostring(v25.userId)
                    local t4 = {}

                    for v29, v30 in v27 do
                        t4[v29] = v30
                    end

                    t4.offlinePlayer = v25
                    t2[v28] = t4
                end
            end
        end)

        local function v31(_, p6) -- line: 119
            -- upvalues: t3 (copy), p1 (copy), MapUtil (copy)
            local activeClanWar = p1.store.Clans.activeClanWar

            if activeClanWar ~= nil then
                activeClanWar = activeClanWar.missionsCompleted
            end

            if activeClanWar == nil then
                activeClanWar = {}
            end

            local v32 = MapUtil.keys(activeClanWar)

            local function v33(p7) -- line: 130
                return string.split(p7, "-")[1]
            end

            local v35 = table.create(#v32)

            for v36, v37 in v32 do
                local _ = v36 - 1

                v35[v36] = v33(v37)
            end

            local t5 = {}
            local n1 = 0

            for v38, v39 in v35 do
                local _ = v38 - 1

                if v39 == p6 == true then
                    n1 += 1
                    t5[n1] = v39
                end
            end

            t3[p6] = #t5
        end

        for v41, v42 in t2 do
            v31(v42, v41, t2)
        end

        local v43 = v1.values(t2)

        local function v44(p8, p9) -- line: 160
            return string.lower(p8.offlinePlayer.displayName) < string.lower(p9.offlinePlayer.displayName)
        end

        table.sort(v43, v44)
        v4(v43)
        v6(v43)
        v8(t3)
    end, { p1.Members })

    local v45 = p1.store.Clans.myClanId == p1.ClanId and p1.store.Clans.myClanMember and p1.store.Clans.myClanMember.rank >= ClanMemberRank.ADMIN

    if v45 == nil then
        v45 = false
    end

    local function v46(p10, p11) -- line: 177
        -- upvalues: v3 (copy), v6 (copy)
        if p10 == "" then
            v6(v3)

            return nil
        end

        local t6 = {}
        local n2 = 0

        for v47, v48 in v3 do
            local _ = v47 - 1
            local displayName = v48.offlinePlayer.displayName
            local v49 = table.find(p11, displayName) ~= nil

            if not v49 then
                local name = v48.offlinePlayer.name

                v49 = table.find(p11, name) ~= nil
            end

            if v49 == true then
                n2 += 1
                t6[n2] = v48
            end
        end

        v6(t6)
    end

    local t7 = {
        Title = "MEMBERS"
    }
    local t8 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Left",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 10)
        })
    }
    local v50 = #t8
    local t9 = {
        Size = UDim2.new(0.95, 0, 0.08, 0)
    }

    local function v51(p12, p13) -- line: 221
        table.insert(p12, {
            key = p13.offlinePlayer.displayName,
            aliases = { p13.offlinePlayer.name }
        })

        return p12
    end

    local v52 = {}

    for i = 1, #v3 do
        v52 = v51(v52, v3[i], i - 1, v3)
    end

    t9.Items = v52
    t9.InputText = ""
    t9.OnTextChange = v46
    t9.PlaceHolderText = "Search Member"
    t9.LayoutOrder = 2
    t8[v50 + 1] = src.createElement(AutoCompleteSearchbar, t9)

    local t11 = {
        LayoutOrder = 3,
        Size = UDim2.new(0.95, 0, 0.08, 0)
    }
    local t12 = {}
    local v53 = #t12
    local v54 = v1.values(ClanMemberDisplay)

    local function v55(p14) -- line: 250
        -- upvalues: src (copy), ToggleButton (copy)
        return src.createElement(ToggleButton, {
            Value = p14,
            Text = string.upper(table.concat(string.split(p14, "_"), " "))
        })
    end

    local v57 = table.create(#v54)

    for v58, v59 in v54 do
        v57[v58] = v55(v59, v58 - 1, v54)
    end

    local t13 = {
        Value = v11,
        OnChange = function(p15) -- OnChange | line: 264
            -- upvalues: v12 (copy)
            return v12(p15)
        end
    }
    local t14 = {}
    local v60 = #t14

    for v61, v62 in v57 do
        t14[v60 + v61] = v62
    end

    t12[v53 + 1] = src.createElement(ToggleButtonGroup, t13, t14)
    t8.ToggleMemberDisplayValues = src.createElement(Empty, t11, t12)

    local t15 = {
        LayoutOrder = 4,
        Size = UDim2.new(0.95, 0, 0, 20)
    }
    local t16 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 12)
        }),
        src.createElement("UIPadding", {
            PaddingLeft = UDim.new(0.03, 0),
            PaddingRight = UDim.new(0.03, 0)
        })
    }
    local v63 = #t16

    local function v64(p16) -- line: 292
        -- upvalues: v13 (copy), ColorUtil (copy), src (copy)
        local t17 = {
            Size = UDim2.new(p16.width - v13, 0, 1, 0)
        }
        local text = p16.text

        t17.Text = if text == "" or not text then "" else "<b>" .. p16.text .. "</b>"
        t17.TextScaled = true
        t17.RichText = true
        t17.Font = "Roboto"
        t17.TextColor3 = ColorUtil.WHITE
        t17.TextXAlignment = "Left"
        t17.TextYAlignment = "Bottom"
        t17.BackgroundTransparency = 1
        t17.LayoutOrder = 1

        return src.createElement("TextLabel", t17, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 18
            })
        })
    end

    local v66 = table.create(#v9)

    for v67, v68 in v9 do
        v66[v67] = v64(v68, v67 - 1, v9)
    end

    local t18 = {
        LayoutOrder = 2,
        Size = UDim2.new(1, 0, 1, 0)
    }
    local t19 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Left",
            VerticalAlignment = "Bottom",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.05, 0)
        })
    }
    local v69 = #t19

    for v70, v71 in v66 do
        t19[v69 + v70] = v71
    end

    t16[v63 + 1] = src.createElement(Empty, t18, t19)
    t8.TableColumnHeaders = src.createElement(Empty, t15, t16)

    local function v72(p17, p18) -- line: 337
        -- upvalues: p1 (copy), v7 (copy), v9 (copy), v11 (copy), v45 (ref), src (copy), ClanProfileMembersRow (copy)
        local t20 = {
            Columns = v9,
            ClanMember = p17,
            AdminView = v45
        }
        local userId = p17.offlinePlayer.userId
        local myClanMember = p1.store.Clans.myClanMember

        if myClanMember ~= nil then
            myClanMember = myClanMember.offlinePlayer.userId
        end

        t20.IsMyClanMemberRow = userId == myClanMember
        t20.Index = p18
        t20.DisplayDataType = v11
        t20.store = p1.store

        local v74 = v7[tostring(p17.offlinePlayer.userId)]

        t20.missionProgressCount = if v74 == nil then 0 else v74

        return src.createElement(ClanProfileMembersRow, t20)
    end

    local v76 = table.create(#v5)

    for v77, v78 in v5 do
        v76[v77] = v72(v78, v77 - 1, v5)
    end

    local t21 = {
        AdditionalSpace = 120,
        ScrollingFrameProps = {
            LayoutOrder = 5,
            Size = UDim2.new(1, 0, 0.84, -40)
        }
    }
    local t22 = {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 2),
            PaddingLeft = UDim.new(0, 2)
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Left",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 4)
        })
    }
    local v79 = #t22

    for v80, v81 in v76 do
        t22[v79 + v80] = v81
    end

    t8[v50 + 2] = src.createElement(AutoCanvasScrollingFrame, t21, t22)

    return src.createElement(ClanProfilePageLayout, t7, t8)
end

return {
    ClanProfileMembersTab = src2.new(src)(v2)
}
