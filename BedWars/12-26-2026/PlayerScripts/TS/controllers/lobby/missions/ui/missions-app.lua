-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DarkBackground, DeviceUtil, ScaleComponent, SlideIn = out.DarkBackground, out.DeviceUtil, out.ScaleComponent, out.SlideIn
local AudioManager, WidgetComponent = out.AudioManager, out.WidgetComponent
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local MissionAppTab = RuntimeLib.import(script, script.Parent, "mission-app-consts").MissionAppTab
local MissionsListContainer = RuntimeLib.import(script, script.Parent, "missions-list-container").MissionsListContainer
local MissionsSidebar = RuntimeLib.import(script, script.Parent, "missions-sidebar").MissionsSidebar
local t1 = {
    {
        text = "Daily Missions",
        layoutOrder = 1,
        value = MissionAppTab.DAILY
    },
    {
        text = "Weekly Missions",
        layoutOrder = 2,
        value = MissionAppTab.WEEKLY
    }
}

local function v1(p1, p2) -- line: 28
    -- upvalues: Flamework (copy), DarkBackground (copy), DeviceUtil (copy), ScaleComponent (copy), SlideIn (copy), AudioManager (copy), WidgetComponent (copy), src (copy), GameSound (copy), Theme (copy), MissionAppTab (copy), MissionsListContainer (copy), MissionsSidebar (copy), t1 (copy)
    local useState = p2.useState
    local v2, v3 = useState(MissionAppTab.DAILY)
    local v4, v5 = useState(false)

    local function v6() -- line: 32
        -- upvalues: p1 (copy), Flamework (copy)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(p1.AppId)
    end

    local t2 = {
        DisplayOrder = 20,
        ResetOnSpawn = false,
        IgnoreGuiInset = not DeviceUtil.isSmallScreen()
    }
    local t3 = {
        src.createElement(DarkBackground, {
            AppId = p1.AppId
        })
    }
    local v7 = #t3
    local t4 = {}
    local v8 = #t4
    local t5 = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = Theme.widgetSize
    }
    local t6 = {
        src.createElement(ScaleComponent, {
            MaximumSize = Theme.widgetScaleComponentMaxSize,
            ScreenPadding = Theme.widgetScaleComponentScreenPadding
        })
    }
    local v9 = #t6
    local t7 = {
        Title = "Missions",
        AppId = p1.AppId,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        OnClose = function() -- OnClose | line: 67
            -- upvalues: v6 (copy)
            return v6()
        end,
        Navbar = {
            Value = v2,
            Tabs = t1,
            UIListLayout = {
                Padding = UDim.new(0.09, 0)
            },
            OnChange = function(p3) -- OnChange | line: 76
                -- upvalues: v3 (copy), AudioManager (copy), GameSound (copy)
                v3(p3.value)
                AudioManager:playAudio(GameSound.UI_CLICK)
            end
        }
    }
    local t9 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0.04, 0)
        })
    }
    local v10 = #t9
    local v11 = not p1.HideSidebar

    v11 = v11 and src.createElement(MissionsSidebar, {
        AppId = "MissionsSidebar",
        BattlePassPaid = p1.BattlePassPaid,
        Size = UDim2.new(0.26, 0, 1, 0),
        OnClose = function() -- OnClose | line: 96
            -- upvalues: v6 (copy)
            return v6()
        end,
        ChangeTicketView = v5,
        TicketView = v4
    })

    if v11 then
        t9[v10 + 1] = v11
    end

    t9[#t9 + 1] = src.createElement(MissionsListContainer, {
        Size = UDim2.new(p1.HideSidebar and 1 or 0.7, 0, 1, 0),
        TicketView = v4,
        Tab = v2,
        PlayerLevel = p1.PlayerLevel
    })
    t6[v9 + 1] = src.createElement(WidgetComponent, t7, t9)
    t4[v8 + 1] = src.createElement("Frame", t5, t6)
    t3[v7 + 1] = src.createElement(SlideIn, {}, t4)

    return src.createElement("ScreenGui", t2, t3)
end

local v13 = src2.new(src)(v1)

return {
    MissionsApp = src3.connect(function(p4, p5) -- line: 118
        local t12 = {}

        for v14, v15 in p5 do
            t12[v14] = v15
        end

        t12.BattlePassPaid = p4.BattlePass.paid
        t12.PlayerLevel = p4.Bedwars.playerLevel

        return t12
    end)(v13)
}
