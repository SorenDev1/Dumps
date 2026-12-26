-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty, StringUtil, UILayers = out.ColorUtil, out.Empty, out.StringUtil, out.UILayers
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local MenuComponent = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "menu", "menu-component").MenuComponent
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local ClanMemberRank = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-member").ClanMemberRank
local ClanUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-util").ClanUtil
local ClanWarMissionPoolFactory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-war", "missions", "clan-war-mission-pool-factory").ClanWarMissionPoolFactory
local RankMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-meta").RankMeta
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local ClanMemberDisplay = RuntimeLib.import(script, script.Parent, "clan-member-display").ClanMemberDisplay

local function v2(p1, p2) -- line: 21
    -- upvalues: Flamework (copy), ColorUtil (copy), Empty (copy), StringUtil (copy), UILayers (copy), KnitClient (copy), v1 (copy), src (copy), MenuComponent (copy), BedwarsAppIds (copy), ClanMemberRank (copy), ClanUtil (copy), ClanWarMissionPoolFactory (copy), RankMeta (copy), Theme (copy), ClanMemberDisplay (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v3 = (#p1.Columns - 1) * 0.05 / #p1.Columns
    local v4, v5 = useState(0)
    local v6, v7 = useState(0)
    local v8, v9 = useState("--")
    local v10, v11 = useState(nil)
    local v12, v13 = useState("--")

    useEffect(function() -- line: 31
        -- upvalues: p1 (copy), v5 (copy), v7 (copy), v1 (copy), ClanUtil (copy)
        local myClan = p1.store.Clans.myClan

        if myClan ~= nil then
            myClan = myClan.clanContribution
        end

        if not myClan then
            return nil
        end

        local v14 = ClanUtil.getContributionDayId()
        local v15 = myClan.dailyMemberContributions[v14]

        if v15 ~= nil then
            v15 = v15[tostring(p1.ClanMember.offlinePlayer.userId)]
        end

        if v15 ~= 0 and v15 == v15 and v15 then
            v5(v15)
        end

        local n1 = 0

        for v16, v17 in (v1.entries(myClan.dailyMemberContributions)) do
            local _ = v16 - 1
            local v18 = v17[1]
            local v19 = v17[2]

            if not (v14 < v18) then
                local v20 = v19[tostring(p1.ClanMember.offlinePlayer.userId)]

                if v20 ~= 0 and v20 == v20 and v20 then
                    n1 += v20
                end
            end
        end

        v7(n1)
    end, { p1.ClanMember.contribution })
    useEffect(function() -- line: 72
        -- upvalues: p1 (copy), v9 (copy), v11 (copy), v13 (copy)
        if not p1.ClanMember.stats then
            return nil
        end

        v9((tostring(p1.ClanMember.stats.level)))
        v11(p1.ClanMember.stats.seasonRank)
        v13((tostring(p1.ClanMember.stats.totalWins)))
    end, { p1.ClanMember.stats })

    local t1 = {}
    local myClanMember = p1.store.Clans.myClanMember

    if p1.AdminView and myClanMember and myClanMember.rank > p1.ClanMember.rank then
        if p1.ClanMember.rank + 1 < myClanMember.rank then
            table.insert(t1, {
                text = "Promote",
                callback = function(p3) -- callback | line: 89
                    -- upvalues: p1 (copy), KnitClient (copy)
                    local myClanId = p1.store.Clans.myClanId

                    if myClanId == "" or not myClanId then
                        return nil
                    end

                    p3(true)
                    KnitClient.Controllers.ClanController:promoteMember(p1.ClanMember, p1.store.Clans.myClanId):andThen(function(p4) -- line: 96
                        -- upvalues: p3 (copy)
                        p3(false)

                        return p4
                    end)
                end
            })
        end

        if p1.ClanMember.rank > ClanMemberRank.MEMBER then
            table.insert(t1, {
                text = "Demote",
                callback = function(p5) -- callback | line: 109
                    -- upvalues: p1 (copy), KnitClient (copy)
                    local myClanId = p1.store.Clans.myClanId

                    if myClanId == "" or not myClanId then
                        return nil
                    end

                    p5(true)
                    KnitClient.Controllers.ClanController:demoteMember(p1.ClanMember, p1.store.Clans.myClanId):andThen(function(p6) -- line: 116
                        -- upvalues: p5 (copy)
                        p5(false)

                        return p6
                    end)
                end
            })
        end

        table.insert(t1, {
            text = "Kick",
            callback = function(p7) -- callback | line: 128
                -- upvalues: p1 (copy), KnitClient (copy)
                local myClanId = p1.store.Clans.myClanId

                if myClanId == "" or not myClanId then
                    return nil
                end

                p7(true)
                KnitClient.Controllers.ClanController:kickPlayer(p1.ClanMember, p1.store.Clans.myClanId):andThen(function(p8) -- line: 135
                    -- upvalues: p7 (copy)
                    p7(false)

                    return p8
                end)
            end
        })

        if myClanMember.rank == ClanMemberRank.LEADER then
            table.insert(t1, {
                text = "Transfer Leadership",
                dangerous = true,
                callback = function(p9) -- callback | line: 146
                    -- upvalues: p1 (copy), Flamework (copy), ColorUtil (copy), UILayers (copy), KnitClient (copy), BedwarsAppIds (copy), Theme (copy)
                    p9(true)
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.CONFIRMATION_MODAL, {
                        Title = "Transfer Leadership?",
                        Body = "Are you sure you want to transfer the leadership of this clan to <font transparency=\"0\" color=\"" .. ColorUtil.richTextColor(Theme.mcAqua) .. "\"><b>[" .. p1.ClanMember.offlinePlayer.displayName .. "]</b></font>?",
                        PrimaryBtnProps = {
                            Text = "Transfer",
                            BackgroundColor3 = Theme.backgroundError
                        },
                        SecondaryBtnProps = {
                            Text = "Cancel"
                        },
                        OnPrimaryBtnClick = function(p10) -- OnPrimaryBtnClick | line: 158
                            -- upvalues: p1 (copy), KnitClient (copy)
                            local myClanId = p1.store.Clans.myClanId

                            if myClanId == "" or not myClanId then
                                return nil
                            end

                            KnitClient.Controllers.ClanController:transferLeadership(p1.ClanMember, p1.store.Clans.myClanId):andThen(function(p11) -- line: 164
                                -- upvalues: p10 (copy)
                                p10(false)

                                return p11
                            end)
                        end,
                        OnSecondaryBtnClick = function() -- OnSecondaryBtnClick | line: 170
                            -- upvalues: Flamework (copy), UILayers (copy)
                            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeLayer(UILayers.OVERLAY)
                        end
                    })
                end
            })
        end
    end

    local t6 = {
        BorderSizePixel = 0,
        Size = UDim2.new(0.95, 0, 0, 40),
        BackgroundColor3 = Theme.backgroundPrimary,
        LayoutOrder = p1.Index
    }
    local t7 = {}
    local v21 = #t7
    local v22 = p1.IsMyClanMemberRow and src.createElement("UIStroke", {
        Thickness = 1,
        Color = Theme.textPrimary
    })

    if v22 then
        t7[v21 + 1] = v22
    end

    local v23 = #t7

    t7[v23 + 1] = src.createElement("UICorner", {
        CornerRadius = UDim.new(0, 6)
    })

    local t8 = {
        Size = UDim2.fromScale(1, 1)
    }
    local t9 = {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0.15, 0),
            PaddingBottom = UDim.new(0.15, 0),
            PaddingLeft = UDim.new(0.03, 0),
            PaddingRight = UDim.new(0.03, 0)
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 12)
        })
    }
    local v24 = #t9
    local v25

    if p1.DisplayDataType == ClanMemberDisplay.STATS then
        local t10 = {
            LayoutOrder = 3,
            Size = UDim2.new(p1.Columns[4].width - v3, 0, 1, 0)
        }
        local t11 = {
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                VerticalAlignment = "Center",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0.03, 0)
            })
        }
        local v26 = #t11
        local v27 = not not (v10 ~= 0 and v10 == v10 and v10) and src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            LayoutOrder = 0,
            Size = UDim2.new(0.45, 0, 1, 0),
            SizeConstraint = Enum.SizeConstraint.RelativeXY,
            Image = RankMeta[v10].image,
            ScaleType = Enum.ScaleType.Fit
        })

        if v27 then
            t11[v26 + 1] = v27
        end

        local v28 = #t11
        local t12 = {
            Size = UDim2.new(0.45, 0, 1, 0)
        }
        local shortName

        if v10 ~= 0 and v10 == v10 and v10 then
            shortName = RankMeta[v10].shortName

            if shortName == nil then
                shortName = "--"
            end
        else
            shortName = "--"
        end

        t12.Text = shortName
        t12.TextScaled = true
        t12.RichText = true
        t12.Font = "Roboto"
        t12.TextColor3 = ColorUtil.WHITE
        t12.TextXAlignment = "Left"
        t12.TextYAlignment = "Center"
        t12.TextTransparency = 0.3
        t12.BackgroundTransparency = 1
        t12.LayoutOrder = 1
        t11[v28 + 1] = src.createElement("TextLabel", t12, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 16
            })
        })
        v25 = src.createElement(Empty, t10, t11)
    elseif p1.DisplayDataType == ClanMemberDisplay.CONTRIBUTION then
        v25 = src.createElement("TextLabel", {
            TextScaled = true,
            RichText = true,
            Font = "Roboto",
            TextXAlignment = "Left",
            TextYAlignment = "Center",
            TextTransparency = 0.3,
            BackgroundTransparency = 1,
            LayoutOrder = 3,
            Size = UDim2.new(p1.Columns[4].width - v3, 0, 1, 0),
            Text = StringUtil.formatNumberWithCommas((math.floor(v4))),
            TextColor3 = ColorUtil.WHITE
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 16
            })
        })
    end

    local t13 = {
        LayoutOrder = 1,
        Size = UDim2.fromScale(1, 1)
    }
    local v29 = src.createElement("UIListLayout", {
        FillDirection = "Horizontal",
        VerticalAlignment = "Center",
        SortOrder = "LayoutOrder",
        Padding = UDim.new(0.05, 0)
    })
    local v30 = src.createElement(Empty, {
        LayoutOrder = 2,
        Size = UDim2.new(p1.Columns[1].width - v3, 0, 1, 0)
    }, {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.05, 0)
        }),
        src.createElement("TextLabel", {
            TextScaled = true,
            RichText = true,
            Font = "Roboto",
            TextXAlignment = "Left",
            TextYAlignment = "Center",
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            AutoLocalize = false,
            Size = UDim2.fromScale(1, 0.55),
            Text = "<b>" .. p1.ClanMember.offlinePlayer.displayName .. "</b>",
            TextColor3 = ColorUtil.WHITE
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 18
            })
        }),
        src.createElement("TextLabel", {
            TextScaled = true,
            RichText = true,
            Font = "Roboto",
            TextXAlignment = "Left",
            TextYAlignment = "Center",
            TextTransparency = 0.3,
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            AutoLocalize = false,
            Size = UDim2.fromScale(1, 0.4),
            Text = "@" .. p1.ClanMember.offlinePlayer.name,
            TextColor3 = ColorUtil.WHITE
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 16
            })
        })
    })
    local v32 = src.createElement("TextLabel", {
        TextScaled = true,
        RichText = true,
        Font = "Roboto",
        TextXAlignment = "Left",
        TextYAlignment = "Center",
        TextTransparency = 0.3,
        BackgroundTransparency = 1,
        LayoutOrder = 2,
        Size = UDim2.new(p1.Columns[2].width - v3, 0, 1, 0),
        Text = StringUtil.capitalizeFirstLetter(string.lower((tostring(ClanMemberRank[p1.ClanMember.rank])))),
        TextColor3 = ColorUtil.WHITE
    }, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = 16
        })
    })
    local createElement2 = src.createElement
    local t15 = {
        TextScaled = true,
        RichText = true,
        Font = "Roboto",
        TextXAlignment = "Left",
        TextYAlignment = "Center",
        TextTransparency = 0.3,
        BackgroundTransparency = 1,
        LayoutOrder = 2,
        Size = UDim2.new(p1.Columns[3].width - v3, 0, 1, 0)
    }

    if p1.DisplayDataType ~= ClanMemberDisplay.STATS then
        v8 = if p1.DisplayDataType == ClanMemberDisplay.CLAN_WAR then tostring(p1.missionProgressCount) .. " / " .. tostring(ClanWarMissionPoolFactory.TWO_MEMBER_MISSION_COUNT + ClanWarMissionPoolFactory.MANY_MEMBER_MISSION_COUNT) else StringUtil.formatNumberWithCommas((math.floor(p1.ClanMember.contribution)))
    end

    t15.Text = v8
    t15.TextColor3 = ColorUtil.WHITE

    local t16 = {
        v29,
        v30,
        v32,
        createElement2("TextLabel", t15, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 16
            })
        })
    }
    local v35 = #t16

    if v25 then
        t16[v35 + 1] = v25
    end

    local v36 = #t16
    local v37 = v36 + 1
    local createElement3 = src.createElement
    local t17 = {
        TextScaled = true,
        RichText = true,
        Font = "Roboto",
        TextXAlignment = "Left",
        TextYAlignment = "Center",
        TextTransparency = 0.3,
        BackgroundTransparency = 1,
        LayoutOrder = 4,
        Size = UDim2.new(p1.Columns[5].width - v3, 0, 1, 0)
    }

    if p1.DisplayDataType ~= ClanMemberDisplay.STATS then
        v12 = if p1.DisplayDataType == ClanMemberDisplay.CONTRIBUTION then StringUtil.formatNumberWithCommas((math.floor(v6))) else ""
    end

    t17.Text = v12
    t17.TextColor3 = ColorUtil.WHITE
    t16[v37] = createElement3("TextLabel", t17, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = 16
        })
    })

    local AdminView = p1.AdminView and #t1 > 0 and src.createElement(MenuComponent, {
        ButtonText = "Actions",
        LayoutOrder = 5,
        Items = t1,
        Size = UDim2.new(p1.Columns[6].width - v3, 0, 1, 0)
    })

    if AdminView then
        t16[v36 + 2] = AdminView
    end

    t9[v24 + 1] = src.createElement(Empty, t13, t16)
    t7[v23 + 2] = src.createElement(Empty, t8, t9)

    return src.createElement("Frame", t6, t7)
end

return {
    ClanProfileMembersRow = src2.new(src)(v2)
}
