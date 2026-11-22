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

            for v16, v17 in v8 do
                local _ = v16 - 1
                local t1 = {
                    armorTrimType = v17.trim
                }
                local v18 = v7

                if v7 then
                    local v19 = v7

                    if v7 ~= nil then
                        v19 = v7.type
                    end

                    v18 = v19 == v17.trim
                end

                t1.state = v18 and "EQUIPPED" or "OWNED"
                v14[v16] = t1
            end
        end

        if v14 == nil then
            v14 = {}
        end

        if #ArmorTrimUtil.getUnlockableArmorTrims(v8 or {}, ArmorTrimPackType.ALL_RANDOM) ~= 0 then
            local v20 = v8 == nil

            if not v20 then
                v20 = v8

                if v8 ~= nil then
                    local function v21(p3) -- line: 93
                        -- upvalues: ArmorTrimProgressUtil (copy)
                        return ArmorTrimProgressUtil.isNextArmorTrimUnlockable(p3.xpEarned)
                    end

                    local v22 = true

                    for v23, v24 in v8 do
                        local _ = v23 - 1

                        if not ArmorTrimProgressUtil.isNextArmorTrimUnlockable(v24.xpEarned) then
                            v22 = false
                            break
                        end
                    end

                    v20 = v22
                end
            end

            if v20 then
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
        local v25 = v13:getValue()

        if not v25 then
            return nil
        end

        local v26 = Maid.new()

        v26:GiveTask(task.spawn(function() -- line: 127
            -- upvalues: v25 (copy), v4 (copy)
            local n1 = 0

            while true do
                if not (v25.AbsoluteSize.X > 0) then
                    n1 += 1

                    local v27 = task.wait(0.1)

                    if v27 ~= 0 and v27 == v27 then
                        v27 = v27 and n1 <= 10
                    end

                    if v27 ~= 0 and v27 == v27 and v27 then
                        continue
                    end
                end

                break
            end

            v4(v25.AbsoluteSize.X)
        end))

        return function() -- line: 143
            -- upvalues: v26 (copy)
            v26:DoCleaning()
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
        local v28 = v1.entries(ArmorTrimMeta)

        local function v29(p4) -- line: 163
            -- upvalues: p1 (copy), v3 (copy), v5 (copy), src (copy), armorTrimUnlockDefinition (copy), ArmorTrimPreview (copy)
            local v30 = p4[2]
            local v31 = p4[1]
            local v32

            for v33, v34 in v5 do
                local _ = v33 - 1

                if v34.armorTrimType == v31 == true then
                    v32 = v34
                    break
                end

                v32 = nil
            end

            if v32 ~= nil then
                v32 = v32.state
            end

            if not armorTrimUnlockDefinition[v31] then
                return src.createFragment()
            end

            local v35 = v3

            if v3 == nil then
                v35 = 600
            end

            local t6 = {
                Size = UDim2.new(0, v35 / 4, 1, 0),
                Name = v30.name,
                ArmorTrimProgressData = p1.store.ArmorTrim.allKitProgress[p1.SelectedKit],
                ArmorTrimType = v31,
                State = v32 or "LOCKED"
            }

            return src.createElement(ArmorTrimPreview, t6)
        end

        local v36 = table.create(#v28)

        for v37, v38 in v28 do
            v36[v37] = v29(v38, v37 - 1, v28)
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
        local v39 = #t8

        for v40, v41 in v36 do
            t8[v39 + v40] = v41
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
    local v42 = #t10

    if ViewAll then
        t10[v42 + 1] = ViewAll
    end

    local v43 = #t10
    local v44 = not p1.ViewAll

    if v44 then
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
        local v45 = if v3 == nil then 600 else v3

        t13.CanvasSize = UDim2.new(0, v45 / 4 * #v5, 1, 0)
        t13.BackgroundTransparency = 1

        local function v46(p5) -- line: 265
            -- upvalues: p1 (copy), v3 (copy), v7 (copy), v8 (copy), v12 (copy), Empty (copy), v1 (copy), src (copy), ArmorTrimEffectRank (copy), ArmorTrimProgressUtil (copy), Theme (copy), DEFAULT_ARMOR_TRIM_PLAYER_VIEWPORT_SELECTION (copy), ArmorTrimViewportSelectionWrapper (copy)
            local v47 = v8

            if v8 ~= nil then
                local v48

                for v49, v50 in v8 do
                    local _ = v49 - 1

                    if v50.trim == p5.armorTrimType == true then
                        v48 = v50
                        break
                    end

                    v48 = nil
                end

                v47 = v48
            end

            local v51 = if v47 == nil then v47 else v47.xpEarned

            if v51 == nil then
                v51 = 0
            end

            local v52 = ArmorTrimProgressUtil.getTier(v51)
            local v53 = v1.values(ArmorTrimEffectRank)

            local function v54(p6, p7) -- line: 294
                return p6 < p7
            end

            table.sort(v53, v54)

            local v56 = v53[math.min(#v53 - 1, v52) + 1]
            local v57 = v3

            if v3 == nil then
                v57 = 600
            end

            local t14 = {
                Size = UDim2.new(0, v57 / 4, 1, 0)
            }
            local t15 = {}
            local _ = #t15
            local t16 = {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ZIndex = -1,
                SelectedKit = p1.SelectedKit,
                ArmorTrimType = p5.armorTrimType,
                ArmorTrimEffectRank = v56,
                SelectionState = p5.state
            }
            local v58

            if v7 then
                local v59 = v7

                if v7 ~= nil then
                    v59 = v7.type
                end

                v58 = v59 == p5.armorTrimType
            else
                v58 = v7
            end

            t16.ButtonMode = v58 and "ALWAYS_VISIBLE" or "ON_HOVER"

            local v60 = v7

            if v7 ~= nil then
                v60 = v7.color
            end

            local t17 = {
                armorTrimColor = if v60 then Color3.new(v7.color.r, v7.color.g, v7.color.b) else nil,
                armorSet = DEFAULT_ARMOR_TRIM_PLAYER_VIEWPORT_SELECTION.armorSet
            }

            t17.displayMode = DEFAULT_ARMOR_TRIM_PLAYER_VIEWPORT_SELECTION.displayMode
            t16.StartingSelection = t17
            t16.ViewportProps = {
                BackgroundTransparency = 0.5,
                BackgroundColor3 = Theme.backgroundPrimary
            }

            if v47 ~= nil then
                v47 = v47.xpEarned
            end

            t16.xp = if v47 == nil then v12 else v47
            t15.ViewportCard = src.createElement(ArmorTrimViewportSelectionWrapper, t16)

            return src.createElement(Empty, t14, t15)
        end

        local v61 = table.create(#v5)

        for v62, v63 in v5 do
            v61[v62] = v46(v63, v62 - 1, v5)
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
        local v64 = #t18

        for v65, v66 in v61 do
            t18[v64 + v65] = v66
        end

        t12.ArmorTrimSelectionList = src.createElement("ScrollingFrame", t13, t18)
        v44 = src.createFragment({
            ArmorTrimSelection = src.createElement(Empty, t11, t12)
        })
    end

    if v44 then
        t10[v43 + 1] = v44
    end

    local v67 = #t10
    local t19 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 0.25),
        Position = UDim2.fromScale(0, 0.75)
    }
    local t20 = {}
    local v68 = #t20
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
    local v69 = #t22
    local t23 = {
        Size = UDim2.fromScale(1, 1)
    }

    t23.unlocked = (if v9 == nil then v9 else v9.xpEarned) ~= nil

    local v70 = if v9 == nil then v9 else v9.xpEarned

    if v70 == nil then
        v70 = if v12 ~= nil then v12 else 0
    end

    t23.xp = v70
    t23.ArmorTrimType = if v9 ~= nil then v9.trim else v9
    t23.SelectedKit = p1.SelectedKit
    t22[v69 + 1] = src.createElement(ArmorTrimProgressBar, t23)
    t20[v68 + 1] = src.createElement(Empty, t21, t22)
    t10[v67 + 1] = src.createElement("Frame", t19, t20)

    return src.createElement("Frame", t9, t10)
end

return {
    ArmorTrimCore = src2.new(src)(v2)
}
