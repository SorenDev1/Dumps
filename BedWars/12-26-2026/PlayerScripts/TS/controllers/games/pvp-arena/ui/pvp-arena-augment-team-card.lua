-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty = out.ColorUtil, out.Empty
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local PvPArenaAugmentIcon = RuntimeLib.import(script, script.Parent, "pvp-arena-augment-icon").PvPArenaAugmentIcon

local function v2(p1, p2) -- line: 13
    -- upvalues: ColorUtil (copy), Empty (copy), v1 (copy), src (copy), TweenService (copy), Theme (copy), PvPArenaAugmentIcon (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v3 = src.createRef()

    useEffect(function() -- line: 17
        -- upvalues: v3 (copy), TweenService (copy)
        local v4 = v3:getValue()

        if not v4 then
            return nil
        end

        TweenService:Create(v4, TweenInfo.new(1), {
            Position = UDim2.fromScale(0, 0)
        }):Play()
    end, {})

    local v5 = v1.values(p1.team.members)

    local function v6(p3, p4) -- line: 28
        -- upvalues: p1 (copy), ColorUtil (copy), Empty (copy), v1 (copy), src (copy), Theme (copy), PvPArenaAugmentIcon (copy)
        local t1 = {}
        local v7 = #t1
        local t2 = {
            ZIndex = -9,
            Size = UDim2.fromScale(0.485, 1)
        }
        local t3 = {
            src.createElement("UIPadding", {
                PaddingTop = UDim.new(0.06, 0),
                PaddingBottom = UDim.new(0.06, 0),
                PaddingLeft = UDim.new(0.03, 0),
                PaddingRight = UDim.new(0.03, 0)
            })
        }
        local v8 = #t3
        local t4 = {
            ZIndex = -9,
            Size = UDim2.fromScale(0.25, 1)
        }
        local t5 = {}
        local _ = #t5
        local t6 = {
            BackgroundTransparency = 0.1,
            Size = UDim2.fromScale(1, 1),
            SizeConstraint = Enum.SizeConstraint.RelativeXX,
            BackgroundColor3 = ColorUtil.WHITE
        }
        local userId = p3.userId

        t6.Image = if userId ~= 0 and userId == userId and userId then "rbxthumb://type=AvatarHeadShot&id=" .. tostring(p3.userId) .. "&w=48&h=48" else nil
        t6.ZIndex = -9
        t5["PlayerCard" .. tostring(p3.userId)] = src.createElement("ImageLabel", t6, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(1, 0)
            }),
            src.createElement("UIStroke", {
                Thickness = 3,
                Transparency = 0,
                Color = Theme.backgroundSecondary
            })
        })
        t3[v8 + 1] = src.createElement(Empty, t4, t5)

        local userIdAugmentMap = p1.userIdAugmentMap

        if userIdAugmentMap ~= nil then
            userIdAugmentMap = userIdAugmentMap[p3.userId]

            if userIdAugmentMap ~= nil then
                local function v9(p5) -- line: 75
                    -- upvalues: src (copy), PvPArenaAugmentIcon (copy)
                    return src.createFragment({
                        ["PvPArenaAugmentIcon" .. p5] = src.createElement(PvPArenaAugmentIcon, {
                            EnableTooltip = true,
                            Augment = p5,
                            FrameProps = {
                                ZIndex = -9
                            }
                        }, {
                            src.createElement("UIAspectRatioConstraint", {
                                AspectRatio = 1
                            })
                        })
                    })
                end

                local v11 = table.create(#userIdAugmentMap)

                for v12, v13 in userIdAugmentMap do
                    v11[v12] = v9(v13, v12 - 1, userIdAugmentMap)
                end

                userIdAugmentMap = v11
            end
        end

        local t7 = {
            ZIndex = -9,
            Size = UDim2.fromScale(0.75, 1),
            Position = UDim2.fromScale(0.25, 0)
        }
        local t8 = {
            src.createElement("UIGridLayout", {
                FillDirectionMaxCells = 3,
                FillDirection = Enum.FillDirection.Horizontal,
                CellSize = UDim2.fromScale(0.3, 0.5),
                CellPadding = UDim2.fromOffset(0, 0)
            })
        }
        local v14 = #t8

        if userIdAugmentMap then
            for v15, v16 in userIdAugmentMap do
                t8[v14 + v15] = v16
            end
        end

        t3[v8 + 2] = src.createElement(Empty, t7, t8)
        t1[v7 + 1] = src.createElement(Empty, t2, t3)

        local v17 = p4 < #v1.values(p1.team.members) - 1 and src.createFragment({
            Divider = src.createElement("Frame", {
                BorderSizePixel = 0,
                ZIndex = -9,
                Size = UDim2.fromScale(0.01, 1),
                BackgroundColor3 = Theme.backgroundTertiary
            })
        })

        if v17 then
            t1[v7 + 2] = v17
        end

        return src.createFragment(t1)
    end

    local v19 = table.create(#v5)

    for v20, v21 in v5 do
        v19[v20] = v6(v21, v20 - 1, v5)
    end

    local t9 = {
        Size = UDim2.fromScale(2, 1),
        ZIndex = -99,
        [src.Ref] = v3,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.fromScale(2, 0),
        BackgroundColor3 = Theme.backgroundSecondary
    }
    local t10 = {
        src.createElement("UIStroke", {
            Thickness = 3,
            Transparency = 0,
            Color = Theme.backgroundTertiary
        }),
        src.createElement("UIListLayout", {
            SortOrder = Enum.SortOrder.LayoutOrder,
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = Enum.HorizontalAlignment.Left
        })
    }
    local v22 = #t10

    for v23, v24 in v19 do
        t10[v22 + v23] = v24
    end

    return src.createFragment({
        ["PvpArenaAugmentTeamCard" .. p1.team.id] = src.createElement("Frame", t9, t10)
    })
end

local v25 = src2.new(src)(v2)

return {
    PvpArenaAugmentTeamCard = src3.connect(function(p6, p7) -- line: 169
        local t11 = {}

        for v26, v27 in p7 do
            t11[v26] = v27
        end

        local pvpArena = p6.Bedwars.pvpArena

        t11.userIdAugmentMap = if pvpArena ~= nil then pvpArena.userIdAugmentMap else pvpArena

        return t11
    end)(v25)
}
