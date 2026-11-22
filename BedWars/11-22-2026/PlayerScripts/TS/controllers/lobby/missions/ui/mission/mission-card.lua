-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ButtonComponent, ColorUtil, DeviceUtil, ImageId = out.ButtonComponent, out.ColorUtil, out.DeviceUtil, out.ImageId
local AudioManager = out.AudioManager
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local ConsumableType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "consumable", "consumable-types").ConsumableType
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local MissionIntervalType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "mission", "mission").MissionIntervalType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local MissionDescriptionRow = RuntimeLib.import(script, script.Parent, "mission-description-row").MissionDescriptionRow
local MissionProgressRow = RuntimeLib.import(script, script.Parent, "mission-progress-row").MissionProgressRow

local function v2(p1, p2) -- line: 21
    -- upvalues: ButtonComponent (copy), ColorUtil (copy), DeviceUtil (copy), ImageId (copy), AudioManager (copy), v1 (copy), src (copy), ConsumableType (copy), BedwarsImageId (copy), MissionIntervalType (copy), default (copy), GameSound (copy), Theme (copy), MissionDescriptionRow (copy), MissionProgressRow (copy)
    local useState, _ = p2.useState, p2.useEffect
    local v3, v4 = useState(p1.Mission.currProgress == p1.Mission.goalProgress)
    local v5 = v1.entries(p1.ConsumablesReducer.inventory)

    local function v6(p3) -- line: 26
        -- upvalues: ConsumableType (copy)
        local _ = p3[1]

        return p3[2].consumable == ConsumableType.AUTO_COMPLETE_DAILY_MISSION_TICKET
    end

    local t1 = {}
    local n1 = 0

    for v7, v8 in v5 do
        local _ = v7 - 1
        local _ = v8[1]

        if v8[2].consumable == ConsumableType.AUTO_COMPLETE_DAILY_MISSION_TICKET == true then
            n1 += 1
            t1[n1] = v8
        end
    end

    local v9 = #t1
    local v10 = v1.entries(p1.ConsumablesReducer.inventory)

    local function v11(p4) -- line: 43
        -- upvalues: ConsumableType (copy)
        local _ = p4[1]

        return p4[2].consumable == ConsumableType.AUTO_COMPLETE_WEEKLY_MISSION_TICKET
    end

    local t2 = {}
    local n2 = 0

    for v12, v13 in v10 do
        local _ = v12 - 1
        local _ = v13[1]

        if v13[2].consumable == ConsumableType.AUTO_COMPLETE_WEEKLY_MISSION_TICKET == true then
            n2 += 1
            t2[n2] = v13
        end
    end

    local v14 = #t2
    local v15 = p1.Mission.intervalType == MissionIntervalType.DAILY

    v15 = v15 and (if v9 == nil then 0 else v9) > 0

    local v16

    if v15 then
        v16 = v15
    else
        local v17 = p1.Mission.intervalType == MissionIntervalType.WEEKLY

        v16 = v17 and (if v14 == nil then 0 else v14) > 0
    end

    local t3 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 0,
        Size = UDim2.fromScale(1, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundColor3 = Theme.backgroundTertiary
    }
    local t4 = {}
    local v18 = #t4
    local v19 = if p1.Mission.currProgress == p1.Mission.goalProgress or v3 then src.createElement("ImageLabel", {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(1, 0.1),
        Size = UDim2.fromOffset(24, 24),
        Image = ImageId.CHECK_CIRCLE_SOLID,
        ImageColor3 = ColorUtil.hexColor(65305)
    }) else v3

    if v19 then
        t4[v18 + 1] = v19
    end

    local v20 = #t4

    t4[v20 + 1] = src.createElement("UICorner", {
        CornerRadius = UDim.new(0, 5)
    })
    t4[v20 + 2] = src.createElement("Frame", {
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 0),
        AutomaticSize = Enum.AutomaticSize.Y
    }, {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 11),
            PaddingBottom = UDim.new(0, 11),
            PaddingLeft = UDim.new(0, 18),
            PaddingRight = UDim.new(0, 26)
        }),
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            Padding = UDim.new(0, 12),
            SortOrder = Enum.SortOrder.LayoutOrder
        }),
        src.createElement(MissionDescriptionRow, {
            Mission = p1.Mission
        }),
        src.createElement(MissionProgressRow, {
            Mission = p1.Mission,
            Completed = v3
        })
    })

    local TicketView = p1.TicketView
    local v21

    if TicketView then
        local v22 = not (p1.Mission.currProgress == p1.Mission.goalProgress or v3)

        if v22 then
            local createElement = src.createElement
            local t5 = {
                Size = UDim2.fromScale(0.95, 0.35),
                Position = UDim2.fromScale(0.025, 0.55),
                BackgroundColor3 = if v16 then Theme.backgroundSuccess else ColorUtil.hexColor(8487297)
            }
            local v23 = v16

            function t5.OnClick() -- line: 135
                -- upvalues: p1 (copy), v4 (copy), v23 (copy), DeviceUtil (copy), AudioManager (copy), default (copy), GameSound (copy)
                if not DeviceUtil.isHoarceKat() and v23 and default.Client:Get("UseMissionTicket"):CallServer(p1.Mission.id) then
                    AudioManager:playAudio(GameSound.UI_REWARD)
                    v4(true)
                end
            end

            v21 = createElement(ButtonComponent, t5, {
                src.createElement("TextLabel", {
                    Text = "<b>AUTO-COMPLETE WITH MISSION TICKET</b>",
                    TextSize = 14,
                    RichText = true,
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(1, 1),
                    Position = UDim2.fromScale(-0.03, 0),
                    TextColor3 = ColorUtil.WHITE,
                    TextTransparency = v16 and 0 or 0.2,
                    Font = Enum.Font.Roboto
                }),
                src.createElement("ImageLabel", {
                    ScaleType = "Fit",
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(1, 0.85),
                    Position = UDim2.fromScale(0.24, 0.1),
                    Image = if p1.Mission.intervalType == MissionIntervalType.DAILY then BedwarsImageId.MISSION_TICKET_DAILY else BedwarsImageId.MISSION_TICKET_WEEKLY,
                    ImageTransparency = v16 and 0 or 0.2
                })
            })
        else
            v21 = v22
        end
    else
        v21 = TicketView
    end

    if v21 then
        t4[v20 + 3] = v21
    end

    return src.createFragment({
        TaskContainer = src.createElement("Frame", t3, t4)
    })
end

local v25 = src2.new(src)(v2)

return {
    MissionCard = src3.connect(function(p5, p6) -- line: 175
        local t8 = {}

        for v26, v27 in p6 do
            t8[v26] = v27
        end

        t8.ConsumablesReducer = p5.Consumable

        return t8
    end)(v25)
}
