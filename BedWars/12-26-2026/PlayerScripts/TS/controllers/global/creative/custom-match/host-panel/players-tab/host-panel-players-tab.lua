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

        for v5, player in Players2 do
            local _ = v5 - 1

            v2[v5] = OfflinePlayerUtil.getOfflinePlayer(player)
        end
    end

    local v6, v7 = useState(v2)
    local v8, v9 = useState(if DeviceUtil.isHoarceKat() then t1 else {})
    local v10, v11 = useState(false)

    useEffect(function() -- line: 44
        -- upvalues: v9 (copy), v11 (copy), DeviceUtil (copy), KnitClient (copy)
        if DeviceUtil.isHoarceKat() then
            return nil
        end

        local v12 = KnitClient.Controllers.TeamController:getTeams()

        local function v13(p4, p5) -- line: 49
            for _, v14 in p5.members do
                p4[v14.userId] = p5.name
            end

            return p4
        end

        local v15 = {}

        for i = 1, #v12 do
            v15 = v13(v15, v12[i], i - 1, v12)
        end

        if v15 then
            v9(v15)
        end

        if not DeviceUtil.isHoarceKat() and KnitClient.Controllers.PermissionController:hasAnyPermissions({ "anticheat_mod", "admin", "artist", "director" }) then
            v11(true)
        end
    end, {})

    local function v16(p6, p7) -- line: 81
        -- upvalues: v2 (ref), v7 (copy)
        if p6 == "" then
            return v7(v2)
        end

        local t2 = {}
        local n1 = 0

        for v17, v18 in v2 do
            local _ = v17 - 1
            local displayName = v18.displayName
            local v19 = table.find(p7, displayName) ~= nil

            if not v19 then
                local name = v18.name

                v19 = table.find(p7, name) ~= nil
            end

            if v19 == true then
                n1 += 1
                t2[n1] = v18
            end
        end

        v7(t2)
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
    local v20 = #t3
    local t4 = {
        Size = UDim2.new(1, 0, 0, 30)
    }

    local function v21(p8, p9) -- line: 138
        table.insert(p8, {
            key = p9.displayName,
            aliases = { p9.name }
        })

        return p8
    end

    local t6 = {}

    for i = 1, #v2 do
        local v22 = v2[i]
        local _ = i - 1

        table.insert(t6, {
            key = v22.displayName,
            aliases = { v22.name }
        })
    end

    t4.Items = t6
    t4.InputText = ""
    t4.OnTextChange = v16
    t4.PlaceHolderText = "Search User"
    t4.LayoutOrder = 2
    t3[v20 + 1] = src.createElement(AutoCompleteSearchbar, t4)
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

    local v23 = next(v8) ~= nil

    if v23 then
        local function v24(p10, p11) -- line: 255
            return string.lower(p10.displayName) < string.lower(p11.displayName)
        end

        table.sort(v6, v24)
        v23 = table.create(#v6)

        for v26, v27 in v6 do
            local t8 = {
                OfflinePlayer = v27,
                Index = v26 - 1
            }

            t8.Team = v8[v27.userId]
            t8.HasGameBanPermission = v10
            t8.store = p1.store
            v23[v26] = src.createElement(HostPanelPlayerRow, t8)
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
    local v28 = #t10

    if v23 then
        for v29, v30 in v23 do
            t10[v28 + v29] = v30
        end
    end

    t3[v20 + 2] = src.createElement(AutoCanvasScrollingFrame, t9, t10)

    return src.createFragment(t3)
end

return {
    HostPanelPlayersTab = src2.new(src)(v1)
}
