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

    local v8 = table.create(#v5)

    for v9, v10 in v5 do
        local _ = v9 - 1

        v8[v9] = v10[2].title
    end

    local v11, v12 = useState(v8)
    local t3 = {}
    local n1 = 0

    for v13, v14 in v5 do
        local _ = v13 - 1
        local v15

        if ProfileData ~= nil then
            v15 = ProfileData.achievements[v14[1]]

            if v15 ~= nil then
                v15 = v15.achieved
            end
        else
            v15 = ProfileData
        end

        if (v15 and not v14[2].disabled) == true then
            n1 += 1
            t3[n1] = v14
        end
    end

    local v16 = #t3

    local function v17(p6) -- line: 79
        return not p6[2].disabled
    end

    local t4 = {}
    local n2 = 0

    for v18, v19 in v5 do
        local _ = v18 - 1

        if v17(v19) == true then
            n2 += 1
            t4[n2] = v19
        end
    end

    local v20 = #t4

    local function v21(p7) -- line: 93
        -- upvalues: v3 (copy), ProfileData (copy), t2 (copy), v11 (copy), AchievementUtil (copy)
        local v22 = p7[1]
        local v23 = AchievementUtil.getMeta(v22)

        if v23.disabled or table.find(t2, v22) == nil then
            return false
        end

        local title = v23.title

        if table.find(v11, title) == nil then
            return false
        end

        local v24 = ProfileData

        if ProfileData ~= nil then
            v24 = ProfileData.achievements[v22]
        end

        if v3 == "incomplete" and (if v24 == nil then v24 else v24.achieved) then
            return false
        end

        local v25 = v3 == "complete"

        v25 = v25 and not (if v24 == nil then v24 else v24.achieved)

        return not v25
    end

    local t5 = {}
    local n3 = 0

    for v26, v27 in v5 do
        if v21(v27, v26 - 1, v5) == true then
            n3 += 1
            t5[n3] = v27
        end
    end

    local function v28(p8) -- line: 147
        -- upvalues: v3 (copy), ProfileData (copy), t2 (copy), v11 (copy), AchievementCategory (copy), AchievementUtil (copy)
        local v29 = p8[1]
        local v30 = AchievementUtil.getMeta(v29)

        if v30.disabled or table.find(t2, v29) ~= nil or v30.category == AchievementCategory.EVENT then
            return false
        end

        local title = v30.title

        if table.find(v11, title) == nil then
            return false
        end

        local v31 = ProfileData

        if ProfileData ~= nil then
            v31 = ProfileData.achievements[v29]
        end

        if v3 == "incomplete" and (if v31 == nil then v31 else v31.achieved) then
            return false
        end

        local v32 = v3 == "complete"

        v32 = v32 and not (if v31 == nil then v31 else v31.achieved)

        return not v32
    end

    local t6 = {}
    local n4 = 0

    for v33, v34 in v5 do
        if v28(v34, v33 - 1, v5) == true then
            n4 += 1
            t6[n4] = v34
        end
    end

    local function v35(p9) -- line: 204
        -- upvalues: v3 (copy), ProfileData (copy), t2 (copy), v11 (copy), AchievementCategory (copy), AchievementUtil (copy)
        local v36 = p9[1]
        local v37 = AchievementUtil.getMeta(v36)

        if v37.disabled or table.find(t2, v36) ~= nil or v37.category ~= AchievementCategory.EVENT then
            return false
        end

        local title = v37.title

        if table.find(v11, title) == nil then
            return false
        end

        local v38 = ProfileData

        if ProfileData ~= nil then
            v38 = ProfileData.achievements[v36]
        end

        if v3 == "incomplete" and (if v38 == nil then v38 else v38.achieved) then
            return false
        end

        local v39 = v3 == "complete"

        v39 = v39 and not (if v38 == nil then v38 else v38.achieved)

        return not v39
    end

    local t7 = {}
    local n5 = 0

    for v40, v41 in v5 do
        if v35(v41, v40 - 1, v5) == true then
            n5 += 1
            t7[n5] = v41
        end
    end

    local t8 = {
        Size = UDim2.fromScale(1, 1)
    }
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v42, v43 in FrameProps do
            t8[v42] = v43
        end
    end

    local v44 = not p1.ViewingOnProfile

    if v44 then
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
        local v45 = #t10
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
        t10[v45 + 1] = src.createElement(DropdownComponent, t11)

        local t12 = {
            BarTransparency = 0.5,
            Size = UDim2.fromScale(0.6, 1),
            BarColor = ColorUtil.BLACK,
            CornerRadius = UDim.new(0, 5)
        }

        local function v46(p11) -- line: 309
            return {
                key = p11[2].title
            }
        end

        local v47 = table.create(#v5)

        for v48, v49 in v5 do
            local _ = v48 - 1

            v47[v48] = {
                key = v49[2].title
            }
        end

        t12.Items = v47
        t12.InputText = ""

        t12.OnTextChange = function(_, p13) -- line: 322
            -- upvalues: v12 (copy)
            v12(p13)
        end

        t12.PlaceHolderText = "Search Achievements"
        t10[v45 + 2] = src.createElement(AutoCompleteSearchbar, t12)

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
                Text = tostring(v16) .. "/" .. tostring(v20),
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                TextColor3 = Theme.textPrimary,
                TextXAlignment = Enum.TextXAlignment.Right
            })
        })
        v44 = src.createFragment({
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
    local v50 = #t14

    if v44 then
        t14[v50 + 1] = v44
    end

    local v51 = #t14
    local ViewingOnProfile = p1.ViewingOnProfile

    if ViewingOnProfile then
        local v52

        if ProfileData then
            local function v53(p14) -- line: 385
                -- upvalues: p1 (copy), v3 (copy), ProfileData (copy), v11 (copy), src (copy), AchievementUtil (copy), AchievementCell (copy)
                local v54 = p14[1]
                local v55 = AchievementUtil.getMeta(v54)

                if v55.disabled then
                    return nil
                end

                local title = v55.title

                if table.find(v11, title) == nil then
                    return nil
                end

                AchievementUtil.getTierGroup(v54)

                local v56 = ProfileData.achievements[v54]

                if v3 == "incomplete" and (if v56 == nil then v56 else v56.achieved) then
                    return nil
                end

                local v57 = v3 == "complete"

                v57 = v57 and not (if v56 == nil then v56 else v56.achieved)

                if v57 then
                    return nil
                end

                return src.createElement(AchievementCell, {
                    Id = v54,
                    ProfileData = ProfileData,
                    OnSelect = function() -- OnSelect | line: 423
                        -- upvalues: v54 (copy), p1 (copy)
                        return p1.OnSelect(v54)
                    end,
                    Selected = p1.Selected == v54,
                    ViewingOnProfile = p1.ViewingOnProfile
                })
            end

            v52 = {}

            local n6 = 0

            for v58, v59 in v5 do
                local v60 = v53(v59, v58 - 1, v5)

                if v60 ~= nil then
                    n6 += 1
                    v52[n6] = v60
                end
            end
        else
            v52 = ProfileData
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
        local v61 = #t18

        if v52 then
            for v62, v63 in v52 do
                t18[v61 + v62] = v63
            end
        end

        ViewingOnProfile = src.createFragment({
            AchievementsGridView = src.createElement(AutoCanvasScrollingFrame, t16, t18)
        })
    end

    if ViewingOnProfile then
        t14[v51 + 1] = ViewingOnProfile
    end

    local v64 = #t14
    local v65 = not p1.ViewingOnProfile

    if v65 then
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
        local v66 = #t20
        local v67 = #t6 + #t5 > 0 and src.createElement("TextLabel", {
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

        if v67 then
            t20[v66 + 1] = v67
        end

        local v68 = #t20
        local v69

        if ProfileData then
            local function v70(p15, p16) -- line: 522
                -- upvalues: p1 (copy), ProfileData (copy), src (copy), AchievementRow (copy)
                local v71 = p15[1]

                return src.createElement(AchievementRow, {
                    Id = v71,
                    ProfileData = ProfileData,
                    OnSelect = function() -- OnSelect | line: 527
                        -- upvalues: v71 (copy), p1 (copy)
                        return p1.OnSelect(v71)
                    end,
                    Selected = p1.Selected == v71,
                    ViewingOnProfile = p1.ViewingOnProfile,
                    LayoutOrder = p16 + 1
                })
            end

            v69 = {}

            local n7 = 0

            for v72, v73 in t6 do
                local v74 = v70(v73, v72 - 1, t6)

                if v74 ~= nil then
                    n7 += 1
                    v69[n7] = v74
                end
            end
        else
            v69 = ProfileData
        end

        if v69 then
            for v75, v76 in v69 do
                t20[v68 + v75] = v76
            end
        end

        local v77 = #t20
        local v78

        if ProfileData then
            local function v79(p17, p18) -- line: 556
                -- upvalues: p1 (copy), ProfileData (copy), v20 (copy), src (copy), AchievementRow (copy)
                local v80 = p17[1]

                return src.createElement(AchievementRow, {
                    Id = v80,
                    ProfileData = ProfileData,
                    OnSelect = function() -- OnSelect | line: 561
                        -- upvalues: v80 (copy), p1 (copy)
                        return p1.OnSelect(v80)
                    end,
                    Selected = p1.Selected == v80,
                    ViewingOnProfile = p1.ViewingOnProfile,
                    LayoutOrder = v20 + p18 + 10
                })
            end

            v78 = {}

            local n8 = 0

            for v81, v82 in t5 do
                local v83 = v79(v82, v81 - 1, t5)

                if v83 ~= nil then
                    n8 += 1
                    v78[n8] = v83
                end
            end
        else
            v78 = ProfileData
        end

        if v78 then
            for v84, v85 in v78 do
                t20[v77 + v84] = v85
            end
        end

        local v86 = #t20
        local v87 = #t7 > 0 and src.createElement("TextLabel", {
            Text = "Event",
            TextScaled = true,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 0, 45),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextColor3 = ColorUtil.WHITE,
            TextXAlignment = Enum.TextXAlignment.Left,
            LayoutOrder = v20 * 2 + 10
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 24
            })
        })

        if v87 then
            t20[v86 + 1] = v87
        end

        local v88 = #t20
        local v89

        if ProfileData then
            local function v90(p19, p20) -- line: 609
                -- upvalues: p1 (copy), ProfileData (copy), v20 (copy), src (copy), AchievementRow (copy)
                local v91 = p19[1]

                return src.createElement(AchievementRow, {
                    Id = v91,
                    ProfileData = ProfileData,
                    OnSelect = function() -- OnSelect | line: 614
                        -- upvalues: v91 (copy), p1 (copy)
                        return p1.OnSelect(v91)
                    end,
                    Selected = p1.Selected == v91,
                    ViewingOnProfile = p1.ViewingOnProfile,
                    LayoutOrder = v20 * 2 + p20 + 10
                })
            end

            v89 = {}

            local n9 = 0

            for v92, v93 in t7 do
                local v94 = v90(v93, v92 - 1, t7)

                if v94 ~= nil then
                    n9 += 1
                    v89[n9] = v94
                end
            end
        else
            v89 = ProfileData
        end

        if v89 then
            for v95, v96 in v89 do
                t20[v88 + v95] = v96
            end
        end

        v65 = src.createFragment({
            AchievementsListView = src.createElement(AutoCanvasScrollingFrame, t19, t20)
        })
    end

    if v65 then
        t14[v64 + 1] = v65
    end

    return src.createElement(Empty, t8, t14)
end

local v97 = src2.new(src)(v2)

return {
    AchievementsList = src3.connect(function(p21, p22) -- line: 650
        local t24 = {}

        for v98, v99 in p22 do
            t24[v98] = v99
        end

        t24.store = p21

        return t24
    end)(v97)
}
