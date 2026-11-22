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

        local v20 = table.create(#v18)

        for v21, v22 in v18 do
            local _ = v21 - 1

            v20[v21] = v22.offlinePlayer.userId
        end

        OfflinePlayerUtil.getOfflinePlayersByUserIds(v20):andThen(function(p4) -- line: 99
            -- upvalues: t2 (copy)
            for v23, v24 in p4 do
                local _ = v23 - 1
                local v26 = t2[tostring(v24.userId)]

                if v26 then
                    local v27 = tostring(v24.userId)
                    local t4 = {}

                    for v28, v29 in v26 do
                        t4[v28] = v29
                    end

                    t4.offlinePlayer = v24
                    t2[v27] = t4
                end
            end
        end)

        local function v30(_, p6) -- line: 119
            -- upvalues: t3 (copy), p1 (copy), MapUtil (copy)
            local activeClanWar = p1.store.Clans.activeClanWar

            if activeClanWar ~= nil then
                activeClanWar = activeClanWar.missionsCompleted
            end

            if activeClanWar == nil then
                activeClanWar = {}
            end

            local v31 = MapUtil.keys(activeClanWar)

            local function v32(p7) -- line: 130
                return string.split(p7, "-")[1]
            end

            local v33 = table.create(#v31)

            for v34, v35 in v31 do
                local _ = v34 - 1

                v33[v34] = v32(v35)
            end

            local t5 = {}
            local n1 = 0

            for v36, v37 in v33 do
                local _ = v36 - 1

                if v37 == p6 == true then
                    n1 += 1
                    t5[n1] = v37
                end
            end

            t3[p6] = #t5
        end

        for v39, v40 in t2 do
            v30(v40, v39, t2)
        end

        local v41 = v1.values(t2)

        local function v42(p8, p9) -- line: 160
            return string.lower(p8.offlinePlayer.displayName) < string.lower(p9.offlinePlayer.displayName)
        end

        table.sort(v41, v42)
        v4(v41)
        v6(v41)
        v8(t3)
    end, { p1.Members })

    local v43 = p1.store.Clans.myClanId == p1.ClanId and p1.store.Clans.myClanMember and p1.store.Clans.myClanMember.rank >= ClanMemberRank.ADMIN

    if v43 == nil then
        v43 = false
    end

    local function v44(p10, p11) -- line: 177
        -- upvalues: v3 (copy), v6 (copy)
        if p10 == "" then
            v6(v3)

            return nil
        end

        local t6 = {}
        local n2 = 0

        for v45, v46 in v3 do
            local _ = v45 - 1
            local displayName = v46.offlinePlayer.displayName
            local v47 = table.find(p11, displayName) ~= nil

            if not v47 then
                local name = v46.offlinePlayer.name

                v47 = table.find(p11, name) ~= nil
            end

            if v47 == true then
                n2 += 1
                t6[n2] = v46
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
    local v48 = #t8
    local t9 = {
        Size = UDim2.new(0.95, 0, 0.08, 0)
    }

    local function v49(p12, p13) -- line: 221
        table.insert(p12, {
            key = p13.offlinePlayer.displayName,
            aliases = { p13.offlinePlayer.name }
        })

        return p12
    end

    local v50 = {}

    for i = 1, #v3 do
        v50 = v49(v50, v3[i], i - 1, v3)
    end

    t9.Items = v50
    t9.InputText = ""
    t9.OnTextChange = v44
    t9.PlaceHolderText = "Search Member"
    t9.LayoutOrder = 2
    t8[v48 + 1] = src.createElement(AutoCompleteSearchbar, t9)

    local t11 = {
        LayoutOrder = 3,
        Size = UDim2.new(0.95, 0, 0.08, 0)
    }
    local t12 = {}
    local v51 = #t12
    local v52 = v1.values(ClanMemberDisplay)

    local function v53(p14) -- line: 250
        -- upvalues: src (copy), ToggleButton (copy)
        return src.createElement(ToggleButton, {
            Value = p14,
            Text = string.upper(table.concat(string.split(p14, "_"), " "))
        })
    end

    local v54 = table.create(#v52)

    for v55, v56 in v52 do
        v54[v55] = v53(v56, v55 - 1, v52)
    end

    local t13 = {
        Value = v11,
        OnChange = function(p15) -- OnChange | line: 264
            -- upvalues: v12 (copy)
            return v12(p15)
        end
    }
    local t14 = {}
    local v57 = #t14

    for v58, v59 in v54 do
        t14[v57 + v58] = v59
    end

    t12[v51 + 1] = src.createElement(ToggleButtonGroup, t13, t14)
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
    local v60 = #t16

    local function v61(p16) -- line: 292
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

    local v62 = table.create(#v9)

    for v63, v64 in v9 do
        v62[v63] = v61(v64, v63 - 1, v9)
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
    local v65 = #t19

    for v66, v67 in v62 do
        t19[v65 + v66] = v67
    end

    t16[v60 + 1] = src.createElement(Empty, t18, t19)
    t8.TableColumnHeaders = src.createElement(Empty, t15, t16)

    local function v68(p17, p18) -- line: 337
        -- upvalues: p1 (copy), v7 (copy), v9 (copy), v11 (copy), v43 (ref), src (copy), ClanProfileMembersRow (copy)
        local t20 = {
            Columns = v9,
            ClanMember = p17,
            AdminView = v43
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

        local v70 = v7[tostring(p17.offlinePlayer.userId)]

        t20.missionProgressCount = if v70 == nil then 0 else v70

        return src.createElement(ClanProfileMembersRow, t20)
    end

    local v71 = table.create(#v5)

    for v72, v73 in v5 do
        v71[v72] = v68(v73, v72 - 1, v5)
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
    local v74 = #t22

    for v75, v76 in v71 do
        t22[v74 + v75] = v76
    end

    t8[v48 + 2] = src.createElement(AutoCanvasScrollingFrame, t21, t22)

    return src.createElement(ClanProfilePageLayout, t7, t8)
end

return {
    ClanProfileMembersTab = src2.new(src)(v2)
}
