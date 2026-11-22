-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty = out.ColorUtil, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local MurderGameRole = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "murderer", "murder-game-roles").MurderGameRole
local MurderGameConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "murderer", "murderer-costants").MurderGameConstants
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local MurdererEliminationHighlight = RuntimeLib.import(script, script.Parent, "murderer-elimination-highlight").MurdererEliminationHighlight
local MurdererPlayerBox = RuntimeLib.import(script, script.Parent, "murderer-player-box").MurdererPlayerBox

local function v1(p1, p2) -- line: 14
    -- upvalues: ColorUtil (copy), Empty (copy), src (copy), MurderGameRole (copy), MurderGameConstants (copy), BedwarsImageId (copy), Theme (copy), MurdererEliminationHighlight (copy), MurdererPlayerBox (copy)
    local _ = p2.useState
    local t1 = {
        ResetOnSpawn = false,
        DisplayOrder = 11
    }
    local t2 = {}
    local v2 = #t2
    local t3 = {
        Size = UDim2.fromScale(0.5, 0.45),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5)
    }
    local t4 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.05, 0)
        })
    }
    local _ = #t4
    local civilian = p1.Roles.civilian

    local function v3(p3) -- line: 36
        -- upvalues: p1 (copy), src (copy), MurderGameRole (copy), MurdererPlayerBox (copy)
        local v4

        for v5, v6 in p1.Eliminations do
            local _ = v5 - 1

            if v6.victim.offlinePlayer.userId == p3.userId == true then
                v4 = v6
                break
            end

            v4 = nil
        end

        local v7 = v4 ~= nil
        local Eliminations = p1.Eliminations
        local t5 = {}
        local n1 = 0

        for v8, v9 in Eliminations do
            local _ = v8 - 1

            if v9.killer.offlinePlayer.userId == p3.userId == true then
                n1 += 1
                t5[n1] = v9
            end
        end

        local v10 = #t5

        return src.createElement(MurdererPlayerBox, {
            UserId = p3.userId,
            Role = MurderGameRole.CIVILIAN,
            IsDead = v7,
            NumElims = v10
        })
    end

    local v11 = table.create(#civilian)

    for v12, v13 in civilian do
        v11[v12] = v3(v13, v12 - 1, civilian)
    end

    local t6 = {
        LayoutOrder = 1,
        Size = UDim2.fromScale(1, 0.45)
    }
    local t7 = {
        src.createElement("UIGridLayout", {
            VerticalAlignment = "Center",
            HorizontalAlignment = "Center",
            FillDirection = "Horizontal",
            FillDirectionMaxCells = 6,
            CellSize = UDim2.fromScale(0.1, 0.47),
            CellPadding = UDim2.fromScale(0.01, 0.035)
        })
    }
    local v14 = #t7

    for v15, v16 in v11 do
        t7[v14 + v15] = v16
    end

    local v17 = #t7
    local sheriff = p1.Roles.sheriff

    local function v18(p4) -- line: 99
        -- upvalues: p1 (copy), src (copy), MurderGameRole (copy), MurdererPlayerBox (copy)
        local v19

        for v20, v21 in p1.Eliminations do
            local _ = v20 - 1

            if v21.victim.offlinePlayer.userId == p4.userId == true then
                v19 = v21
                break
            end

            v19 = nil
        end

        local v22 = v19 ~= nil
        local Eliminations = p1.Eliminations
        local t8 = {}
        local n2 = 0

        for v23, v24 in Eliminations do
            local _ = v23 - 1

            if v24.killer.offlinePlayer.userId == p4.userId == true then
                n2 += 1
                t8[n2] = v24
            end
        end

        local v25 = #t8

        return src.createElement(MurdererPlayerBox, {
            UserId = p4.userId,
            Role = MurderGameRole.SHERIFF,
            IsDead = v22,
            NumElims = v25
        })
    end

    local v26 = table.create(#sheriff)

    for v27, v28 in sheriff do
        v26[v27] = v18(v28, v27 - 1, sheriff)
    end

    for v29, v30 in v26 do
        t7[v17 + v29] = v30
    end

    local v31 = #t7
    local murderer = p1.Roles.murderer

    local function v32(p5) -- line: 147
        -- upvalues: p1 (copy), src (copy), MurderGameRole (copy), MurdererPlayerBox (copy)
        local v33

        for v34, v35 in p1.Eliminations do
            local _ = v34 - 1

            if v35.victim.offlinePlayer.userId == p5.userId == true then
                v33 = v35
                break
            end

            v33 = nil
        end

        local v36 = v33 ~= nil
        local Eliminations = p1.Eliminations
        local t9 = {}
        local n3 = 0

        for v37, v38 in Eliminations do
            local _ = v37 - 1

            if v38.killer.offlinePlayer.userId == p5.userId == true then
                n3 += 1
                t9[n3] = v38
            end
        end

        local v39 = #t9

        return src.createElement(MurdererPlayerBox, {
            UserId = p5.userId,
            Role = MurderGameRole.MURDERER,
            IsDead = v36,
            NumElims = v39
        })
    end

    local v40 = table.create(#murderer)

    for v41, v42 in murderer do
        v40[v41] = v32(v42, v41 - 1, murderer)
    end

    for v43, v44 in v40 do
        t7[v31 + v43] = v44
    end

    t4.PlayersContainer = src.createElement(Empty, t6, t7)

    local Eliminations = p1.Eliminations

    local function v45(p6) -- line: 195
        -- upvalues: ColorUtil (copy), src (copy), MurderGameRole (copy), MurderGameConstants (copy), BedwarsImageId (copy), Theme (copy), MurdererEliminationHighlight (copy)
        if p6.victim.role == MurderGameRole.CIVILIAN then
            return nil
        end

        return src.createElement("Frame", {
            BorderSizePixel = 0,
            BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 3.5
            }),
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.1, 0)
            }),
            src.createElement("UIPadding", {
                PaddingTop = UDim.new(0.05, 0),
                PaddingBottom = UDim.new(0.05, 0)
            }),
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                VerticalAlignment = "Center",
                HorizontalAlignment = "Center",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0.025, 0)
            }),
            src.createElement("UIGradient", {
                Rotation = 0,
                Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, MurderGameConstants:getRoleColor(p6.killer.role)),
                    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(51, 51, 51)),
                    ColorSequenceKeypoint.new(1, Color3.fromRGB(51, 51, 51))
                })
            }),
            src.createElement("UIStroke", {
                Thickness = 2,
                Color = ColorUtil.WHITE
            }),
            src.createElement(MurdererEliminationHighlight, {
                UserId = p6.killer.offlinePlayer.userId,
                DisplayName = p6.killer.offlinePlayer.displayName,
                Role = p6.killer.role,
                FrameProps = {
                    LayoutOrder = 1,
                    Size = UDim2.fromScale(0.375, 1)
                }
            }),
            KillIcon = src.createElement("Frame", {
                BackgroundTransparency = 1,
                LayoutOrder = 2,
                Size = UDim2.fromScale(0.2, 0.8)
            }, {
                src.createElement("UIListLayout", {
                    FillDirection = "Vertical",
                    VerticalAlignment = "Center",
                    HorizontalAlignment = "Center",
                    SortOrder = "LayoutOrder",
                    Padding = UDim.new(0.1, 0)
                }),
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                }),
                src.createElement("ImageLabel", {
                    ScaleType = "Fit",
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    Size = UDim2.fromScale(1, 0.5),
                    Image = BedwarsImageId.KILL_ABILITY_ICON
                }),
                src.createElement("TextLabel", {
                    Text = "KILLED",
                    TextScaled = true,
                    Font = "GothamBlack",
                    BackgroundTransparency = 1,
                    LayoutOrder = 2,
                    Size = UDim2.fromScale(1, 0.25),
                    TextColor3 = Theme.mcRed
                })
            }),
            src.createElement(MurdererEliminationHighlight, {
                IsVictim = true,
                UserId = p6.victim.offlinePlayer.userId,
                DisplayName = p6.victim.offlinePlayer.displayName,
                Role = p6.victim.role,
                FrameProps = {
                    LayoutOrder = 3,
                    Size = UDim2.fromScale(0.375, 1)
                }
            })
        })
    end

    local t13 = {}
    local n4 = 0

    for v47, v48 in Eliminations do
        local v49 = v45(v48, v47 - 1, Eliminations)

        if v49 ~= nil then
            n4 += 1
            t13[n4] = v49
        end
    end

    local t14 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 0.5)
    }
    local t15 = {
        src.createElement("UIGridLayout", {
            VerticalAlignment = "Center",
            HorizontalAlignment = "Center",
            FillDirection = "Horizontal",
            FillDirectionMaxCells = 2,
            CellSize = UDim2.fromScale(0.45, 0.4),
            CellPadding = UDim2.fromScale(0.01, 0.05)
        })
    }
    local v50 = #t15

    for v51, v52 in t13 do
        t15[v50 + v51] = v52
    end

    t4.EliminationsContainer = src.createElement(Empty, t14, t15)
    t2[v2 + 1] = src.createElement(Empty, t3, t4)

    return src.createFragment({
        MurderEndGameScreen = src.createElement("ScreenGui", t1, t2)
    })
end

return {
    MurdererMatchEndScreen = src2.new(src)(v1)
}
