-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, CircularSpinner, ColorUtil, DeviceUtil = out.AutoCanvasScrollingFrame, out.CircularSpinner, out.ColorUtil, out.DeviceUtil
local Empty, TabsComponent = out.Empty, out.TabsComponent
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local ClanBorderType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-border-meta").ClanBorderType
local ClanWarUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-war", "clan-war").ClanWarUtils
local ClanWarLeaderboardType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-war", "clan-war-leaderboard").ClanWarLeaderboardType
local ClanWarMedal = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-war", "clan-war-medals").ClanWarMedal
local ClanWarDivision = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-war", "clan-war-profile-dto").ClanWarDivision
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local ClanWarActiveBanner = RuntimeLib.import(script, script.Parent.Parent, "clan-war-active-banner").ClanWarActiveBanner
local ClanWarLeaderboardCard = RuntimeLib.import(script, script.Parent, "clan-war-leaderboard-entry").ClanWarLeaderboardCard
local t1 = {
    {
        tag = "gg",
        clanId = "123",
        icon = BedwarsImageId.AFK_CRATE_RENDER,
        score = ClanWarUtils.calculateMedalsScore({
            [ClanWarMedal.BRONZE] = 1,
            [ClanWarMedal.SILVER] = 3,
            [ClanWarMedal.GOLD] = 1
        }),
        division = ClanWarDivision.Division_I,
        medals = {
            [ClanWarMedal.BRONZE] = 1,
            [ClanWarMedal.SILVER] = 3,
            [ClanWarMedal.GOLD] = 1
        }
    },
    {
        tag = "gg",
        clanId = "123",
        icon = BedwarsImageId.AFK_CRATE_RENDER,
        score = ClanWarUtils.calculateMedalsScore({
            [ClanWarMedal.BRONZE] = 3
        }),
        division = ClanWarDivision.Division_II,
        medals = {
            [ClanWarMedal.BRONZE] = 3
        }
    },
    {
        tag = "gg",
        clanId = "123",
        icon = BedwarsImageId.AFK_CRATE_RENDER,
        score = ClanWarUtils.calculateMedalsScore({
            [ClanWarMedal.SILVER] = 3,
            [ClanWarMedal.GOLD] = 2
        }),
        division = ClanWarDivision.Division_III,
        medals = {
            [ClanWarMedal.SILVER] = 3,
            [ClanWarMedal.GOLD] = 2
        }
    },
    {
        tag = "gg",
        clanId = "123",
        icon = BedwarsImageId.AFK_CRATE_RENDER,
        score = ClanWarUtils.calculateMedalsScore({
            [ClanWarMedal.GOLD] = 3
        }),
        division = ClanWarDivision.Division_I,
        medals = {
            [ClanWarMedal.GOLD] = 3
        }
    },
    {
        tag = "gg",
        score = 450,
        clanId = "123",
        icon = BedwarsImageId.AFK_CRATE_RENDER,
        division = ClanWarDivision.Division_I,
        medals = {}
    },
    {
        tag = "gg",
        score = 450,
        clanId = "123",
        icon = BedwarsImageId.AFK_CRATE_RENDER,
        division = ClanWarDivision.Division_I,
        medals = {}
    }
}
local t2 = {
    {
        tag = "FAST",
        clanId = "123",
        icon = BedwarsImageId.AFK_CRATE_RENDER,
        score = ClanWarUtils.calculateMedalsScore({
            [ClanWarMedal.BRONZE] = 1,
            [ClanWarMedal.SILVER] = 3,
            [ClanWarMedal.GOLD] = 1
        }),
        division = ClanWarDivision.Division_I,
        medals = {
            [ClanWarMedal.BRONZE] = 1,
            [ClanWarMedal.SILVER] = 3,
            [ClanWarMedal.GOLD] = 1
        },
        border = ClanBorderType.GOLD
    },
    {
        tag = "LOVE",
        clanId = "123",
        icon = BedwarsImageId.AFK_CRATE_RENDER,
        score = ClanWarUtils.calculateMedalsScore({
            [ClanWarMedal.BRONZE] = 3
        }),
        division = ClanWarDivision.Division_II,
        medals = {
            [ClanWarMedal.BRONZE] = 3
        }
    },
    {
        tag = "EZ",
        clanId = "123",
        icon = BedwarsImageId.AFK_CRATE_RENDER,
        score = ClanWarUtils.calculateMedalsScore({
            [ClanWarMedal.SILVER] = 3,
            [ClanWarMedal.GOLD] = 2
        }),
        division = ClanWarDivision.Division_III,
        medals = {
            [ClanWarMedal.SILVER] = 3,
            [ClanWarMedal.GOLD] = 2
        },
        border = ClanBorderType.WANTED
    },
    {
        tag = "RCR",
        clanId = "123",
        icon = BedwarsImageId.AFK_CRATE_RENDER,
        score = ClanWarUtils.calculateMedalsScore({
            [ClanWarMedal.GOLD] = 3
        }),
        division = ClanWarDivision.Division_I,
        medals = {
            [ClanWarMedal.GOLD] = 3
        }
    },
    {
        tag = "EASY",
        clanId = "123",
        icon = BedwarsImageId.AFK_CRATE_RENDER,
        score = ClanWarUtils.calculateMedalsScore({
            [ClanWarMedal.GOLD] = 3
        }),
        division = ClanWarDivision.Division_I,
        medals = {
            [ClanWarMedal.GOLD] = 3
        }
    },
    {
        tag = "HOOK",
        clanId = "123",
        icon = BedwarsImageId.AFK_CRATE_RENDER,
        score = ClanWarUtils.calculateMedalsScore({
            [ClanWarMedal.GOLD] = 3
        }),
        division = ClanWarDivision.Division_I,
        medals = {
            [ClanWarMedal.GOLD] = 3
        },
        border = ClanBorderType.SILVER
    }
}

local function v1(_, p2) -- line: 164
    -- upvalues: AutoCanvasScrollingFrame (copy), CircularSpinner (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), TabsComponent (copy), KnitClient (copy), src (copy), RunService (copy), ClientStore (copy), ClanWarLeaderboardType (copy), ClanWarDivision (copy), ClanWarActiveBanner (copy), ClanWarLeaderboardCard (copy), t1 (copy), t2 (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(true)
    local v4, v5 = useState({})
    local v6, v7 = useState(ClanWarLeaderboardType.WEEKLY)

    useEffect(function() -- line: 170
        -- upvalues: v3 (copy), v5 (copy), v6 (copy), DeviceUtil (copy), KnitClient (copy), RunService (copy), ClientStore (copy), ClanWarLeaderboardType (copy), ClanWarDivision (copy), t1 (copy), t2 (copy)
        local v8 = true

        if DeviceUtil.isHoarceKat() then
            if v6 == ClanWarLeaderboardType.WEEKLY then
                v5(t1)
            else
                v5(t2)
            end

            v3(false)

            return nil
        end

        if RunService:IsStudio() then
            local myClan = ClientStore:getState().Clans.myClan

            if not myClan or v6 ~= ClanWarLeaderboardType.WEEKLY then
                v5(t2)
            else
                v5({
                    {
                        score = 450,
                        tag = myClan.tag,
                        icon = myClan.image,
                        clanId = myClan.id,
                        medals = {},
                        division = ClanWarDivision.Division_I
                    }
                })
            end

            v3(false)

            return nil
        end

        if v6 == ClanWarLeaderboardType.WEEKLY then
            KnitClient.Controllers.ClanController:requestClanWarWeeklyLeaderboardAsync():andThen(function(p3) -- line: 199
                -- upvalues: v8 (copy), v3 (copy), v5 (copy)
                if not v8 then
                    return nil
                end

                if p3 then
                    v5(p3)
                end

                v3(false)
            end)
        elseif v6 == ClanWarLeaderboardType.ALLTIME then
            KnitClient.Controllers.ClanController:requestClanWarAllTimeLeaderboardAsync():andThen(function(p4) -- line: 211
                -- upvalues: v8 (copy), v3 (copy), v5 (copy)
                if not v8 then
                    return nil
                end

                if p4 then
                    v5(p4)
                end

                v3(false)
            end)
        end
    end, { v6 })

    local t3 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 1)
    }
    local t5 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.02, 0)
        }),
        src.createElement(TabsComponent, {
            Value = v6,
            Tabs = {
                {
                    text = "WEEKLY",
                    value = ClanWarLeaderboardType.WEEKLY
                },
                {
                    text = "ALL-TIME",
                    value = ClanWarLeaderboardType.ALLTIME
                }
            },
            OnChange = function(p5) -- OnChange | line: 246
                -- upvalues: v7 (copy)
                v7(p5.value)
            end,
            FrameProps = {
                LayoutOrder = 1,
                Size = UDim2.fromScale(1, 0.06)
            },
            UIListLayout = {
                HorizontalAlignment = Enum.HorizontalAlignment.Left
            }
        })
    }
    local v10 = #t5
    local v11 = v6 == ClanWarLeaderboardType.WEEKLY and src.createElement(ClanWarActiveBanner, {
        FrameProps = {
            LayoutOrder = 2,
            Size = UDim2.fromScale(1, 0.14)
        }
    })

    if v11 then
        t5[v10 + 1] = v11
    end

    local v12 = #t5

    if v2 then
        v4 = src.createElement(CircularSpinner, {
            Size = UDim2.fromScale(0.5, 0.5)
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            })
        })
    elseif #v4 == 0 then
        v4 = src.createFragment({
            Empty = src.createElement("TextLabel", {
                Text = "Leaderboard is empty",
                TextScaled = true,
                RichText = true,
                Font = "Roboto",
                TextYAlignment = "Center",
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Size = UDim2.fromScale(0.6, 0.3),
                TextColor3 = ColorUtil.WHITE
            })
        })
    elseif v4 ~= nil then
        local function v13(p6, p7) -- line: 299
            return p6.tag < p7.tag
        end

        table.sort(v4, v13)

        local function v14(p8, p9) -- line: 303
            return p8.score > p9.score
        end

        table.sort(v4, v14)

        local function v15(p10, p11) -- line: 307
            -- upvalues: v6 (copy), src (copy), ClanWarLeaderboardCard (copy)
            local t6 = {
                ClanWarLeaderboardType = v6,
                Placement = p11 + 1,
                ClanId = p10.clanId
            }
            local icon = p10.icon

            t6.Icon = if icon == nil then "" else icon
            t6.Name = p10.tag
            t6.Division = p10.division
            t6.Tag = p10.tag
            t6.Score = p10.score
            t6.Medals = p10.medals
            t6.Border = p10.border

            return src.createElement(ClanWarLeaderboardCard, t6)
        end

        local v17 = table.create(#v4)

        for v18, v19 in v4 do
            v17[v18] = v15(v19, v18 - 1, v4)
        end

        v4 = v17
    end

    local t7 = {
        ScrollingFrameProps = {
            LayoutOrder = 3,
            Size = UDim2.fromScale(1, v6 == ClanWarLeaderboardType.WEEKLY and 0.64 or 0.8),
            Position = UDim2.fromScale(0, 0.1)
        }
    }
    local t9 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 6)
        })
    }
    local v20 = #t9

    if v4.elements == nil and (v4.props == nil or v4.component == nil) then
        for v21, v22 in v4 do
            t9[v20 + v21] = v22
        end
    else
        t9[v20 + 1] = v4
    end

    t5[v12 + 1] = src.createElement(AutoCanvasScrollingFrame, t7, t9)

    return src.createElement(Empty, t3, t5)
end

return {
    ClanWarLeaderboard = src2.new(src)(v1)
}
