-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local DeviceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out", "shared", "util", "device-util").DeviceUtil
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local shouldScaleText

local function v1(p1, p2) -- line: 18
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), Maid (copy), src (copy), BedwarsImageId (copy), default (copy), Theme (copy), shouldScaleText (ref)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(p1.CurrentTasks)

    useEffect(function() -- line: 23
        -- upvalues: v3 (copy), DeviceUtil (copy), default (copy)
        if DeviceUtil.isHoarceKat() then
            return nil
        end

        local connection = default.Client:WaitFor("TutorialTasksUpdate"):expect():Connect(function(p3) -- line: 27
            -- upvalues: v3 (copy)
            v3(p3.tutorialData.currentTasks)
        end)

        return function() -- line: 30
            -- upvalues: connection (copy)
            connection:Disconnect()
        end
    end, {})

    local v4 = src.createRef()
    local v5, v6 = useState(p1.ScreenSizeY / 2.1550802139037435)

    useEffect(function() -- line: 37
        -- upvalues: v4 (copy), v6 (copy), Maid (copy)
        local v7 = Maid.new()
        local v8 = v4:getValue()

        if v8 then
            v7:GiveTask(v8:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- line: 41
                -- upvalues: v8 (copy), v6 (copy)
                v6(v8.AbsoluteSize.Y)
            end))
        end

        return function() -- line: 45
            -- upvalues: v7 (copy)
            v7:DoCleaning()
        end
    end, {})

    local v9 = v5 / 28
    local v10 = v5 * 0.1
    local t1 = {
        ResetOnSpawn = false
    }
    local t2 = {}
    local v11 = #t2
    local t3 = {
        [src.Ref] = v4,
        Size = UDim2.fromScale(0.3, 0.5),
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.fromScale(0.98, 0.02),
        BorderSizePixel = 0,
        BackgroundTransparency = 1
    }
    local t4 = {}
    local v12 = #t4
    local t5 = {
        BackgroundTransparency = 0.4,
        BorderSizePixel = 0,
        Size = UDim2.new(0.9, 0, 0, v10 * #v2 + v10 * 0.5),
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.fromScale(1, 0),
        BackgroundColor3 = ColorUtil.BLACK
    }
    local t6 = {}
    local v13 = #t6

    local function v14(p4, p5) -- line: 76
        -- upvalues: v9 (copy), v10 (copy), ColorUtil (copy), src (copy), BedwarsImageId (copy), Theme (copy), shouldScaleText (ref)
        return src.createElement("Frame", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.fromScale(0.95, v10),
            AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.fromScale(0.5, 0)
        }, {
            src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ZIndex = 10,
                Size = UDim2.new(0.1, 0, 0, v10 * 0.7),
                Image = BedwarsImageId.CHECK_CIRCLE_SOLID,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0.03333333333333333, 0, 0, v10 * 0.5 + v10 * p5),
                ImageColor3 = Theme.backgroundSuccess,
                ImageTransparency = p4.completed and 0 or 1
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                })
            }),
            src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ZIndex = 9,
                Size = UDim2.new(0.1, 0, 0, v10 * 0.7),
                Image = BedwarsImageId.CIRCLE_SOLID,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0.03333333333333333, 0, 0, v10 * 0.5 + v10 * p5),
                ImageColor3 = if p4.completed then Theme.backgroundTertiary else Theme.backgroundPrimary
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                })
            }),
            src.createElement("TextLabel", {
                RichText = true,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Text = "<b>" .. p4.meta.description .. "</b>",
                Size = UDim2.new(0.8, 0, 0, v10),
                AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.new(0.1, 0, 0, v10 * 0.52 + v10 * p5),
                TextSize = v9 * 0.9,
                TextScaled = shouldScaleText(p4.meta.description),
                TextYAlignment = Enum.TextYAlignment.Center,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextColor3 = ColorUtil.WHITE
            }),
            src.createElement("TextLabel", {
                RichText = true,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Text = "<b>" .. tostring(p4.currentProgress) .. "/" .. tostring(p4.meta.totalProgress) .. "</b>",
                Size = UDim2.new(0.1, 0, 0, v10),
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, 0, 0, v10 * 0.52 + v10 * p5),
                TextSize = v9,
                TextYAlignment = Enum.TextYAlignment.Center,
                TextXAlignment = Enum.TextXAlignment.Right,
                TextColor3 = if p4.completed then Theme.backgroundSuccess else ColorUtil.WHITE
            })
        })
    end

    local v19 = table.create(#v2)

    for v20, v21 in v2 do
        v19[v20] = v14(v21, v20 - 1, v2)
    end

    local t11 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.new(0.95, 0, 0, v10 * #v2),
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(0.5, 0, 0, v10 * 0.5 / 2)
    }
    local t12 = {}
    local v22 = #t12

    for v23, v24 in v19 do
        t12[v22 + v23] = v24
    end

    t6[v13 + 1] = src.createElement("Frame", t11, t12)
    t6[v13 + 2] = src.createElement("UICorner", {
        CornerRadius = UDim.new(0, 6)
    })
    t4[v12 + 1] = src.createElement("Frame", t5, t6)
    t2[v11 + 1] = src.createElement("Frame", t3, t4)

    return src.createFragment({
        TaskTrackerGUI = src.createElement("ScreenGui", t1, t2)
    })
end

function shouldScaleText(p6) -- line: 170
    return #string.gsub(p6, "<[^<>]->", "") > 27
end

return {
    TutorialTaskTracker = src2.new(src)(v1)
}
