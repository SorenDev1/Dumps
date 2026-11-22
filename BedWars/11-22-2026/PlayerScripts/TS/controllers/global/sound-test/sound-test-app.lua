-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, DarkBackground, SlideIn, AudioManager = out.AudioCategory, out.DarkBackground, out.SlideIn, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local AutoCompleteSearchbar = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "components", "auto-complete-searchbar").AutoCompleteSearchbar
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 14
    -- upvalues: AudioCategory (copy), DarkBackground (copy), SlideIn (copy), AudioManager (copy), KnitClient (copy), src (copy), AutoCompleteSearchbar (copy), Theme (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState({})
    local v4, v5 = useState("")

    useEffect(function() -- line: 20
        -- upvalues: p1 (copy), v3 (copy), v4 (copy)
        if v4 == "" then
            v3(p1.SoundMap)
        end
    end, {})

    local function v6(p3, _) -- line: 25
        -- upvalues: p1 (copy)
        local t1 = {}

        if p3 == "" then
            return t1
        end

        local SoundMap = p1.SoundMap
        local t2 = {}
        local n1 = 0

        for v7, v8 in SoundMap do
            local _ = v7 - 1
            local v9 = string.lower(v8.Key)
            local v10 = string.lower(p3)
            local v11 = string.find(v9, v10)
            local v12 = if v11 ~= 0 and v11 == v11 and v11 then true else nil

            if v12 == true then
                n1 += 1
                t2[n1] = v8
            end
        end

        return t2
    end

    local t3 = {
        DisplayOrder = 20,
        IgnoreGuiInset = true,
        ResetOnSpawn = false
    }
    local t4 = {
        src.createElement(DarkBackground, {
            BackgroundTransparency = 1,
            AppId = p1.AppId,
            BackgroundColor = Theme.backgroundSecondary
        })
    }
    local v13 = #t4
    local t5 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            Padding = UDim.new(0, 1),
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    local v14 = #t5
    local t6 = {
        LayoutOrder = 1,
        Size = UDim2.fromScale(0.8, 0.05)
    }
    local SoundMap = p1.SoundMap

    local function v15(p5, p6) -- line: 80
        table.insert(p5, {
            key = p6.Key
        })

        return p5
    end

    local t8 = {}

    for i = 1, #SoundMap do
        local v16 = SoundMap[i]
        local _ = i - 1

        table.insert(t8, {
            key = v16.Key
        })
    end

    t6.Items = t8
    t6.InputText = ""

    t6.OnTextChange = function(p7, p8) -- line: 97
        -- upvalues: v3 (copy), v5 (copy), v6 (copy)
        v5(p7)
        v3((v6(p7, p8)))
    end

    t6.PlaceHolderText = "Search Sounds"
    t5[v14 + 1] = src.createElement(AutoCompleteSearchbar, t6)

    local function v17(p9, p10) -- line: 103
        -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), src (copy), Theme (copy)
        return src.createElement("TextButton", {
            Text = p9.Key,
            BackgroundTransparency = 0,
            BackgroundColor3 = Theme.backgroundPrimary,
            Font = Enum.Font.Arial,
            TextXAlignment = Enum.TextXAlignment.Left,
            Size = UDim2.fromScale(1, 0.05),
            TextSize = 18,
            LayoutOrder = p10,
            BorderSizePixel = 0,
            TextColor3 = Color3.fromRGB(255, 255, 255),
            [src.Event.MouseButton1Click] = function() -- line: 115
                -- upvalues: p9 (copy), AudioCategory (copy), AudioManager (copy), KnitClient (copy)
                if KnitClient.Controllers.SoundTestController.activeAudioPlayback then
                    KnitClient.Controllers.SoundTestController.activeAudioPlayback:Stop()
                    KnitClient.Controllers.SoundTestController.activeAudioPlayback:Destroy()
                end

                KnitClient.Controllers.SoundTestController.activeAudioPlayback = AudioManager:playAudio(p9.AssetId, {
                    category = AudioCategory.GAMEPLAY
                })
            end
        })
    end

    local v18 = table.create(#v2)

    for v19, v20 in v2 do
        v18[v19] = v17(v20, v19 - 1, v2)
    end

    local t11 = {
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        ScrollBarThickness = 4,
        ScrollBarImageTransparency = 0.3,
        LayoutOrder = 2,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(0.8, 1),
        BackgroundColor3 = Color3.fromRGB(0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.XY,
        ScrollingDirection = Enum.ScrollingDirection.Y,
        ScrollBarImageColor3 = Color3.fromRGB(255, 255, 255)
    }
    local t12 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            Padding = UDim.new(0, 1),
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    local v21 = #t12

    for v22, v23 in v18 do
        t12[v21 + v22] = v23
    end

    t5[v14 + 2] = src.createElement("ScrollingFrame", t11, t12)
    t4[v13 + 1] = src.createElement(SlideIn, {}, t5)

    return src.createFragment({
        SoundTestScreenGUI = src.createElement("ScreenGui", t3, t4)
    })
end

local v24 = src2.new(src)(v1)

return {
    SoundTestApp = src3.connect(function(_, p12) -- line: 166
        local t13 = {}

        for v25, v26 in p12 do
            t13[v25] = v26
        end

        return t13
    end)(v24)
}
