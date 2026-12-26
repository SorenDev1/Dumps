-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, ButtonComponent, CircularSpinner, ColorUtil = out.AutoCanvasScrollingFrame, out.ButtonComponent, out.CircularSpinner, out.ColorUtil
local Empty, AudioManager = out.Empty, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local MaxPriorityQueue = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "datastructures", "out").MaxPriorityQueue
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local ClanProfilePageLayout = RuntimeLib.import(script, script.Parent.Parent, "clan-profile-page-layout").ClanProfilePageLayout
local ClanAuditLogRow = RuntimeLib.import(script, script.Parent, "clan-audit-log-row").ClanAuditLogRow
local t1 = {
    {
        text = "Performed By",
        width = 0.15
    },
    {
        text = "Action",
        width = 0.15
    },
    {
        text = "Time",
        width = 0.25
    },
    {
        text = "Description",
        width = 0.45
    }
}
local v1 = (#t1 - 1) * 0.05 / #t1

local function getAuditLogList(p1) -- line: 34
    local t2 = {}

    for v2, v3 in p1:ReverseIterate() do
        table.insert(t2, ({ v2, v3 })[2].Value)
    end

    return t2
end

local function v4(p2, p3) -- line: 43
    -- upvalues: AutoCanvasScrollingFrame (copy), ButtonComponent (copy), CircularSpinner (copy), ColorUtil (copy), Empty (copy), AudioManager (copy), KnitClient (copy), MaxPriorityQueue (copy), src (copy), GameSound (copy), Theme (copy), ClanProfilePageLayout (copy), ClanAuditLogRow (copy), t1 (copy), v1 (copy), getAuditLogList (copy)
    local useState, useEffect = p3.useState, p3.useEffect
    local v5, v6 = useState(false)
    local v7, v8 = useState(MaxPriorityQueue.new())

    local function v9() -- line: 48
        -- upvalues: p2 (copy), v6 (copy), v8 (copy), AudioManager (copy), KnitClient (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.UI_CLICK)

        local myClanId = p2.store.Clans.myClanId

        if myClanId == "" or not myClanId then
            return nil
        end

        v6(true)
        KnitClient.Controllers.ClanController:loadAuditLogs(p2.store.Clans.myClanId):andThen(function(p4) -- line: 55
            -- upvalues: v6 (copy), v8 (copy)
            v8(p4)
            v6(false)
        end)
    end

    useEffect(function() -- line: 60
        -- upvalues: v9 (copy)
        return v9()
    end, {})

    local t3 = {
        Title = "AUDIT LOG"
    }
    local t4 = {}
    local v10 = #t4
    local t5 = {
        Size = UDim2.new(1, 0, 1, 0)
    }
    local t6 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Left",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 10)
        })
    }
    local v11 = #t6
    local t7 = {
        LayoutOrder = 1,
        Size = UDim2.new(0.95, 0, 0, 20)
    }
    local t8 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 12)
        }),
        src.createElement("UIPadding", {
            PaddingLeft = UDim.new(0.03, 0),
            PaddingRight = UDim.new(0.03, 0)
        })
    }
    local v12 = #t8

    local function v13(p5) -- line: 97
        -- upvalues: ColorUtil (copy), src (copy), v1 (copy)
        return src.createElement("TextLabel", {
            TextScaled = true,
            RichText = true,
            Font = "Roboto",
            TextXAlignment = "Left",
            TextYAlignment = "Bottom",
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.new(p5.width - v1, 0, 1, 0),
            Text = "<b>" .. p5.text .. "</b>",
            TextColor3 = ColorUtil.WHITE
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 18
            })
        })
    end

    local v15 = table.create(#t1)

    for v16, v17 in t1 do
        v15[v16] = v13(v17, v16 - 1, t1)
    end

    local t9 = {
        LayoutOrder = 2,
        Size = UDim2.new(1, 0, 1, 0)
    }
    local t10 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Left",
            VerticalAlignment = "Bottom",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.05, 0)
        })
    }
    local v18 = #t10

    for v19, v20 in v15 do
        t10[v18 + v19] = v20
    end

    t8[v12 + 1] = src.createElement(Empty, t9, t10)
    t6.TableColumnHeaders = src.createElement(Empty, t7, t8)

    local v21

    if v5 then
        v21 = src.createElement(Empty, {
            LayoutOrder = 2,
            ZIndex = 1,
            Size = UDim2.new(1, 0, 0.88, 0)
        }, {
            src.createElement(CircularSpinner, {
                LayoutOrder = 2,
                Size = UDim2.fromScale(0.15, 0.15),
                Position = UDim2.new(0.5, 0, 0.375, 0),
                AnchorPoint = Vector2.new(0.5, 0.5)
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                })
            })
        })
    elseif v7:IsEmpty() then
        v21 = src.createFragment({
            NoResultsFoundContainer = src.createElement(Empty, {
                LayoutOrder = 2,
                ZIndex = 1,
                Size = UDim2.new(1, 0, 0.88, 0)
            }, {
                src.createElement("TextLabel", {
                    Text = "Audit Logs currently disabled. Logs are still being recorded, but temporarily will not be viewable.",
                    TextScaled = true,
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(0.75, 0.1),
                    Position = UDim2.new(0.5, 0, 0.375, 0),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    TextColor3 = ColorUtil.WHITE,
                    FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
                })
            })
        })
    else
        local t11 = {}
        local v22 = #t11
        local v23 = getAuditLogList(v7)
        local v25 = table.create(#v23)

        for v26, v27 in v23 do
            local v28 = v26 - 1

            v25[v26] = src.createElement(ClanAuditLogRow, {
                AuditLog = v27,
                ColumnData = t1,
                Index = 3 + v28,
                store = p2.store
            })
        end

        local t12 = {
            ScrollingFrameProps = {
                LayoutOrder = 2,
                ZIndex = 1,
                Size = UDim2.new(1, 0, 0.81, 0)
            }
        }
        local t13 = {
            src.createElement("UIPadding", {
                PaddingTop = UDim.new(0, 2),
                PaddingLeft = UDim.new(0, 2)
            }),
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                HorizontalAlignment = "Left",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0, 4)
            })
        }
        local v29 = #t13

        for v30, v31 in v25 do
            t13[v29 + v30] = v31
        end

        t13[#t13 + 1] = src.createElement(ButtonComponent, {
            Text = "<b>Load More</b>",
            Size = UDim2.new(0.25, 0, 0, 30),
            BackgroundColor3 = Theme.buttonPrimary,
            OnClick = v9,
            Loading = v5,
            LayoutOrder = 4 + v7.Length
        })
        t11[v22 + 1] = src.createElement(AutoCanvasScrollingFrame, t12, t13)
        v21 = src.createFragment(t11)
    end

    t6[v11 + 1] = v21
    t4[v10 + 1] = src.createElement(Empty, t5, t6)

    return src.createElement(ClanProfilePageLayout, t3, t4)
end

return {
    ClanAuditLogTab = src2.new(src)(v4)
}
