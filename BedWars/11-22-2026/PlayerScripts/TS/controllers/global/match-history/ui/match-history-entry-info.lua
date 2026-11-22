-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, AutoSizedText, ColorUtil, DeviceUtil = out.AutoCanvasScrollingFrame, out.AutoSizedText, out.ColorUtil, out.DeviceUtil
local Empty, Padding, StringUtil = out.Empty, out.Padding, out.StringUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local getBedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").getBedwarsKitMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function getOrdinal(p1) -- line: 18
    local t1 = {
        "th",
        "st",
        "nd",
        "rd"
    }
    local v2 = p1 % 100

    if v2 >= 11 and v2 <= 13 then
        return tostring(p1) .. "th"
    end

    local v3 = t1[p1 % 10 + 1]

    if v3 == "" or not v3 then
        v3 = t1[1]
    end

    return tostring(p1) .. v3
end

local t2 = {
    TEAM = 0.6,
    KILLS = 0.35,
    BED_BREAKS = 0.35,
    FINAL_KILLS = 0.35,
    DAMAGE = 0.35
}

local function v4(p2, p3) -- line: 38
    -- upvalues: AutoCanvasScrollingFrame (copy), AutoSizedText (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), Padding (copy), StringUtil (copy), KnitClient (copy), v1 (copy), src (copy), getBedwarsKitMeta (copy), BedwarsImageId (copy), Theme (copy), getOrdinal (copy), t2 (copy)
    local _ = p3.useState
    local v5 = if DeviceUtil.isHoarceKat() then true else KnitClient.Controllers.PermissionController:hasAnyPermissions({ "admin", "anticheat_mod" })

    local function v6(p4) -- line: 41
        -- upvalues: v1 (copy), t2 (copy)
        local v7 = v1.values(t2)

        local function v8(p5, p6) -- line: 43
            return p5 + p6
        end

        local n1 = 0

        for i = 1, #v7 do
            local v10 = v7[i]
            local _ = i - 1

            n1 += v10
        end

        return t2[p4] / n1 / 1
    end

    local function v11(p7) -- line: 59
        -- upvalues: p2 (copy), v6 (copy), v5 (copy), ColorUtil (copy), Empty (copy), Padding (copy), StringUtil (copy), src (copy), getBedwarsKitMeta (copy), BedwarsImageId (copy)
        local v12

        for v13, v14 in p2.match.players do
            local _ = v13 - 1

            if tostring(v14.playerInfo.userId) == tostring(p7.userId) == true then
                v12 = v14
                break
            end

            v12 = nil
        end

        local offlinePlayer = p7.offlinePlayer
        local t3 = {
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 0, 30),
            BackgroundTransparency = p7.highlight and 0.75 or 1
        }
        local t4 = {
            src.createElement(Padding, {
                Padding = {
                    Horizontal = 8
                }
            }),
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                VerticalAlignment = "Center",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0, 4)
            })
        }
        local v16 = #t4
        local v17

        if v5 then
            v17 = (if v12 == nil then v12 else v12.partyId) ~= nil
            v17 = v17 and src.createFragment({
                PartyIdContainer = src.createElement("Frame", {
                    SizeConstraint = "RelativeYY",
                    BackgroundTransparency = 0.3,
                    Size = UDim2.new(0.85, 0, 0.85, 0),
                    BackgroundColor3 = ColorUtil.WHITE
                }, {
                    src.createElement("UIAspectRatioConstraint", {
                        AspectRatio = 1
                    }),
                    src.createElement("UICorner", {
                        CornerRadius = UDim.new(1, 0)
                    }),
                    PartyId = src.createElement("TextLabel", {
                        TextScaled = true,
                        BackgroundTransparency = 1,
                        Size = UDim2.fromScale(0.8, 0.8),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.fromScale(0.5, 0.5),
                        Text = string.sub(tostring(v12.partyId), 0, 6),
                        TextColor3 = ColorUtil.BLACK,
                        Font = Enum.Font.GothamBold
                    })
                })
            })
        else
            v17 = v5
        end

        local t9 = {
            LayoutOrder = 1,
            Size = UDim2.fromScale(v6("TEAM"), 1)
        }
        local t10 = {
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                VerticalAlignment = "Center",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0, 4)
            })
        }
        local v19 = #t10

        if v17 then
            t10[v19 + 1] = v17
        end

        local v20 = #t10
        local t11 = {
            Size = UDim2.fromScale(1, 1),
            SizeConstraint = Enum.SizeConstraint.RelativeYY
        }
        local v21 = if v12 == nil then v12 else v12.bedwars.kit
        local renderImage

        if v21 then
            renderImage = getBedwarsKitMeta(v12.bedwars.kit).renderImage

            if renderImage == nil then
                renderImage = BedwarsImageId.NONE_KIT_RENDER
            end
        else
            renderImage = BedwarsImageId.NONE_KIT_RENDER
        end

        t11.Image = renderImage
        t11.BackgroundTransparency = 1
        t11.LayoutOrder = 1
        t10.KitImage = src.createElement("ImageLabel", t11, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            })
        })
        t10[v20 + 1] = src.createElement(Empty, {
            LayoutOrder = 3,
            Size = UDim2.fromScale(0.9, 1)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                Padding = UDim.new(0, 0)
            }),
            PlayerDisplayname = src.createElement("TextBox", {
                PlaceholderText = "",
                Size = UDim2.new(1, 0, 0.525, 0),
                Text = offlinePlayer.displayName,
                BackgroundTransparency = 1,
                AutoLocalize = false,
                TextScaled = true,
                Font = Enum.Font.SourceSansBold,
                TextColor3 = Color3.fromRGB(255, 255, 255),
                TextXAlignment = "Left",
                LayoutOrder = 1,
                TextEditable = false,
                ClearTextOnFocus = false,
                [src.Change.Text] = function(p8) -- line: 193
                    -- upvalues: offlinePlayer (copy)
                    p8.Text = offlinePlayer.displayName
                end
            }),
            PlayerUsernameWrapper = src.createElement(Empty, {
                LayoutOrder = 2,
                Size = UDim2.new(1, 0, 0.475, 0)
            }, {
                src.createElement("UIListLayout", {
                    FillDirection = "Horizontal",
                    SortOrder = "LayoutOrder"
                }),
                ["@"] = src.createElement("TextLabel", {
                    Text = "@",
                    BackgroundTransparency = 1,
                    AutomaticSize = "X",
                    BorderSizePixel = 0,
                    AutoLocalize = false,
                    LayoutOrder = 1,
                    Size = UDim2.new(0, 0, 1, 0),
                    Font = Enum.Font.SourceSans,
                    TextColor3 = Color3.fromRGB(191, 191, 191)
                }),
                PlayerUsername = src.createElement("TextBox", {
                    PlaceholderText = "",
                    Size = UDim2.new(1, 0, 1, 0),
                    Text = offlinePlayer.name,
                    BackgroundTransparency = 1,
                    AutoLocalize = false,
                    TextScaled = true,
                    Font = Enum.Font.SourceSans,
                    TextColor3 = Color3.fromRGB(191, 191, 191),
                    TextXAlignment = "Left",
                    LayoutOrder = 2,
                    TextEditable = false,
                    ClearTextOnFocus = false,
                    [src.Change.Text] = function(p9) -- line: 230
                        -- upvalues: offlinePlayer (copy)
                        p9.Text = offlinePlayer.name
                    end
                })
            })
        })
        t4[v16 + 1] = src.createElement(Empty, t9, t10)

        local t18 = {
            Size = UDim2.fromScale(v6("KILLS"), 1)
        }
        local v23 = if v12 == nil then v12 else v12.generic.kills.playerKills

        if v23 == nil then
            v23 = 0
        end

        t18.Text = tostring(v23)
        t18.Font = Enum.Font.Roboto
        t18.TextColor3 = Color3.fromRGB(255, 255, 255)
        t18.TextTransparency = 0.2
        t18.TextSize = 14
        t18.BackgroundTransparency = 1
        t18.LayoutOrder = 4
        t4[v16 + 2] = src.createElement("TextLabel", t18)

        local t19 = {
            Size = UDim2.fromScale(v6("BED_BREAKS"), 1)
        }
        local v24 = if v12 == nil then v12 else v12.bedwars.bedBreaks

        if v24 == nil then
            v24 = 0
        end

        t19.Text = tostring(v24)
        t19.Font = Enum.Font.Roboto
        t19.TextColor3 = Color3.fromRGB(255, 255, 255)
        t19.TextTransparency = 0.2
        t19.TextSize = 14
        t19.BackgroundTransparency = 1
        t19.LayoutOrder = 5
        t4[v16 + 3] = src.createElement("TextLabel", t19)

        local t20 = {
            Size = UDim2.fromScale(v6("FINAL_KILLS"), 1)
        }
        local v25 = if v12 == nil then v12 else v12.bedwars.finalKills

        if v25 == nil then
            v25 = 0
        end

        t20.Text = tostring(v25)
        t20.Font = Enum.Font.Roboto
        t20.TextColor3 = Color3.fromRGB(255, 255, 255)
        t20.TextTransparency = 0.2
        t20.TextSize = 14
        t20.BackgroundTransparency = 1
        t20.LayoutOrder = 6
        t4[v16 + 4] = src.createElement("TextLabel", t20)

        local t21 = {
            Size = UDim2.fromScale(v6("DAMAGE"), 1)
        }
        local _math = math

        if v12 ~= nil then
            v12 = v12.generic.damageDealt
        end

        if v12 == nil then
            v12 = 0
        end

        t21.Text = StringUtil.formatNumberWithCommas((_math.round(v12)))
        t21.Font = Enum.Font.Roboto
        t21.TextColor3 = Color3.fromRGB(255, 255, 255)
        t21.TextTransparency = 0.2
        t21.TextSize = 14
        t21.BackgroundTransparency = 1
        t21.LayoutOrder = 7
        t4[v16 + 5] = src.createElement("TextLabel", t21)

        return src.createElement("Frame", t3, t4)
    end

    local function v26(p10) -- line: 318
        -- upvalues: p2 (copy), v6 (copy), v11 (copy), AutoCanvasScrollingFrame (copy), Padding (copy), v1 (copy), src (copy), Theme (copy), getOrdinal (copy)
        local team = p10.team
        local t22 = {
            LayoutOrder = 2,
            BorderSizePixel = 0,
            BackgroundColor3 = Theme.backgroundSecondary
        }
        local t23 = {
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0, 4)
            }),
            TableHeader = src.createElement("Frame", {
                BorderSizePixel = 0,
                LayoutOrder = 1,
                Size = UDim2.fromScale(1, 0.15),
                BackgroundColor3 = Theme.backgroundTertiaryCard
            }, {
                src.createElement(Padding, {
                    Padding = {
                        Horizontal = 8,
                        Vertical = 6
                    }
                }),
                src.createElement("UIListLayout", {
                    FillDirection = "Horizontal",
                    VerticalAlignment = "Center",
                    Padding = UDim.new(0, 4)
                }),
                src.createElement("TextLabel", {
                    TextSize = 14,
                    RichText = true,
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(v6("TEAM"), 1),
                    Text = team.name .. " Team" .. "  <font color=\"#FFFFFF\">(" .. getOrdinal(team.placement + 1) .. ")</font>",
                    FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                    TextColor3 = Color3.fromHex(team.colorHex),
                    TextXAlignment = Enum.TextXAlignment.Left
                }),
                src.createElement("TextLabel", {
                    Text = "Kills",
                    TextSize = 14,
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(v6("KILLS"), 1),
                    Font = Enum.Font.Roboto,
                    TextColor3 = Color3.fromHex(team.colorHex)
                }),
                src.createElement("TextLabel", {
                    Text = "Bed Breaks",
                    TextSize = 14,
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(v6("BED_BREAKS"), 1),
                    Font = Enum.Font.Roboto,
                    TextColor3 = Color3.fromHex(team.colorHex)
                }),
                src.createElement("TextLabel", {
                    Text = "Final Kills",
                    TextSize = 14,
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(v6("FINAL_KILLS"), 1),
                    Font = Enum.Font.Roboto,
                    TextColor3 = Color3.fromHex(team.colorHex)
                }),
                src.createElement("TextLabel", {
                    Text = "Damage",
                    TextSize = 14,
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(v6("DAMAGE"), 1),
                    Font = Enum.Font.Roboto,
                    TextColor3 = Color3.fromHex(team.colorHex)
                })
            })
        }
        local v27 = #t23
        local t24 = {}
        local n2 = 0

        for v28, v29 in (v1.entries(team.members)) do
            local _ = v28 - 1
            local v30 = v29[1]
            local v31 = v29[2]
            local v32 = if v30 == p2.userId then src.createElement(v11, {
                highlight = true,
                LayoutOrder = 1,
                userId = v30,
                offlinePlayer = v31
            }) else nil

            if v32 ~= nil then
                n2 += 1
                t24[n2] = v32
            end
        end

        local t25 = {
            ScrollingFrameProps = {
                Name = "TableRows",
                LayoutOrder = 2,
                Size = UDim2.new(1, 0, 0.85, -4)
            }
        }
        local t26 = {
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                SortOrder = "LayoutOrder"
            })
        }
        local v33 = #t26

        for v34, v35 in t24 do
            t26[v33 + v34] = v35
        end

        local v36 = #t26
        local t27 = {}
        local n3 = 0

        for v37, v38 in (v1.entries(team.members)) do
            local v39 = v37 - 1
            local v40 = v38[1]
            local v41 = v38[2]
            local v42 = if v40 == p2.userId then nil else src.createElement(v11, {
                userId = v40,
                offlinePlayer = v41,
                LayoutOrder = v39 + 2
            })

            if v42 ~= nil then
                n3 += 1
                t27[n3] = v42
            end
        end

        for v43, v44 in t27 do
            t26[v36 + v43] = v44
        end

        t23[v27 + 1] = src.createElement(AutoCanvasScrollingFrame, t25, t26)

        return src.createElement("Frame", t22, t23)
    end

    local t28 = {
        ScrollingFrameProps = {
            LayoutOrder = 3,
            Size = UDim2.new(1, 0, 0.79, -70)
        }
    }
    local t29 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 4)
        }),
        src.createElement(AutoSizedText, {
            TextSize = 10,
            Text = "Match Id: " .. p2.match.matchId,
            Font = Enum.Font.SourceSans,
            TextColor3 = Color3.fromRGB(191, 191, 191),
            TextXAlignment = Enum.TextXAlignment.Left,
            Limits = Vector2.new(300, 60)
        })
    }
    local v45 = #t29
    local teams = p2.match.teams
    local t30 = {}
    local n4 = 0

    for v46, v47 in teams do
        local _ = v46 - 1
        local v48 = if v47.members[p2.userId] == nil then nil else src.createElement(v26, {
            layoutOrder = 1,
            team = v47
        })

        if v48 ~= nil then
            n4 += 1
            t30[n4] = v48
        end
    end

    local t31 = {
        AutomaticSize = "Y",
        LayoutOrder = 2,
        Size = UDim2.new(1, 0, 0, 0)
    }
    local t32 = {
        src.createElement("UIGridLayout", {
            FillDirection = "Horizontal",
            FillDirectionMaxCells = 1,
            HorizontalAlignment = "Center",
            SortOrder = "LayoutOrder",
            CellSize = UDim2.new(1, 0, 0, 160),
            CellPadding = UDim2.new(0, 0, 0, 0)
        })
    }
    local v49 = #t32

    for v50, v51 in t30 do
        t32[v49 + v50] = v51
    end

    local v52 = #t32
    local teams2 = p2.match.teams

    local function v53(p11, p12) -- line: 534
        return p11.placement < p12.placement
    end

    table.sort(teams2, v53)

    local t33 = {}
    local n5 = 0

    for v54, v55 in teams2 do
        local v56 = v54 - 1
        local v57 = if v55.members[p2.userId] == nil then src.createElement(v26, {
            team = v55,
            layoutOrder = v56 + 2
        }) else nil

        if v57 ~= nil then
            n5 += 1
            t33[n5] = v57
        end
    end

    for v58, v59 in t33 do
        t32[v52 + v58] = v59
    end

    t29[v45 + 1] = src.createElement(Empty, t31, t32)

    return src.createElement(AutoCanvasScrollingFrame, t28, t29)
end

return {
    MatchHistoryEntryInfo = src2.new(src)(v4)
}
