-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioManager, AutoCanvasScrollingFrame, ColorUtil, Empty = out.AudioManager, out.AutoCanvasScrollingFrame, out.ColorUtil, out.Empty
local IconButton = out.IconButton
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local CrateMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-meta").CrateMeta
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local CratePickerRewardTile = RuntimeLib.import(script, script.Parent, "crate-picker-reward-tile").CratePickerRewardTile
local getCrateRewardCategory = RuntimeLib.import(script, script.Parent, "crate-reward-category").getCrateRewardCategory

local function v1(p1, p2) -- line: 16
    -- upvalues: AudioManager (copy), AutoCanvasScrollingFrame (copy), ColorUtil (copy), Empty (copy), IconButton (copy), src (copy), BedwarsImageId (copy), CrateMeta (copy), GameSound (copy), CratePickerRewardTile (copy), getCrateRewardCategory (copy)
    local useState, useMemo, useEffect = p2.useState, p2.useMemo, p2.useEffect
    local v2, v3 = useState(nil)
    local v4 = useMemo(function() -- line: 21
        -- upvalues: p1 (copy), CrateMeta (copy), getCrateRewardCategory (copy)
        local t1 = {}

        for _, v5 in CrateMeta[p1.crateType].items do
            local v6 = getCrateRewardCategory(v5.itemType)
            local v7 = t1[v6] or {}

            table.insert(v7, v5)
            t1[v6] = v7
        end

        local t2 = {}
        local v8 = #t2

        for v9, v10 in t1 do
            v8 += 1
            t2[v8] = { v9, v10 }
        end

        local function v11(p3, p4) -- line: 35
            return p3[1] < p4[1]
        end

        table.sort(t2, v11)

        return t2
    end, { p1.crateType })

    useEffect(function() -- line: 43
        -- upvalues: v3 (copy)
        return v3(nil)
    end, { p1.crateType })

    local v12 = useMemo(function() -- line: 46
        -- upvalues: v2 (copy), v4 (copy)
        local v13

        for v14, v15 in v4 do
            local _ = v14 - 1

            if v15[1] == v2 == true then
                v13 = v15
                break
            end

            v13 = nil
        end

        if v13 ~= nil then
            v13 = v13[2]
        end

        if v13 == nil then
            v13 = {}
        end

        local t3 = {}
        local v16 = #t3

        table.move(v13, 1, #v13, v16 + 1, t3)

        local function v17(p5, p6) -- line: 72
            if p5.rarity == p6.rarity then
                return string.lower(p5.itemType) < string.lower(p6.itemType)
            end

            return p5.rarity < p6.rarity
        end

        table.sort(t3, v17)

        return t3
    end, { v4, v2 })

    local function v18(p7) -- line: 78
        -- upvalues: v3 (copy), AudioManager (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.UI_CLICK_2)
        v3(p7)
    end

    local t4 = {
        Size = p1.Size,
        LayoutOrder = p1.LayoutOrder
    }
    local t5 = {}
    local _ = #t5
    local t6 = {
        Size = UDim2.new(1, 0, 0, 24)
    }
    local t7 = {}
    local v19 = #t7
    local v20 = v2 ~= nil and src.createFragment({
        Back = src.createElement(IconButton, {
            Size = UDim2.fromOffset(24, 24),
            Image = BedwarsImageId.ARROW_LEFT,
            OnClick = function() -- OnClick | line: 97
                -- upvalues: v18 (copy)
                return v18()
            end
        })
    })

    if v20 then
        t7[v19 + 1] = v20
    end

    t7[#t7 + 1] = src.createElement("TextLabel", {
        Font = "Roboto",
        TextXAlignment = "Left",
        TextScaled = true,
        BackgroundTransparency = 1,
        Size = UDim2.new(1, v2 == nil and 0 or -32, 1, 0),
        Position = UDim2.fromOffset(v2 == nil and 0 or 32, 0),
        Text = if v2 == nil then "REWARD CATEGORIES" else v2 .. " (" .. tostring(#v12) .. ")",
        TextColor3 = ColorUtil.WHITE,
        TextTransparency = v2 == nil and 0.3 or 0
    }, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = 16
        })
    })
    t5.Header = src.createElement(Empty, t6, t7)

    local v23

    if v2 ~= nil then
        local function v32(p10, p11) -- line: 124
            -- upvalues: src (copy), CratePickerRewardTile (copy)
            return src.createElement(CratePickerRewardTile, {
                CrateEntry = p10,
                LayoutOrder = p11
            })
        end

        v23 = table.create(#v12)

        for v33, v34 in v12 do
            local v35 = v33 - 1

            v23[v33] = src.createElement(CratePickerRewardTile, {
                CrateEntry = v34,
                LayoutOrder = v35
            })
        end
    else
        local function v24(p8, p9) -- line: 138
            -- upvalues: v18 (copy), ColorUtil (copy), src (copy)
            local v25 = p8[1]
            local v26 = p8[2]

            return src.createFragment({
                [v25] = src.createElement("TextButton", {
                    Text = "",
                    BackgroundColor3 = Color3.fromRGB(55, 55, 55),
                    BorderSizePixel = 0,
                    LayoutOrder = p9,
                    [src.Event.Activated] = function() -- line: 147
                        -- upvalues: v25 (copy), v18 (copy)
                        return v18(v25)
                    end
                }, {
                    src.createElement("UICorner", {
                        CornerRadius = UDim.new(0, 6)
                    }),
                    src.createElement("TextLabel", {
                        Font = "Roboto",
                        TextScaled = true,
                        BackgroundTransparency = 1,
                        Size = UDim2.fromScale(0.9, 0.45),
                        Position = UDim2.fromScale(0.05, 0.12),
                        Text = v25,
                        TextColor3 = ColorUtil.WHITE
                    }, {
                        src.createElement("UITextSizeConstraint", {
                            MaxTextSize = 16
                        })
                    }),
                    src.createElement("TextLabel", {
                        Font = "Roboto",
                        TextScaled = true,
                        BackgroundTransparency = 1,
                        Size = UDim2.fromScale(0.9, 0.3),
                        Position = UDim2.fromScale(0.05, 0.6),
                        Text = tostring(#v26) .. " " .. (#v26 == 1 and "reward" or "rewards"),
                        TextColor3 = Color3.fromRGB(191, 191, 191)
                    }, {
                        src.createElement("UITextSizeConstraint", {
                            MaxTextSize = 13
                        })
                    })
                })
            })
        end

        v23 = table.create(#v4)

        for v30, v31 in v4 do
            v23[v30] = v24(v31, v30 - 1, v4)
        end
    end

    local t14 = {
        ScrollingFrameProps = {
            BackgroundTransparency = 1,
            ScrollBarThickness = 4,
            Size = UDim2.new(1, 0, 1, -30),
            Position = UDim2.fromOffset(0, 30),
            ScrollingDirection = Enum.ScrollingDirection.Y
        }
    }
    local t16 = {
        src.createElement("UIGridLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Top",
            HorizontalAlignment = "Left",
            SortOrder = "LayoutOrder",
            FillDirectionMaxCells = v2 == nil and 2 or 4,
            CellSize = if v2 == nil then UDim2.new(0.5, -6, 0, 54) else UDim2.new(0.25, -6, 0, 67),
            CellPadding = UDim2.fromOffset(6, 6)
        })
    }
    local v36 = #t16

    for v37, v38 in v23 do
        t16[v36 + v37] = v38
    end

    t5[p1.crateType .. "_" .. (if v2 == nil then "categories" else v2)] = src.createElement(AutoCanvasScrollingFrame, t14, t16)

    return src.createElement(Empty, t4, t5)
end

return {
    CratePickerRewards = src2.new(src)(v1)
}
