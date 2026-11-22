-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Countdown, Empty = out.ColorUtil, out.Countdown, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local ClanBorderMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-border-meta").ClanBorderMeta
local ClanWarUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-war", "clan-war").ClanWarUtils
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local ClanWarMedalsDisplay = RuntimeLib.import(script, script.Parent.Parent, "war-tab", "clan-war-medals-display").ClanWarMedalsDisplay

local function v1(p1, p2) -- line: 14
    -- upvalues: ColorUtil (copy), Countdown (copy), Empty (copy), src (copy), ClientStore (copy), ClanBorderMeta (copy), ClanWarUtils (copy), Theme (copy), ClanWarMedalsDisplay (copy)
    local _ = p2.useState
    local myClan = ClientStore:getState().Clans.myClan

    local function v2(p3) -- line: 17
        -- upvalues: ColorUtil (copy), Empty (copy), src (copy)
        local Stat, Value = p3.Stat, p3.Value

        return src.createElement(Empty, {
            Size = UDim2.fromScale(1, 0.2)
        }, {
            src.createElement("TextLabel", {
                AutomaticSize = "Y",
                SizeConstraint = "RelativeXX",
                Font = "Roboto",
                TextXAlignment = "Left",
                TextScaled = true,
                RichText = true,
                TextTransparency = 0.3,
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 0),
                TextColor3 = ColorUtil.WHITE,
                Text = Stat
            }, {
                src.createElement("UITextSizeConstraint", {
                    MaxTextSize = 16
                })
            }),
            src.createElement("TextLabel", {
                AutomaticSize = "Y",
                SizeConstraint = "RelativeXX",
                Font = "Roboto",
                TextXAlignment = "Right",
                TextScaled = true,
                RichText = true,
                BackgroundTransparency = 1,
                AutoLocalize = false,
                Size = UDim2.fromScale(1, 0),
                Position = UDim2.fromScale(1, 0),
                AnchorPoint = Vector2.new(1, 0),
                TextColor3 = ColorUtil.WHITE,
                Text = "<b>" .. Value .. "</b>"
            }, {
                src.createElement("UITextSizeConstraint", {
                    MaxTextSize = 16
                })
            })
        })
    end

    local t1 = {}

    for v3, v4 in p1 do
        t1[v3] = v4
    end

    t1.GuestView = nil
    t1.Clan = nil

    local t2 = {}

    for v5, v6 in t1 do
        t2[v5] = v6
    end

    local t3 = {
        src.createElement("UIPadding", {
            PaddingLeft = UDim.new(0.05, 0),
            PaddingRight = UDim.new(0.05, 0),
            PaddingBottom = UDim.new(0.1, 0),
            PaddingTop = UDim.new(0.1, 0)
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.1, 0)
        })
    }
    local _ = #t3
    local t4 = {
        Size = UDim2.fromScale(0.5, 1)
    }
    local t5 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Top",
            HorizontalAlignment = "Left",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.05, 0)
        })
    }
    local v7 = #t5
    local t6 = {
        LayoutOrder = 1,
        Size = UDim2.fromOffset(120, 120)
    }
    local t7 = {}
    local _ = #t7
    local t8 = {
        Size = UDim2.fromScale(0.8, 0.8),
        Image = p1.Clan.image,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        ScaleType = Enum.ScaleType.Fit
    }
    local image = p1.Clan.image

    t8.BackgroundTransparency = (image == "" or not image) and 0 or 1
    t8.BackgroundColor3 = Theme.backgroundTertiary
    t8.ZIndex = 5

    local clanWar = p1.Clan.clanWar

    if clanWar ~= nil then
        clanWar = clanWar.medals
    end

    if clanWar then
        local clanWar2 = p1.Clan.clanWar

        if clanWar2 ~= nil then
            clanWar2 = clanWar2.medals
        end

        local t9 = {
            Medals = ClanWarUtils.convertToMedalCount(clanWar2),
            FrameProps = {
                ZIndex = 15,
                Size = UDim2.fromScale(1, 0.25),
                Position = UDim2.fromScale(1, 1),
                AnchorPoint = Vector2.new(1, 1)
            }
        }

        clanWar = src.createElement(ClanWarMedalsDisplay, t9)
    end

    local t10 = {}
    local v8 = #t10

    if clanWar then
        t10[v8 + 1] = clanWar
    end

    t7.ClanEmblem = src.createElement("ImageLabel", t8, t10)

    local t11 = {
        BackgroundTransparency = 1,
        ScaleType = Enum.ScaleType.Fit,
        Size = UDim2.fromOffset(120, 120)
    }
    local selectedBorder = p1.Clan.selectedBorder

    t11.Image = if selectedBorder ~= 0 and selectedBorder == selectedBorder and selectedBorder then ClanBorderMeta[p1.Clan.selectedBorder].borderImage else nil
    t11.ZIndex = 10
    t7.ClanEmblemBorder = src.createElement("ImageLabel", t11)
    t5[v7 + 1] = src.createElement(Empty, t6, t7)

    local v9 = not p1.GuestView

    v9 = v9 and (if myClan == nil then myClan else myClan.timeToDelete) ~= nil and src.createElement(Countdown, {
        PreText = "Clan deleting in:\n",
        OnCompleteText = "Clan is being deleted. (Please wait ~5min)",
        EndTime = myClan.timeToDelete,
        TextLabel = {
            TextSize = 16,
            LayoutOrder = 4,
            Size = UDim2.new(1, 0, 0.4, 0),
            TextXAlignment = Enum.TextXAlignment.Left
        }
    })

    local t12 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(0.7, 0.7)
    }
    local t14 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            VerticalAlignment = "Top",
            HorizontalAlignment = "Left",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.05, 0)
        }),
        src.createElement("TextLabel", {
            TextXAlignment = "Left",
            TextYAlignment = "Top",
            AutomaticSize = "Y",
            TextSize = 20,
            AutoLocalize = false,
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            Size = UDim2.fromScale(1, 0),
            TextColor3 = Theme.textPrimary,
            Text = p1.Clan.name,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
        }),
        src.createElement("TextLabel", {
            TextXAlignment = "Left",
            TextYAlignment = "Top",
            AutomaticSize = "Y",
            TextSize = 16,
            AutoLocalize = false,
            TextTransparency = 0.3,
            BackgroundTransparency = 1,
            LayoutOrder = 3,
            Size = UDim2.fromScale(1, 0),
            TextColor3 = ColorUtil.WHITE,
            Text = "[" .. p1.Clan.tag .. "]",
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
        }),
        src.createElement("TextLabel", {
            TextXAlignment = "Left",
            TextYAlignment = "Bottom",
            AutomaticSize = "Y",
            TextSize = 16,
            BackgroundTransparency = 1,
            LayoutOrder = 3,
            Size = UDim2.fromScale(1, 0),
            TextColor3 = Theme.mcYellow,
            Text = "Lv. " .. tostring(p1.Clan.level),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
        })
    }
    local v13 = #t14

    if v9 then
        t14[v13 + 1] = v9
    end

    t5.ClanNamesContainer = src.createElement(Empty, t12, t14)
    t3.Left = src.createElement(Empty, t4, t5)

    local t15 = {
        Size = UDim2.fromScale(0.4, 1)
    }
    local t16 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            VerticalAlignment = "Top",
            HorizontalAlignment = "Left",
            Padding = UDim.new(0.05, 0)
        })
    }
    local v14 = #t16
    local t17 = {
        Stat = "Members"
    }
    local n1 = 0

    for _ in p1.Clan.members do
        n1 += 1
    end

    t17.Value = tostring(n1) .. "/" .. tostring(p1.Clan.maxMembers)
    t16[v14 + 1] = src.createElement(v2, t17)
    t16[v14 + 2] = src.createElement(v2, {
        Stat = "Leader",
        Value = p1.Clan.leader.offlinePlayer.name
    })
    t3.Right = src.createElement(Empty, t15, t16)

    return src.createFragment({
        ClanHeader = src.createElement("Frame", t2, t3)
    })
end

return {
    ClanProfileGeneralHeader = src2.new(src)(v1)
}
