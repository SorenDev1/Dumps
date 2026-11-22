-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, ColorUtil, DeviceUtil, Empty = out.AutoCanvasScrollingFrame, out.ColorUtil, out.DeviceUtil, out.Empty
local OfflinePlayerUtil = out.OfflinePlayerUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local AutoCompleteSearchbar = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "auto-complete-searchbar").AutoCompleteSearchbar
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local HostPanelPlayerRow = RuntimeLib.import(script, script.Parent, "host-panel-player-row").HostPanelPlayerRow
local t1 = {
    [OfflinePlayerUtil.Dummy.oiogy.userId] = "Red",
    [OfflinePlayerUtil.Dummy.spleenhook.userId] = "Blue",
    [OfflinePlayerUtil.Dummy.SnickTrix.userId] = "Blue"
}

local function v1(p1, p2) -- line: 21
    -- upvalues: AutoCanvasScrollingFrame (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), OfflinePlayerUtil (copy), KnitClient (copy), src (copy), Players (copy), AutoCompleteSearchbar (copy), Theme (copy), HostPanelPlayerRow (copy), t1 (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2

    if DeviceUtil.isHoarceKat() then
        v2 = {
            OfflinePlayerUtil.Dummy.oiogy,
            OfflinePlayerUtil.Dummy.spleenhook,
            OfflinePlayerUtil.Dummy.SnickTrix
        }
    else
        local Players2 = Players:GetPlayers()

        local function v3(p3) -- line: 27
            -- upvalues: OfflinePlayerUtil (copy)
            return OfflinePlayerUtil.getOfflinePlayer(p3)
        end

        v2 = table.create(#Players2)

        for v4, player in Players2 do
            local _ = v4 - 1

            v2[v4] = OfflinePlayerUtil.getOfflinePlayer(player)
        end
    end

    local v5, v6 = useState(v2)
    local v7, v8 = useState(if DeviceUtil.isHoarceKat() then t1 else {})
    local v9, v10 = useState(false)

    useEffect(function() -- line: 44
        -- upvalues: v8 (copy), v10 (copy), DeviceUtil (copy), KnitClient (copy)
        if DeviceUtil.isHoarceKat() then
            return nil
        end

        local v11 = KnitClient.Controllers.TeamController:getTeams()

        local function v12(p4, p5) -- line: 49
            for _, v13 in p5.members do
                p4[v13.userId] = p5.name
            end

            return p4
        end

        local v14 = {}

        for i = 1, #v11 do
            v14 = v12(v14, v11[i], i - 1, v11)
        end

        if v14 then
            v8(v14)
        end

        if not DeviceUtil.isHoarceKat() and KnitClient.Controllers.PermissionController:hasAnyPermissions({ "anticheat_mod", "admin", "artist", "director" }) then
            v10(true)
        end
    end, {})

    local function v15(p6, p7) -- line: 81
        -- upvalues: v2 (ref), v6 (copy)
        if p6 == "" then
            return v6(v2)
        end

        local t2 = {}
        local n1 = 0

        for v16, v17 in v2 do
            local _ = v16 - 1
            local displayName = v17.displayName
            local v18 = table.find(p7, displayName) ~= nil

            if not v18 then
                local name = v17.name

                v18 = table.find(p7, name) ~= nil
            end

            if v18 == true then
                n1 += 1
                t2[n1] = v17
            end
        end

        v6(t2)
    end

    local t3 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 10)
        }),
        src.createElement("TextLabel", {
            AutomaticSize = "Y",
            SizeConstraint = "RelativeXX",
            Text = "<b>PLAYERS</b>",
            TextScaled = true,
            RichText = true,
            Font = "Roboto",
            TextXAlignment = "Left",
            TextYAlignment = "Bottom",
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0),
            TextColor3 = Theme.textPrimary
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 20
            })
        })
    }
    local v19 = #t3
    local t4 = {
        Size = UDim2.new(1, 0, 0, 30)
    }

    local function v20(p8, p9) -- line: 138
        table.insert(p8, {
            key = p9.displayName,
            aliases = { p9.name }
        })

        return p8
    end

    local t6 = {}

    for i = 1, #v2 do
        local v21 = v2[i]
        local _ = i - 1

        table.insert(t6, {
            key = v21.displayName,
            aliases = { v21.name }
        })
    end

    t4.Items = t6
    t4.InputText = ""
    t4.OnTextChange = v15
    t4.PlaceHolderText = "Search User"
    t4.LayoutOrder = 2
    t3[v19 + 1] = src.createElement(AutoCompleteSearchbar, t4)
    t3.ColumnHeaders = src.createFragment({
        ColumnHeaders = src.createElement(Empty, {
            LayoutOrder = 3,
            Size = UDim2.new(1, 0, 0, 20)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                VerticalAlignment = "Center",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0, 12)
            }),
            src.createElement("UIPadding", {
                PaddingLeft = UDim.new(0.03, 0),
                PaddingRight = UDim.new(0.03, 0)
            }),
            src.createElement("TextLabel", {
                Text = "<b>Player</b>",
                TextScaled = true,
                RichText = true,
                Font = "Roboto",
                TextXAlignment = "Left",
                TextYAlignment = "Bottom",
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.fromScale(0.4, 1),
                TextColor3 = ColorUtil.WHITE
            }, {
                src.createElement("UITextSizeConstraint", {
                    MaxTextSize = 18
                })
            }),
            src.createElement(Empty, {
                LayoutOrder = 2,
                Size = UDim2.new(0.6, -12, 1, 0)
            }, {
                src.createElement("UIListLayout", {
                    FillDirection = "Horizontal",
                    HorizontalAlignment = "Right",
                    VerticalAlignment = "Bottom",
                    SortOrder = "LayoutOrder",
                    Padding = UDim.new(0, 8)
                }),
                src.createElement("TextLabel", {
                    Text = "<b>Max Health</b>",
                    TextScaled = true,
                    RichText = true,
                    Font = "Roboto",
                    TextXAlignment = "Left",
                    TextYAlignment = "Bottom",
                    BackgroundTransparency = 1,
                    LayoutOrder = 2,
                    Size = UDim2.fromScale(0.25, 1),
                    TextColor3 = ColorUtil.WHITE
                }, {
                    src.createElement("UITextSizeConstraint", {
                        MaxTextSize = 18
                    })
                }),
                src.createElement("TextLabel", {
                    Text = "<b>Team</b>",
                    TextScaled = true,
                    RichText = true,
                    Font = "Roboto",
                    TextXAlignment = "Left",
                    TextYAlignment = "Bottom",
                    BackgroundTransparency = 1,
                    LayoutOrder = 3,
                    Size = UDim2.new(0.25, -8, 1, 0),
                    TextColor3 = ColorUtil.WHITE
                }, {
                    src.createElement("UITextSizeConstraint", {
                        MaxTextSize = 18
                    })
                }),
                src.createElement("TextLabel", {
                    Text = "<b>Actions</b>",
                    TextScaled = true,
                    RichText = true,
                    Font = "Roboto",
                    TextXAlignment = "Left",
                    TextYAlignment = "Bottom",
                    BackgroundTransparency = 1,
                    LayoutOrder = 4,
                    Size = UDim2.new(0.25, -8, 1, 0),
                    TextColor3 = ColorUtil.WHITE
                }, {
                    src.createElement("UITextSizeConstraint", {
                        MaxTextSize = 18
                    })
                })
            })
        })
    })

    local v22 = next(v7) ~= nil

    if v22 then
        local function v23(p10, p11) -- line: 255
            return string.lower(p10.displayName) < string.lower(p11.displayName)
        end

        table.sort(v5, v23)
        v22 = table.create(#v5)

        for v24, v25 in v5 do
            local t8 = {
                OfflinePlayer = v25,
                Index = v24 - 1
            }

            t8.Team = v7[v25.userId]
            t8.HasGameBanPermission = v9
            t8.store = p1.store
            v22[v24] = src.createElement(HostPanelPlayerRow, t8)
        end
    end

    local t9 = {
        AdditionalSpace = 40,
        ScrollingFrameProps = {
            LayoutOrder = 4,
            Size = UDim2.new(1, 0, 1, -100)
        }
    }
    local t10 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            Padding = UDim.new(0, 4)
        })
    }
    local v26 = #t10

    if v22 then
        for v27, v28 in v22 do
            t10[v26 + v27] = v28
        end
    end

    t3[v19 + 2] = src.createElement(AutoCanvasScrollingFrame, t9, t10)

    return src.createFragment(t3)
end

return {
    HostPanelPlayersTab = src2.new(src)(v1)
}
