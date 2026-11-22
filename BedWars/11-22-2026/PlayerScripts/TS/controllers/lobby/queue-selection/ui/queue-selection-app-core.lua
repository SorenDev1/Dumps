-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, ColorUtil, DeviceUtil, Empty = out.AutoCanvasScrollingFrame, out.ColorUtil, out.DeviceUtil, out.Empty
local ScaleComponent, SlideIn, WidgetComponent = out.ScaleComponent, out.SlideIn, out.WidgetComponent
local QueueState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "lobby", "out").QueueState
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local getQueueGroupMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-group-meta").getQueueGroupMeta
local QueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").QueueMeta
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local QueueSelectionQueueButton = RuntimeLib.import(script, script.Parent, "queue-selection-queue-button").QueueSelectionQueueButton

local function v1(p1, p2) -- line: 21
    -- upvalues: Flamework (copy), AutoCanvasScrollingFrame (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), ScaleComponent (copy), SlideIn (copy), WidgetComponent (copy), QueueState (copy), src (copy), ClientStore (copy), BedwarsAppIds (copy), getQueueGroupMeta (copy), QueueMeta (copy), Theme (copy), QueueSelectionQueueButton (copy)
    local _ = p2.useEffect
    local v2 = getQueueGroupMeta(p1.QueueSelectionType)

    local function v3(p3) -- line: 24
        -- upvalues: Flamework (copy), QueueState (copy), ClientStore (copy), BedwarsAppIds (copy), QueueMeta (copy)
        local Party = ClientStore:getState().Party
        local v4 = QueueMeta[p3]

        if Party.queueState ~= QueueState.NONE then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                message = "You are already in another queue. Leave to join " .. v4.title .. "."
            })

            return nil
        end

        Flamework.resolveDependency("@easy-games/lobby:client/controllers/lobby-queue-controller@LobbyQueueController"):joinQueue(p3)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.QUEUE_SELECTION)
    end

    local t1 = {}
    local v5 = #t1
    local t2 = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(500, 380)
    }
    local t3 = {
        src.createElement(ScaleComponent, {
            MaximumSize = Vector2.new(789, 543),
            ScreenPadding = Vector2.new(24, 24)
        })
    }
    local v6 = #t3
    local t4 = {
        AppId = p1.AppId,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        Title = v2.title
    }
    local t5 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.025, 0)
        })
    }
    local v7 = #t5
    local queues = v2.queues

    local function v8(p4, _) -- line: 67
        -- upvalues: v3 (copy), src (copy), QueueMeta (copy), QueueSelectionQueueButton (copy)
        if QueueMeta[p4].disabled then
            return nil
        end

        return src.createElement(QueueSelectionQueueButton, {
            QueueType = p4,
            OnClick = v3
        })
    end

    local t6 = {}
    local n1 = 0

    for v9, v10 in queues do
        local _ = v9 - 1
        local v11 = if QueueMeta[v10].disabled then nil else src.createElement(QueueSelectionQueueButton, {
            QueueType = v10,
            OnClick = v3
        })

        if v11 ~= nil then
            n1 += 1
            t6[n1] = v11
        end
    end

    local t7 = {
        ScrollingFrameProps = {
            LayoutOrder = 1,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Selectable = false,
            Size = UDim2.fromScale(0.55, 1)
        }
    }
    local t8 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(1, 6)
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Center",
            Padding = UDim.new(0.025, 0)
        })
    }
    local v12 = #t8

    for v13, v14 in t6 do
        t8[v12 + v13] = v14
    end

    t5[v7 + 1] = src.createElement(AutoCanvasScrollingFrame, t7, t8)
    t5[v7 + 2] = src.createElement(Empty, {
        LayoutOrder = 2,
        Size = UDim2.fromScale(0.425, 1)
    }, {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            Padding = UDim.new(0.025, 0)
        }),
        src.createElement("Frame", {
            BorderSizePixel = 0,
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = Theme.backgroundTertiary
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 6)
            }),
            src.createElement("UIPadding", {
                PaddingTop = UDim.new(0.05, 0),
                PaddingLeft = UDim.new(0.06, 0),
                PaddingRight = UDim.new(0.06, 0)
            }),
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                Padding = UDim.new(0.025, 0)
            }),
            src.createElement("TextLabel", {
                SizeConstraint = "RelativeXX",
                AutomaticSize = "Y",
                BackgroundTransparency = 1,
                RichText = true,
                TextScaled = true,
                TextYAlignment = "Top",
                TextXAlignment = "Left",
                Text = "<b>Description</b>",
                LayoutOrder = 1,
                Size = UDim2.fromScale(1, 0),
                Font = Enum.Font.Roboto,
                TextColor3 = ColorUtil.WHITE
            }, {
                src.createElement("UITextSizeConstraint", {
                    MaxTextSize = DeviceUtil.isSmallScreen() and 14 or 18
                })
            }),
            src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                RichText = true,
                TextScaled = true,
                TextYAlignment = "Top",
                TextXAlignment = "Left",
                LayoutOrder = 2,
                Size = UDim2.fromScale(1, 0.8),
                Font = Enum.Font.Roboto,
                TextColor3 = ColorUtil.WHITE,
                Text = v2.description
            }, {
                src.createElement("UITextSizeConstraint", {
                    MaxTextSize = DeviceUtil.isSmallScreen() and 14 or 18
                })
            })
        })
    })
    t3[v6 + 1] = src.createElement(WidgetComponent, t4, t5)
    t1[v5 + 1] = src.createElement("Frame", t2, t3)

    return src.createElement(SlideIn, {}, t1)
end

return {
    QueueSelectionAppCore = src2.new(src)(v1)
}
