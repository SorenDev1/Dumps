-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager, ColorUtil, DeviceUtil = out.AudioCategory, out.AudioManager, out.ColorUtil, out.DeviceUtil
local GameCoreClientConfig = out.GameCoreClientConfig
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "locker-tab")
local LockerTab, LockerTabMeta, LockerTabOrder = v2.LockerTab, v2.LockerTabMeta, v2.LockerTabOrder

local function v3(p1, p2) -- line: 16
    -- upvalues: AudioCategory (copy), AudioManager (copy), ColorUtil (copy), GameCoreClientConfig (copy), src (copy), LockerTabMeta (copy), LockerTabOrder (copy)
    local v4, v5 = p2.useState(false)
    local t1 = {
        BorderSizePixel = 0,
        Size = UDim2.new(1, -2, 0, p1.ButtonHeight),
        BackgroundColor3 = if p1.Active then Color3.fromRGB(107, 111, 191) else ColorUtil.BLACK,
        BackgroundTransparency = if p1.Active then 0 elseif v4 then 0.9 else 0.5
    }
    local v6 = LockerTabMeta[p1.Tab]

    if v6 ~= nil then
        v6 = v6.title
    end

    if v6 == nil then
        v6 = p1.Tab
    end

    t1.Text = "<b>" .. v6 .. "</b>"
    t1.TextColor3 = ColorUtil.WHITE
    t1.TextTransparency = (p1.Active or v4) and 0 or 0.3
    t1.TextWrapped = true
    t1.TextXAlignment = Enum.TextXAlignment.Center
    t1.TextYAlignment = Enum.TextYAlignment.Center
    t1.RichText = true
    t1.Font = Enum.Font.Roboto
    t1.AutoButtonColor = false
    t1.LayoutOrder = LockerTabOrder[p1.Tab]

    t1[src.Event.Activated] = function() -- line: 43
        -- upvalues: p1 (copy), AudioCategory (copy), AudioManager (copy), GameCoreClientConfig (copy)
        p1.OnClick()
        AudioManager:playAudio(GameCoreClientConfig.Sounds.UI_CLICK, {
            category = AudioCategory.UI
        })
    end

    t1[src.Event.MouseEnter] = function() -- line: 49
        -- upvalues: v5 (copy)
        return v5(true)
    end

    t1[src.Event.MouseLeave] = function() -- line: 52
        -- upvalues: v5 (copy)
        return v5(false)
    end

    return src.createElement("TextButton", t1, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 5)
        }),
        src.createElement("UIStroke", {
            Transparency = 0.5,
            Thickness = 1,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            Color = ColorUtil.WHITE
        }),
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 4),
            PaddingBottom = UDim.new(0, 4),
            PaddingLeft = UDim.new(0, 10),
            PaddingRight = UDim.new(0, 10)
        }),
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = p1.MaxTextSize
        })
    })
end

local v7 = src2.new(src)(v3)

local function v8(p3) -- line: 77
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), v1 (copy), src (copy), LockerTab (copy), LockerTabOrder (copy), v7 (copy)
    local v9 = v1.values(LockerTab)

    local function v10(p4, p5) -- line: 79
        -- upvalues: LockerTabOrder (copy)
        return LockerTabOrder[p4] < LockerTabOrder[p5]
    end

    table.sort(v9, v10)

    local function v11(p6) -- line: 84
        -- upvalues: p3 (copy), DeviceUtil (copy), src (copy), v7 (copy)
        return src.createElement(v7, {
            Tab = p6,
            Active = p3.Tab == p6,
            ButtonHeight = p3.ButtonHeight,
            MaxTextSize = DeviceUtil.isSmallScreen() and 11 or 18,
            OnClick = function() -- OnClick | line: 90
                -- upvalues: p6 (copy), p3 (copy)
                return p3.ChangeTab(p6)
            end
        })
    end

    local v13 = table.create(#v9)

    for v14, v15 in v9 do
        v13[v14] = v11(v15, v14 - 1, v9)
    end

    local t3 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 4,
        ScrollBarImageTransparency = 0.3,
        Size = p3.Size,
        CanvasSize = UDim2.new(0, 0, 0, p3.CanvasHeight),
        ScrollingDirection = Enum.ScrollingDirection.Y,
        VerticalScrollBarPosition = Enum.VerticalScrollBarPosition.Left,
        ScrollBarImageColor3 = ColorUtil.WHITE,
        LayoutOrder = p3.LayoutOrder
    }
    local t4 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0, 6),
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    local v16 = #t4

    for v17, v18 in v13 do
        t4[v16 + v17] = v18
    end

    return src.createFragment({
        Tabs = src.createElement("ScrollingFrame", t3, t4)
    })
end

return {
    LockerTabList = src2.new(src)(v8)
}
