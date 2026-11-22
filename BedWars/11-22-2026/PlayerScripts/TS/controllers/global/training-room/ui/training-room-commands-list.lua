-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ScaleComponent, AudioManager, WidgetComponent = out.AutoSizedText, out.ScaleComponent, out.AudioManager, out.WidgetComponent
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local TrainingRoomCommandsMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "training-room", "training-room-commands-meta").TrainingRoomCommandsMeta
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v2(p1, p2) -- line: 16
    -- upvalues: Flamework (copy), AutoSizedText (copy), ScaleComponent (copy), AudioManager (copy), WidgetComponent (copy), v1 (copy), src (copy), TrainingRoomCommandsMeta (copy), GameSound (copy), Theme (copy)
    local _ = p2.useState

    p2.useEffect(function() -- line: 19
        -- upvalues: AudioManager (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.UI_OPEN_2)

        return function() -- line: 21
            -- upvalues: AudioManager (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.UI_CLOSE_2)
        end
    end, {})

    local t1 = {}
    local v3 = v1.values(TrainingRoomCommandsMeta)

    local function v4(p3, _) -- line: 27
        -- upvalues: t1 (copy), AutoSizedText (copy), src (copy)
        table.insert(t1, (src.createElement(AutoSizedText, {
            TextTransparency = 0,
            BackgroundTransparency = 1,
            TextScaled = true,
            Size = UDim2.fromScale(0.65, 0.085),
            Text = p3.commandName,
            TextColor3 = Color3.fromRGB(242, 242, 242),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Font = Enum.Font.FredokaOne,
            TextXAlignment = Enum.TextXAlignment.Center
        })))
    end

    for v6, v7 in v3 do
        v4(v7, v6 - 1, v3)
    end

    local t2 = {}
    local v8 = v1.values(TrainingRoomCommandsMeta)

    local function v9(p5, _) -- line: 48
        -- upvalues: t2 (copy), AutoSizedText (copy), src (copy)
        table.insert(t2, (src.createElement(AutoSizedText, {
            TextTransparency = 0,
            BackgroundTransparency = 1,
            TextScaled = true,
            Size = UDim2.fromScale(0.65, 0.085),
            Text = p5.commandDescription,
            TextColor3 = Color3.fromRGB(242, 242, 242),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Font = Enum.Font.FredokaOne,
            TextXAlignment = Enum.TextXAlignment.Center
        })))
    end

    for v11, v12 in v8 do
        v9(v12, v11 - 1, v8)
    end

    local t3 = {
        ResetOnSpawn = false,
        DisplayOrder = 1001
    }
    local t4 = {}
    local v13 = #t4
    local t5 = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(750, 350)
    }
    local t6 = {
        src.createElement(ScaleComponent, {
            MaximumSize = Vector2.new(1050, 489.99999999999994),
            ScreenPadding = Vector2.new(24, 24)
        })
    }
    local v14 = #t6
    local t7 = {
        ClipsDescendents = false,
        Title = "Commands Panel               NOTE: Most custom match commands work here too",
        AppId = p1.AppId,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        OnClose = function() -- OnClose | line: 93
            -- upvalues: p1 (copy), Flamework (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(p1.AppId)
        end,
        ContentUIPadding = src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 0),
            PaddingBottom = UDim.new(0, 0),
            PaddingLeft = UDim.new(0, 0),
            PaddingRight = UDim.new(0, 0)
        })
    }
    local t8 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            SortOrder = "LayoutOrder"
        })
    }
    local v15 = #t8
    local t9 = {
        LayoutOrder = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(0.2, 1),
        BackgroundColor3 = Theme.backgroundTertiary
    }
    local t10 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            HorizontalAlignment = "Center",
            Padding = UDim.new(0, 20)
        }),
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 15)
        })
    }
    local v16 = #t10

    for v17, v18 in t1 do
        t10[v16 + v17] = v18
    end

    t8[v15 + 1] = src.createElement("Frame", t9, t10)

    local t11 = {
        LayoutOrder = 1,
        BorderSizePixel = 0,
        BackgroundTransparency = 0.25,
        Size = UDim2.fromScale(0.8, 1),
        Position = UDim2.fromScale(0.5, 0.5),
        BackgroundColor3 = Theme.backgroundSecondary
    }
    local t12 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            HorizontalAlignment = "Center",
            Padding = UDim.new(0, 20)
        }),
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 15)
        })
    }
    local v19 = #t12

    for v20, v21 in t2 do
        t12[v19 + v20] = v21
    end

    t8[v15 + 2] = src.createElement("Frame", t11, t12)
    t6[v14 + 1] = src.createElement(WidgetComponent, t7, t8)
    t4[v13 + 1] = src.createElement("Frame", t5, t6)

    return src.createFragment({
        TrainingRoomCommandsGui = src.createElement("ScreenGui", t3, t4)
    })
end

local v22 = src2.new(src)(v2)

return {
    TrainingRoomCommandsList = src3.connect(function(_, p8) -- line: 163
        local t13 = {}

        for v23, v24 in p8 do
            t13[v23] = v24
        end

        return t13
    end)(v22)
}
