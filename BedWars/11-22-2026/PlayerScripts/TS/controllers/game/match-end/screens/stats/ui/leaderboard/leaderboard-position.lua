-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, NumberSpinner = out.ColorUtil, out.NumberSpinner
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")

local function v1(p1) -- line: 7
    return (string.gsub(string.reverse((string.gsub(string.reverse(p1), "%d%d%d", "%1,"))), "^,", ""))
end

local LeaderboardPosition = src.Component:extend("LeaderboardPosition")

function LeaderboardPosition.init(p2, _) -- line: 13
    -- upvalues: src (copy)
    p2.rankRef = src.createRef()

    local NewLeaderboardPos, PreviousLeaderboardPos = p2.props.NewLeaderboardPos, p2.props.PreviousLeaderboardPos
    local _math = math
    local v2, v3

    if NewLeaderboardPos == 0 then
        v3 = false
    elseif NewLeaderboardPos == NewLeaderboardPos and NewLeaderboardPos then
        v2 = NewLeaderboardPos
        v3 = true
    else
        v3 = false
    end

    if not v3 then
        v2 = 0
    end

    local v4, v5

    if PreviousLeaderboardPos == 0 then
        v5 = false
    elseif PreviousLeaderboardPos == PreviousLeaderboardPos and PreviousLeaderboardPos then
        v4 = PreviousLeaderboardPos
        v5 = true
    else
        v5 = false
    end

    if not v5 then
        v4 = 0
    end

    local v6 = v2 - v4

    p2.changeDiff = _math.abs(v6)

    if NewLeaderboardPos == nil or PreviousLeaderboardPos == nil then
        p2.shouldDisplayChange = false
    else
        p2.shouldDisplayChange = p2.changeDiff ~= 0
    end
end

function LeaderboardPosition.didMount(p4) -- line: 29
    -- upvalues: RuntimeLib (copy), NumberSpinner (copy)
    if not p4.shouldDisplayChange then
        return nil
    end

    local v7 = p4.rankRef:getValue()
    local v8 = NumberSpinner.fromGuiObject(v7)
    local NewLeaderboardPos, PreviousLeaderboardPos = p4.props.NewLeaderboardPos, p4.props.PreviousLeaderboardPos

    v8.Commas = true
    v8.Decimals = 0
    v8.Duration = 0
    v8.Prefix = ""
    v8.Value = PreviousLeaderboardPos
    RuntimeLib.Promise.delay(1):andThen(function() -- line: 43
        -- upvalues: v8 (copy), NewLeaderboardPos (copy)
        v8.Duration = 1.5
        v8.Value = NewLeaderboardPos
    end)
    v7.Visible = false
end

function LeaderboardPosition.render(p5) -- line: 50
    -- upvalues: ColorUtil (copy), src (copy)
    local NewLeaderboardPos = p5.props.NewLeaderboardPos
    local t1 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 0,
        BackgroundColor3 = Color3.fromRGB(61, 64, 122)
    }
    local FrameProps = p5.props.FrameProps

    if FrameProps then
        for v9, v10 in FrameProps do
            t1[v9] = v10
        end
    end

    local createFragment = src.createFragment
    local t2 = {}
    local createElement = src.createElement
    local v11 = src.createElement("UICorner", {
        CornerRadius = UDim.new(0.1, 0)
    })
    local v12 = src.createElement("Frame", {
        BackgroundTransparency = 1,
        Position = UDim2.fromScale(0.05, 0.15),
        Size = UDim2.fromScale(0, 0.4),
        AutomaticSize = Enum.AutomaticSize.X
    }, {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 4)
        }),
        src.createElement("TextLabel", {
            Text = "Rank",
            BackgroundTransparency = 1,
            TextScaled = true,
            FontFace = Font.fromName("RobotoMono", Enum.FontWeight.Bold),
            Size = UDim2.fromScale(0, 1),
            AutomaticSize = Enum.AutomaticSize.X,
            TextColor3 = ColorUtil.hexColor(7470896)
        }),
        src.createElement("TextLabel", {
            Text = tostring(NewLeaderboardPos),
            Size = UDim2.fromScale(0, 1),
            AutomaticSize = Enum.AutomaticSize.X,
            BackgroundTransparency = 1,
            FontFace = Font.fromName("RobotoMono", Enum.FontWeight.Bold),
            TextColor3 = ColorUtil.hexColor(7470896),
            TextScaled = true,
            TextSize = 12,
            [src.Ref] = p5.rankRef
        })
    })
    local v13 = src.createElement("TextLabel", {
        Text = "MONTHLY WINS",
        BackgroundTransparency = 1,
        TextScaled = true,
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.fromScale(0.05, 0.85),
        TextXAlignment = Enum.TextXAlignment.Left,
        Size = UDim2.fromScale(0.5, 0.3),
        FontFace = Font.fromName("RobotoMono", Enum.FontWeight.Bold),
        TextColor3 = Color3.fromRGB(179, 179, 179)
    })
    local createElement2 = src.createElement
    local t3 = {
        BackgroundTransparency = 1,
        TextScaled = true,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.fromScale(0.95, 0.5)
    }
    local v14 = tostring(p5.changeDiff)

    t3.Text = "+ " .. string.gsub(string.reverse((string.gsub(string.reverse(v14), "%d%d%d", "%1,"))), "^,", "")
    t3.TextXAlignment = Enum.TextXAlignment.Right
    t3.Size = UDim2.fromScale(0.5, 0.4)
    t3.FontFace = Font.fromName("RobotoMono", Enum.FontWeight.Bold)
    t3.TextColor3 = ColorUtil.hexColor(7470896)
    t2.PostgameLeaderboardSection = createElement("Frame", t1, {
        v11,
        v12,
        v13,
        createElement2("TextLabel", t3)
    })

    return createFragment(t2)
end

return {
    LeaderboardPosition = LeaderboardPosition
}
