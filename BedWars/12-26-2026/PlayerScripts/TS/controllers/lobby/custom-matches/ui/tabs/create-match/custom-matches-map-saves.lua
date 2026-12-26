-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, CircularSpinner, ColorUtil, DeviceUtil = out.AutoCanvasScrollingFrame, out.CircularSpinner, out.ColorUtil, out.DeviceUtil
local Empty = out.Empty
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local MapSaveCard = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "global", "creative", "custom-match", "host-panel", "map-tab", "map-save-card").MapSaveCard
local MapSaveUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "map", "map-save-util").MapSaveUtil
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 15
    -- upvalues: AutoCanvasScrollingFrame (copy), CircularSpinner (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), KnitClient (copy), src (copy), MapSaveCard (copy), MapSaveUtil (copy), Theme (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(not p1.MapSaves)
    local v4, v5 = useState(if p1.MapSaves then p1.MapSaves[1] else nil)

    local function v6() -- line: 20
        -- upvalues: p1 (copy), ColorUtil (copy), src (copy), MapSaveUtil (copy), Theme (copy)
        local MAX_MAP_SAVES = MapSaveUtil.MAX_MAP_SAVES
        local MapSaves = p1.MapSaves

        if MapSaves ~= nil then
            MapSaves = #MapSaves
        end

        if MapSaves == nil then
            MapSaves = 0
        end

        local v7 = MAX_MAP_SAVES - MapSaves
        local t1 = {}
        local n1 = 0
        local v8 = false

        while true do
            if v8 then
                n1 += 1
            else
                v8 = true
            end

            if n1 < v7 then
                table.insert(t1, (src.createElement("Frame", {
                    BorderSizePixel = 0,
                    BackgroundColor3 = Theme.backgroundTertiary,
                    LayoutOrder = os.time() + 1
                }, {
                    src.createElement("TextLabel", {
                        Text = "<b>EMPTY SAVE SLOT</b>",
                        RichText = true,
                        TextScaled = true,
                        TextTransparency = 0.5,
                        BackgroundTransparency = 1,
                        LayoutOrder = 2,
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.fromScale(0.5, 0.5),
                        Size = UDim2.fromScale(0.75, 0.3),
                        TextColor3 = ColorUtil.hexColor(9541119)
                    })
                })))
                continue
            end

            break
        end

        return t1
    end

    useEffect(function() -- line: 67
        -- upvalues: p1 (copy), v3 (copy), DeviceUtil (copy), KnitClient (copy)
        if not DeviceUtil.isHoarceKat() then
            KnitClient.Controllers.CustomMatchController:getMySavedMaps():andThen(function() -- line: 70
                -- upvalues: v3 (copy)
                v3(false)
            end)
        end

        local MapSaves = p1.MapSaves

        if MapSaves ~= nil then
            MapSaves = MapSaves[1]
        end

        if MapSaves then
            p1.setMapInfo({
                queueType = MapSaves.queueType,
                selectedMap = {
                    id = MapSaves.code,
                    name = MapSaves.name,
                    thumbnail = "rbxassetid://" .. tostring(MapSaves.image)
                }
            })
        else
            p1.setMapInfo(nil)
        end
    end, {})

    local t4 = {
        LayoutOrder = 4,
        Size = UDim2.fromScale(1, 1)
    }
    local t5 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            Padding = UDim.new(0, 8)
        })
    }
    local v10 = #t5
    local t6 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 14)
    }
    local MapSaves = p1.MapSaves

    if MapSaves ~= nil then
        MapSaves = #MapSaves
    end

    if MapSaves == nil then
        MapSaves = 0
    end

    t6.Text = "<b>SELECT MAP SAVE (" .. tostring(MapSaves) .. "/" .. tostring(MapSaveUtil.MAX_MAP_SAVES) .. ")</b>"
    t6.TextXAlignment = Enum.TextXAlignment.Left
    t6.RichText = true
    t6.TextColor3 = Color3.new(1, 1, 1)
    t6.Font = Enum.Font.Roboto
    t6.TextTransparency = 0.1
    t6.TextSize = 14
    t5[v10 + 1] = src.createElement("TextLabel", t6)

    local v12

    if v2 then
        v12 = src.createElement(CircularSpinner, {
            Size = UDim2.fromScale(0.5, 0.5)
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            })
        })
    else
        local MapSaves = p1.MapSaves

        if MapSaves ~= nil then
            local function v13(p3, p4) -- line: 136
                -- upvalues: p1 (copy), v4 (copy), v5 (copy), ColorUtil (copy), src (copy), MapSaveCard (copy), Theme (copy)
                local v14 = v4 and v4.code == p3.code

                return src.createElement(MapSaveCard, {
                    MapSave = p3,
                    OnClick = function() -- OnClick | line: 140
                        -- upvalues: p3 (copy), p1 (copy), v5 (copy)
                        v5(p3)
                        p1.setMapInfo({
                            queueType = p3.queueType,
                            selectedMap = {
                                id = p3.code,
                                name = p3.name
                            }
                        })
                    end,
                    OnHover = function(p5) -- OnHover | line: 150
                        -- upvalues: v14 (copy)
                        if v14 then
                            return nil
                        end

                        local UIStroke = p5:FindFirstChildWhichIsA("UIStroke")

                        if UIStroke then
                            UIStroke.Enabled = true
                        end
                    end,
                    OnHoverOut = function(p6) -- OnHoverOut | line: 159
                        -- upvalues: v14 (copy)
                        if v14 then
                            return nil
                        end

                        local UIStroke = p6:FindFirstChildWhichIsA("UIStroke")

                        if UIStroke then
                            UIStroke.Enabled = false
                        end
                    end,
                    FrameProps = {
                        LayoutOrder = p4
                    }
                }, {
                    src.createElement("UIStroke", {
                        Color = if v14 then Theme.textPrimary else ColorUtil.WHITE,
                        Thickness = v14 and 2 or 1,
                        Enabled = not not v14
                    })
                })
            end

            local v16 = table.create(#MapSaves)

            for v17, v18 in MapSaves do
                v16[v17] = v13(v18, v17 - 1, MapSaves)
            end

            MapSaves = v16
        end

        local t9 = {
            WaitForAbsoluteSize = true,
            ScrollingFrameProps = {
                LayoutOrder = 3,
                Size = UDim2.new(1, 0, 1, 0)
            }
        }
        local t10 = {
            src.createElement("UIPadding", {
                PaddingTop = UDim.new(0, 2),
                PaddingLeft = UDim.new(0, 4)
            }),
            src.createElement("UIGridLayout", {
                FillDirectionMaxCells = 4,
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                CellPadding = UDim2.new(0, 6, 0, 6),
                CellSize = UDim2.new(0.24, -7, 0, 205),
                SortOrder = Enum.SortOrder.LayoutOrder
            })
        }
        local v19 = #t10

        if MapSaves then
            for v20, v21 in MapSaves do
                t10[v19 + v20] = v21
            end
        end

        local v22 = #t10

        for v23, v24 in v6() do
            t10[v22 + v23] = v24
        end

        v12 = src.createElement(AutoCanvasScrollingFrame, t9, t10)
    end

    local t11 = {
        Size = UDim2.new(1, 0, 1, -22)
    }
    local t12 = {}

    t12[#t12 + 1] = v12
    t5[v10 + 2] = src.createElement(Empty, t11, t12)

    return src.createFragment({
        CustomMatchesMapSaves = src.createElement(Empty, t4, t5)
    })
end

return {
    CustomMatchesMapSaves = src2.new(src)(v1)
}
