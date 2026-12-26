-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, ColorUtil, DropdownComponent, Empty = out.AutoCanvasScrollingFrame, out.ColorUtil, out.DropdownComponent, out.Empty
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local AutoCompleteSearchbar = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "components", "auto-complete-searchbar").AutoCompleteSearchbar
local AchievementCategory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "achievement", "achievement-category").AchievementCategory
local AchievementId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "achievement", "achievement-id").AchievementId
local AchievementsMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "achievement", "achievement-meta").AchievementsMeta
local AchievementUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "achievement", "achievement-util").AchievementUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local AchievementCell = RuntimeLib.import(script, script.Parent, "achievement-cell").AchievementCell
local AchievementRow = RuntimeLib.import(script, script.Parent, "achievement-row").AchievementRow

local function v2(p1, p2) -- line: 21
    -- upvalues: AutoCanvasScrollingFrame (copy), ColorUtil (copy), DropdownComponent (copy), Empty (copy), v1 (copy), src (copy), AutoCompleteSearchbar (copy), AchievementCategory (copy), AchievementId (copy), AchievementsMeta (copy), AchievementUtil (copy), BedwarsImageId (copy), Theme (copy), AchievementCell (copy), AchievementRow (copy)
    local useState = p2.useState
    local v3, v4 = useState(if p1.ViewingOnProfile then "complete" else "all")
    local ProfileData = p1.ProfileData
    local t1 = {
        {
            text = "All",
            value = "all"
        },
        {
            text = "Incomplete",
            value = "incomplete"
        },
        {
            text = "Complete",
            value = "complete"
        }
    }
    local t2 = {
        AchievementId.BEDWARS_NO_ARMOR,
        AchievementId.BEDWARS_TO4_NO_ARMOR,
        AchievementId.BEDWARS_TO2_NO_ARMOR,
        AchievementId.BEDWARS_TO1_NO_ARMOR,
        AchievementId.BEDWARS_5V5_NO_ARMOR,
        AchievementId.BEDWARS_DUELS_NO_ARMOR,
        AchievementId.BEDWARS_LB_NO_ARMOR,
        AchievementId.BEDWARS_NO_SWORD,
        AchievementId.BEDWARS_TO4_NO_SWORD,
        AchievementId.BEDWARS_TO2_NO_SWORD,
        AchievementId.BEDWARS_TO1_NO_SWORD,
        AchievementId.BEDWARS_5V5_NO_SWORD,
        AchievementId.BEDWARS_DUELS_NO_SWORD,
        AchievementId.BEDWARS_LB_NO_SWORD,
        AchievementId.BEDWARS_NO_DEATHS,
        AchievementId.BEDWARS_TO4_NO_DEATHS,
        AchievementId.BEDWARS_TO2_NO_DEATHS,
        AchievementId.BEDWARS_TO1_NO_DEATHS,
        AchievementId.BEDWARS_5V5_NO_DEATHS,
        AchievementId.BEDWARS_DUELS_NO_DEATHS,
        AchievementId.BEDWARS_LB_NO_DEATHS,
        AchievementId.BEDWARS_NO_DAMAGE,
        AchievementId.BEDWARS_TO4_NO_DAMAGE,
        AchievementId.BEDWARS_TO2_NO_DAMAGE,
        AchievementId.BEDWARS_TO1_NO_DAMAGE,
        AchievementId.BEDWARS_5V5_NO_DAMAGE,
        AchievementId.BEDWARS_DUELS_NO_DAMAGE,
        AchievementId.BEDWARS_LB_NO_DAMAGE
    }
    local v5 = v1.entries(AchievementsMeta)

    local function v6(p3, p4) -- line: 37
        return p3[1] < p4[1]
    end

    table.sort(v5, v6)

    local function v7(p5) -- line: 42
        return p5[2].title
    end

    local v9 = table.create(#v5)

    for v10, v11 in v5 do
        local _ = v10 - 1

        v9[v10] = v11[2].title
    end

    local v12, v13 = useState(v9)
    local t3 = {}
    local n1 = 0

    for v14, v15 in v5 do
        local _ = v14 - 1
        local v16

        if ProfileData ~= nil then
            v16 = ProfileData.achievements[v15[1]]

            if v16 ~= nil then
                v16 = v16.achieved
            end
        else
            v16 = ProfileData
        end

        if (v16 and not v15[2].disabled) == true then
            n1 += 1
            t3[n1] = v15
        end
    end

    local v17 = #t3

    local function v18(p6) -- line: 79
        return not p6[2].disabled
    end

    local t4 = {}
    local n2 = 0

    for v19, v20 in v5 do
        local _ = v19 - 1

        if v18(v20) == true then
            n2 += 1
            t4[n2] = v20
        end
    end

    local v21 = #t4

    local function v22(p7) -- line: 93
        -- upvalues: v3 (copy), ProfileData (copy), t2 (copy), v12 (copy), AchievementUtil (copy)
        local v23 = p7[1]
        local v24 = AchievementUtil.getMeta(v23)

        if v24.disabled or table.find(t2, v23) == nil then
            return false
        end

        local title = v24.title

        if table.find(v12, title) == nil then
            return false
        end

        local v25 = ProfileData

        if ProfileData ~= nil then
            v25 = ProfileData.achievements[v23]
        end

        if v3 == "incomplete" and (if v25 == nil then v25 else v25.achieved) then
            return false
        end

        local v26 = v3 == "complete"

        v26 = v26 and not (if v25 == nil then v25 else v25.achieved)

        return not v26
    end

    local t5 = {}
    local n3 = 0

    for v27, v28 in v5 do
        if v22(v28, v27 - 1, v5) == true then
            n3 += 1
            t5[n3] = v28
        end
    end

    local function v29(p8) -- line: 147
        -- upvalues: v3 (copy), ProfileData (copy), t2 (copy), v12 (copy), AchievementCategory (copy), AchievementUtil (copy)
        local v30 = p8[1]
        local v31 = AchievementUtil.getMeta(v30)

        if v31.disabled or table.find(t2, v30) ~= nil or v31.category == AchievementCategory.EVENT then
            return false
        end

        local title = v31.title

        if table.find(v12, title) == nil then
            return false
        end

        local v32 = ProfileData

        if ProfileData ~= nil then
            v32 = ProfileData.achievements[v30]
        end

        if v3 == "incomplete" and (if v32 == nil then v32 else v32.achieved) then
            return false
        end

        local v33 = v3 == "complete"

        v33 = v33 and not (if v32 == nil then v32 else v32.achieved)

        return not v33
    end

    local t6 = {}
    local n4 = 0

    for v34, v35 in v5 do
        if v29(v35, v34 - 1, v5) == true then
            n4 += 1
            t6[n4] = v35
        end
    end

    local function v36(p9) -- line: 204
        -- upvalues: v3 (copy), ProfileData (copy), t2 (copy), v12 (copy), AchievementCategory (copy), AchievementUtil (copy)
        local v37 = p9[1]
        local v38 = AchievementUtil.getMeta(v37)

        if v38.disabled or table.find(t2, v37) ~= nil or v38.category ~= AchievementCategory.EVENT then
            return false
        end

        local title = v38.title

        if table.find(v12, title) == nil then
            return false
        end

        local v39 = ProfileData

        if ProfileData ~= nil then
            v39 = ProfileData.achievements[v37]
        end

        if v3 == "incomplete" and (if v39 == nil then v39 else v39.achieved) then
            return false
        end

        local v40 = v3 == "complete"

        v40 = v40 and not (if v39 == nil then v39 else v39.achieved)

        return not v40
    end

    local t7 = {}
    local n5 = 0

    for v41, v42 in v5 do
        if v36(v42, v41 - 1, v5) == true then
            n5 += 1
            t7[n5] = v42
        end
    end

    local t8 = {
        Size = UDim2.fromScale(1, 1)
    }
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v43, v44 in FrameProps do
            t8[v43] = v44
        end
    end

    local v45 = not p1.ViewingOnProfile

    if v45 then
        local t9 = {
            LayoutOrder = 0,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 0.1)
        }
        local t10 = {
            src.createElement("UISizeConstraint", {
                MaxSize = Vector2.new(1e999, 35)
            }),
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                Padding = UDim.new(0, 10),
                SortOrder = Enum.SortOrder.LayoutOrder
            })
        }
        local v46 = #t10
        local t11 = {
            DefaultItem = t1[1],
            Items = t1,
            OnItemSelected = function(p10) -- OnItemSelected | line: 293
                -- upvalues: v4 (copy)
                v4(p10)
            end,
            Size = UDim2.fromScale(0.3, 1) - UDim2.fromOffset(10, 0)
        }

        t11.LayoutOrder = 0
        t11.BorderSizePixel = 0
        t10[v46 + 1] = src.createElement(DropdownComponent, t11)

        local t12 = {
            BarTransparency = 0.5,
            Size = UDim2.fromScale(0.6, 1),
            BarColor = ColorUtil.BLACK,
            CornerRadius = UDim.new(0, 5)
        }

        local function v47(p11) -- line: 309
            return {
                key = p11[2].title
            }
        end

        local v49 = table.create(#v5)

        for v50, v51 in v5 do
            local _ = v50 - 1

            v49[v50] = {
                key = v51[2].title
            }
        end

        t12.Items = v49
        t12.InputText = ""

        t12.OnTextChange = function(_, p13) -- line: 322
            -- upvalues: v13 (copy)
            v13(p13)
        end

        t12.PlaceHolderText = "Search Achievements"
        t10[v46 + 2] = src.createElement(AutoCompleteSearchbar, t12)

        local t13 = {
            Size = UDim2.fromScale(0.1, 1) - UDim2.fromOffset(10, 0),
            LayoutOrder = 2
        }

        t10.AchievementsCompletedCount = src.createElement(Empty, t13, {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Right,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                Padding = UDim.new(0, 5),
                SortOrder = Enum.SortOrder.LayoutOrder
            }),
            src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.new(0.3, 0, 0.7, 0),
                Image = BedwarsImageId.CIRCLE_CHECK_SOLID,
                ScaleType = Enum.ScaleType.Fit,
                ImageColor3 = Theme.textPrimary
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                })
            }),
            src.createElement("TextLabel", {
                TextScaled = true,
                BackgroundTransparency = 1,
                LayoutOrder = 0,
                Size = UDim2.fromScale(0.7, 1),
                Text = tostring(v17) .. "/" .. tostring(v21),
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                TextColor3 = Theme.textPrimary,
                TextXAlignment = Enum.TextXAlignment.Right
            })
        })
        v45 = src.createFragment({
            AchievementFilters = src.createElement("Frame", t9, t10)
        })
    end

    local t14 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 10)
        })
    }
    local v52 = #t14

    if v45 then
        t14[v52 + 1] = v45
    end

    local v53 = #t14
    local ViewingOnProfile = p1.ViewingOnProfile

    if ViewingOnProfile then
        local v54

        if ProfileData then
            local function v55(p14) -- line: 385
                -- upvalues: p1 (copy), v3 (copy), ProfileData (copy), v12 (copy), src (copy), AchievementUtil (copy), AchievementCell (copy)
                local v56 = p14[1]
                local v57 = AchievementUtil.getMeta(v56)

                if v57.disabled then
                    return nil
                end

                local title = v57.title

                if table.find(v12, title) == nil then
                    return nil
                end

                AchievementUtil.getTierGroup(v56)

                local v58 = ProfileData.achievements[v56]

                if v3 == "incomplete" and (if v58 == nil then v58 else v58.achieved) then
                    return nil
                end

                local v59 = v3 == "complete"

                v59 = v59 and not (if v58 == nil then v58 else v58.achieved)

                if v59 then
                    return nil
                end

                return src.createElement(AchievementCell, {
                    Id = v56,
                    ProfileData = ProfileData,
                    OnSelect = function() -- OnSelect | line: 423
                        -- upvalues: v56 (copy), p1 (copy)
                        return p1.OnSelect(v56)
                    end,
                    Selected = p1.Selected == v56,
                    ViewingOnProfile = p1.ViewingOnProfile
                })
            end

            v54 = {}

            local n6 = 0

            for v60, v61 in v5 do
                local v62 = v55(v61, v60 - 1, v5)

                if v62 ~= nil then
                    n6 += 1
                    v54[n6] = v62
                end
            end
        else
            v54 = ProfileData
        end

        local t16 = {
            ScrollingFrameProps = {
                LayoutOrder = 1,
                Size = UDim2.fromScale(1, 0.9)
            }
        }
        local t18 = {
            src.createElement("UIGridLayout", {
                CellSize = UDim2.new(p1.ViewingOnProfile and 0.24 or 0.32, 0, 0, 200),
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                FillDirectionMaxCells = p1.ViewingOnProfile and 4 or 3
            }),
            src.createElement("UIPadding", {
                PaddingTop = UDim.new(0, 2),
                PaddingBottom = UDim.new(0, 2),
                PaddingLeft = UDim.new(0, 1),
                PaddingRight = UDim.new(0, 1)
            })
        }
        local v63 = #t18

        if v54 then
            for v64, v65 in v54 do
                t18[v63 + v64] = v65
            end
        end

        ViewingOnProfile = src.createFragment({
            AchievementsGridView = src.createElement(AutoCanvasScrollingFrame, t16, t18)
        })
    end

    if ViewingOnProfile then
        t14[v53 + 1] = ViewingOnProfile
    end

    local v66 = #t14
    local v67 = not p1.ViewingOnProfile

    if v67 then
        local t19 = {
            ScrollingFrameProps = {
                LayoutOrder = 1,
                Size = UDim2.fromScale(1, 0.9)
            }
        }
        local t20 = {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                Padding = UDim.new(0, 5),
                SortOrder = Enum.SortOrder.LayoutOrder
            }),
            src.createElement("UIPadding", {
                PaddingLeft = UDim.new(0, 1),
                PaddingRight = UDim.new(0, 8),
                PaddingTop = UDim.new(0, 1),
                PaddingBottom = UDim.new(0, 1)
            })
        }
        local v68 = #t20
        local v69 = #t6 + #t5 > 0 and src.createElement("TextLabel", {
            Text = "Challenges",
            TextScaled = true,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            LayoutOrder = 0,
            Size = UDim2.new(1, 0, 0, 45),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextColor3 = ColorUtil.WHITE,
            TextXAlignment = Enum.TextXAlignment.Left
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 24
            })
        })

        if v69 then
            t20[v68 + 1] = v69
        end

        local v70 = #t20
        local v71

        if ProfileData then
            local function v72(p15, p16) -- line: 522
                -- upvalues: p1 (copy), ProfileData (copy), src (copy), AchievementRow (copy)
                local v73 = p15[1]

                return src.createElement(AchievementRow, {
                    Id = v73,
                    ProfileData = ProfileData,
                    OnSelect = function() -- OnSelect | line: 527
                        -- upvalues: v73 (copy), p1 (copy)
                        return p1.OnSelect(v73)
                    end,
                    Selected = p1.Selected == v73,
                    ViewingOnProfile = p1.ViewingOnProfile,
                    LayoutOrder = p16 + 1
                })
            end

            v71 = {}

            local n7 = 0

            for v74, v75 in t6 do
                local v76 = v72(v75, v74 - 1, t6)

                if v76 ~= nil then
                    n7 += 1
                    v71[n7] = v76
                end
            end
        else
            v71 = ProfileData
        end

        if v71 then
            for v77, v78 in v71 do
                t20[v70 + v77] = v78
            end
        end

        local v79 = #t20
        local v80

        if ProfileData then
            local function v81(p17, p18) -- line: 556
                -- upvalues: p1 (copy), ProfileData (copy), v21 (copy), src (copy), AchievementRow (copy)
                local v82 = p17[1]

                return src.createElement(AchievementRow, {
                    Id = v82,
                    ProfileData = ProfileData,
                    OnSelect = function() -- OnSelect | line: 561
                        -- upvalues: v82 (copy), p1 (copy)
                        return p1.OnSelect(v82)
                    end,
                    Selected = p1.Selected == v82,
                    ViewingOnProfile = p1.ViewingOnProfile,
                    LayoutOrder = v21 + p18 + 10
                })
            end

            v80 = {}

            local n8 = 0

            for v83, v84 in t5 do
                local v85 = v81(v84, v83 - 1, t5)

                if v85 ~= nil then
                    n8 += 1
                    v80[n8] = v85
                end
            end
        else
            v80 = ProfileData
        end

        if v80 then
            for v86, v87 in v80 do
                t20[v79 + v86] = v87
            end
        end

        local v88 = #t20
        local v89 = #t7 > 0 and src.createElement("TextLabel", {
            Text = "Event",
            TextScaled = true,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 0, 45),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextColor3 = ColorUtil.WHITE,
            TextXAlignment = Enum.TextXAlignment.Left,
            LayoutOrder = v21 * 2 + 10
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 24
            })
        })

        if v89 then
            t20[v88 + 1] = v89
        end

        local v90 = #t20
        local v91

        if ProfileData then
            local function v92(p19, p20) -- line: 609
                -- upvalues: p1 (copy), ProfileData (copy), v21 (copy), src (copy), AchievementRow (copy)
                local v93 = p19[1]

                return src.createElement(AchievementRow, {
                    Id = v93,
                    ProfileData = ProfileData,
                    OnSelect = function() -- OnSelect | line: 614
                        -- upvalues: v93 (copy), p1 (copy)
                        return p1.OnSelect(v93)
                    end,
                    Selected = p1.Selected == v93,
                    ViewingOnProfile = p1.ViewingOnProfile,
                    LayoutOrder = v21 * 2 + p20 + 10
                })
            end

            v91 = {}

            local n9 = 0

            for v94, v95 in t7 do
                local v96 = v92(v95, v94 - 1, t7)

                if v96 ~= nil then
                    n9 += 1
                    v91[n9] = v96
                end
            end
        else
            v91 = ProfileData
        end

        if v91 then
            for v97, v98 in v91 do
                t20[v90 + v97] = v98
            end
        end

        v67 = src.createFragment({
            AchievementsListView = src.createElement(AutoCanvasScrollingFrame, t19, t20)
        })
    end

    if v67 then
        t14[v66 + 1] = v67
    end

    return src.createElement(Empty, t8, t14)
end

local v99 = src2.new(src)(v2)

return {
    AchievementsList = src3.connect(function(p21, p22) -- line: 650
        local t24 = {}

        for v100, v101 in p22 do
            t24[v100] = v101
        end

        t24.store = p21

        return t24
    end)(v99)
}
