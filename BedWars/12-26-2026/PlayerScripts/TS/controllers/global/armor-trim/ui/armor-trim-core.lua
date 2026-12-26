-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, ColorUtil, Empty, Padding = out.AutoCanvasScrollingFrame, out.ColorUtil, out.Empty, out.Padding
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local ArmorTrimMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-meta").ArmorTrimMeta
local ArmorTrimEffectRank = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-rank").ArmorTrimEffectRank
local ArmorTrimPackType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-type").ArmorTrimPackType
local armorTrimUnlockDefinition = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-unlock-definition").armorTrimUnlockDefinition
local ArmorTrimUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-util").ArmorTrimUtil
local ArmorTrimProgressUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "progress", "armor-trim-progress-util").ArmorTrimProgressUtil
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local DEFAULT_ARMOR_TRIM_PLAYER_VIEWPORT_SELECTION = RuntimeLib.import(script, script.Parent, "armor-trim-player-viewport").DEFAULT_ARMOR_TRIM_PLAYER_VIEWPORT_SELECTION
local ArmorTrimViewportSelectionWrapper = RuntimeLib.import(script, script.Parent, "armor-trim-player-viewport-selection-wrapper").ArmorTrimViewportSelectionWrapper
local ArmorTrimPreview = RuntimeLib.import(script, script.Parent, "armor-trim-preview").ArmorTrimPreview
local ArmorTrimProgressBar = RuntimeLib.import(script, script.Parent, "armor-trim-progress-bar").ArmorTrimProgressBar

local function v2(p1, p2) -- line: 23
    -- upvalues: AutoCanvasScrollingFrame (copy), ColorUtil (copy), Empty (copy), Padding (copy), v1 (copy), Maid (copy), src (copy), ArmorTrimMeta (copy), ArmorTrimEffectRank (copy), ArmorTrimPackType (copy), armorTrimUnlockDefinition (copy), ArmorTrimUtil (copy), ArmorTrimProgressUtil (copy), Theme (copy), DEFAULT_ARMOR_TRIM_PLAYER_VIEWPORT_SELECTION (copy), ArmorTrimViewportSelectionWrapper (copy), ArmorTrimPreview (copy), ArmorTrimProgressBar (copy)
    local useState, useEffect, _ = p2.useState, p2.useEffect, p2.useMemo
    local v3, v4 = useState(nil)
    local v5, v6 = useState({})
    local v7 = p1.store.ArmorTrim.selectedArmorTrimConfigs[p1.SelectedKit]
    local v8 = p1.store.ArmorTrim.allKitProgress[p1.SelectedKit]
    local v9

    if v8 ~= nil then
        for v10, v11 in v8 do
            local _ = v10 - 1

            if v11.trim == (if v7 == nil then v7 else v7.type) == true then
                v9 = v11
                break
            end

            v9 = nil
        end
    else
        v9 = v8
    end

    local v12 = p1.store.ArmorTrim.allKitXpPotential[p1.SelectedKit]
    local v13 = src.createRef()

    useEffect(function() -- line: 56
        -- upvalues: v6 (copy), v7 (copy), v8 (copy), ArmorTrimPackType (copy), ArmorTrimUtil (copy), ArmorTrimProgressUtil (copy)
        local v14 = v8

        if v8 ~= nil then
            v14 = table.create(#v8)

            for v17, v18 in v8 do
                local _ = v17 - 1
                local t1 = {
                    armorTrimType = v18.trim
                }
                local v19 = v7

                if v7 then
                    local v20 = v7

                    if v7 ~= nil then
                        v20 = v7.type
                    end

                    v19 = v20 == v18.trim
                end

                t1.state = v19 and "EQUIPPED" or "OWNED"
                v14[v17] = t1
            end
        end

        if v14 == nil then
            v14 = {}
        end

        if #ArmorTrimUtil.getUnlockableArmorTrims(v8 or {}, ArmorTrimPackType.ALL_RANDOM) ~= 0 then
            local v21 = v8 == nil

            if not v21 then
                v21 = v8

                if v8 ~= nil then
                    local function v22(p3) -- line: 93
                        -- upvalues: ArmorTrimProgressUtil (copy)
                        return ArmorTrimProgressUtil.isNextArmorTrimUnlockable(p3.xpEarned)
                    end

                    local v23 = true

                    for v24, v25 in v8 do
                        local _ = v24 - 1

                        if not ArmorTrimProgressUtil.isNextArmorTrimUnlockable(v25.xpEarned) then
                            v23 = false
                            break
                        end
                    end

                    v21 = v23
                end
            end

            if v21 then
                table.insert(v14, {
                    state = "PURCHASE"
                })
            else
                table.insert(v14, {
                    state = "LOCKED"
                })
            end
        end

        v6(v14)
    end, { p1.store.ArmorTrim })
    useEffect(function() -- line: 121
        -- upvalues: v4 (copy), v13 (copy), Maid (copy)
        local v26 = v13:getValue()

        if not v26 then
            return nil
        end

        local v27 = Maid.new()

        v27:GiveTask(task.spawn(function() -- line: 127
            -- upvalues: v26 (copy), v4 (copy)
            local n1 = 0

            while true do
                if not (v26.AbsoluteSize.X > 0) then
                    n1 += 1

                    local v28 = task.wait(0.1)

                    if v28 ~= 0 and v28 == v28 then
                        v28 = v28 and n1 <= 10
                    end

                    if v28 ~= 0 and v28 == v28 and v28 then
                        continue
                    end
                end

                break
            end

            v4(v26.AbsoluteSize.X)
        end))

        return function() -- line: 143
            -- upvalues: v27 (copy)
            v27:DoCleaning()
        end
    end, {})

    local ViewAll = p1.ViewAll

    if ViewAll then
        local t4 = {
            Size = UDim2.fromScale(1, 0.75)
        }
        local t5 = {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 20)
            })
        }
        local _ = #t5
        local v29 = v1.entries(ArmorTrimMeta)

        local function v30(p4) -- line: 163
            -- upvalues: p1 (copy), v3 (copy), v5 (copy), src (copy), armorTrimUnlockDefinition (copy), ArmorTrimPreview (copy)
            local v31 = p4[2]
            local v32 = p4[1]
            local v33

            for v34, v35 in v5 do
                local _ = v34 - 1

                if v35.armorTrimType == v32 == true then
                    v33 = v35
                    break
                end

                v33 = nil
            end

            if v33 ~= nil then
                v33 = v33.state
            end

            if not armorTrimUnlockDefinition[v32] then
                return src.createFragment()
            end

            local v36 = v3

            if v3 == nil then
                v36 = 600
            end

            local t6 = {
                Size = UDim2.new(0, v36 / 4, 1, 0),
                Name = v31.name,
                ArmorTrimProgressData = p1.store.ArmorTrim.allKitProgress[p1.SelectedKit],
                ArmorTrimType = v32,
                State = v33 or "LOCKED"
            }

            return src.createElement(ArmorTrimPreview, t6)
        end

        local v38 = table.create(#v29)

        for v39, v40 in v29 do
            v38[v39] = v30(v40, v39 - 1, v29)
        end

        local t7 = {
            ScrollingFrameProps = {
                ScrollBarThickness = 8,
                Size = UDim2.fromScale(1, 0.9),
                ScrollingDirection = Enum.ScrollingDirection.X
            }
        }
        local t8 = {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 20)
            }),
            src.createElement(Empty, {
                Size = UDim2.new(0, 10, 1, 0)
            })
        }
        local v41 = #t8

        for v42, v43 in v38 do
            t8[v41 + v42] = v43
        end

        t5.ArmorTrimViewAllList = src.createElement(AutoCanvasScrollingFrame, t7, t8)
        ViewAll = src.createFragment({
            ArmorTrimViewAll = src.createElement(Empty, t4, t5)
        })
    end

    local t9 = {
        BorderSizePixel = 0,
        ZIndex = -10,
        Size = UDim2.fromScale(1, 0.91),
        BackgroundColor3 = Theme.backgroundTertiary
    }
    local t10 = {}
    local v44 = #t10

    if ViewAll then
        t10[v44 + 1] = ViewAll
    end

    local v45 = #t10
    local v46 = not p1.ViewAll

    if v46 then
        local t11 = {
            Size = UDim2.fromScale(1, 0.75)
        }
        local t12 = {}
        local _ = #t12
        local t13 = {
            [src.Ref] = v13,
            Size = UDim2.fromScale(1, 1),
            ScrollingDirection = Enum.ScrollingDirection.X,
            ScrollBarThickness = 8,
            BorderSizePixel = 0,
            LayoutOrder = 1
        }
        local v47 = if v3 == nil then 600 else v3

        t13.CanvasSize = UDim2.new(0, v47 / 4 * #v5, 1, 0)
        t13.BackgroundTransparency = 1

        local function v48(p5) -- line: 265
            -- upvalues: p1 (copy), v3 (copy), v7 (copy), v8 (copy), v12 (copy), Empty (copy), v1 (copy), src (copy), ArmorTrimEffectRank (copy), ArmorTrimProgressUtil (copy), Theme (copy), DEFAULT_ARMOR_TRIM_PLAYER_VIEWPORT_SELECTION (copy), ArmorTrimViewportSelectionWrapper (copy)
            local v49 = v8

            if v8 ~= nil then
                local v50

                for v51, v52 in v8 do
                    local _ = v51 - 1

                    if v52.trim == p5.armorTrimType == true then
                        v50 = v52
                        break
                    end

                    v50 = nil
                end

                v49 = v50
            end

            local v53 = if v49 == nil then v49 else v49.xpEarned

            if v53 == nil then
                v53 = 0
            end

            local v54 = ArmorTrimProgressUtil.getTier(v53)
            local v55 = v1.values(ArmorTrimEffectRank)

            local function v56(p6, p7) -- line: 294
                return p6 < p7
            end

            table.sort(v55, v56)

            local v58 = v55[math.min(#v55 - 1, v54) + 1]
            local v59 = v3

            if v3 == nil then
                v59 = 600
            end

            local t14 = {
                Size = UDim2.new(0, v59 / 4, 1, 0)
            }
            local t15 = {}
            local _ = #t15
            local t16 = {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ZIndex = -1,
                SelectedKit = p1.SelectedKit,
                ArmorTrimType = p5.armorTrimType,
                ArmorTrimEffectRank = v58,
                SelectionState = p5.state
            }
            local v60

            if v7 then
                local v61 = v7

                if v7 ~= nil then
                    v61 = v7.type
                end

                v60 = v61 == p5.armorTrimType
            else
                v60 = v7
            end

            t16.ButtonMode = v60 and "ALWAYS_VISIBLE" or "ON_HOVER"

            local v62 = v7

            if v7 ~= nil then
                v62 = v7.color
            end

            local t17 = {
                armorTrimColor = if v62 then Color3.new(v7.color.r, v7.color.g, v7.color.b) else nil,
                armorSet = DEFAULT_ARMOR_TRIM_PLAYER_VIEWPORT_SELECTION.armorSet
            }

            t17.displayMode = DEFAULT_ARMOR_TRIM_PLAYER_VIEWPORT_SELECTION.displayMode
            t16.StartingSelection = t17
            t16.ViewportProps = {
                BackgroundTransparency = 0.5,
                BackgroundColor3 = Theme.backgroundPrimary
            }

            if v49 ~= nil then
                v49 = v49.xpEarned
            end

            t16.xp = if v49 == nil then v12 else v49
            t15.ViewportCard = src.createElement(ArmorTrimViewportSelectionWrapper, t16)

            return src.createElement(Empty, t14, t15)
        end

        local v64 = table.create(#v5)

        for v65, v66 in v5 do
            v64[v65] = v48(v66, v65 - 1, v5)
        end

        local t18 = {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder
            }),
            src.createElement(Padding, {
                Padding = {
                    Bottom = 8
                }
            })
        }
        local v67 = #t18

        for v68, v69 in v64 do
            t18[v67 + v68] = v69
        end

        t12.ArmorTrimSelectionList = src.createElement("ScrollingFrame", t13, t18)
        v46 = src.createFragment({
            ArmorTrimSelection = src.createElement(Empty, t11, t12)
        })
    end

    if v46 then
        t10[v45 + 1] = v46
    end

    local v70 = #t10
    local t19 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 0.25),
        Position = UDim2.fromScale(0, 0.75)
    }
    local t20 = {}
    local v71 = #t20
    local t21 = {
        Size = UDim2.fromScale(1, 1)
    }
    local t22 = {
        src.createElement("TextLabel", {
            Text = "Armor Effect Progress",
            BackgroundTransparency = 1,
            TextScaled = true,
            ZIndex = 2,
            Size = UDim2.fromScale(1, 0.2),
            Position = UDim2.fromScale(0.5, 0.1),
            AnchorPoint = Vector2.new(0.5, 0.5),
            TextColor3 = ColorUtil.WHITE,
            Font = Enum.Font.SourceSansBold,
            TextXAlignment = Enum.TextXAlignment.Center,
            TextYAlignment = Enum.TextYAlignment.Center
        })
    }
    local v72 = #t22
    local t23 = {
        Size = UDim2.fromScale(1, 1)
    }

    t23.unlocked = (if v9 == nil then v9 else v9.xpEarned) ~= nil

    local v73 = if v9 == nil then v9 else v9.xpEarned

    if v73 == nil then
        v73 = if v12 ~= nil then v12 else 0
    end

    t23.xp = v73
    t23.ArmorTrimType = if v9 ~= nil then v9.trim else v9
    t23.SelectedKit = p1.SelectedKit
    t22[v72 + 1] = src.createElement(ArmorTrimProgressBar, t23)
    t20[v71 + 1] = src.createElement(Empty, t21, t22)
    t10[v70 + 1] = src.createElement("Frame", t19, t20)

    return src.createElement("Frame", t9, t10)
end

return {
    ArmorTrimCore = src2.new(src)(v2)
}
