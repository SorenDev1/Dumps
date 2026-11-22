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
        -- upvalues: p1 (copy), v3 (copy), DeviceUtil (copy), default (copy)
        if DeviceUtil.isHoarceKat() then
            return nil
        end

        local ProgressInstance, ProgressAttribute = p1.ProgressInstance, p1.ProgressAttribute
        local v4 = ProgressInstance and ProgressAttribute
        local connection, Attribute

        if v4 ~= "" and v4 then
            local function v5() -- line: 32
                -- upvalues: ProgressInstance (copy), ProgressAttribute (copy), v3 (copy)
                local Attribute = ProgressInstance:GetAttribute(ProgressAttribute)

                if Attribute == nil then
                    Attribute = 0
                end

                v3(function(p3) -- line: 38
                    -- upvalues: Attribute (ref)
                    local v6 = table.create(#p3)

                    for v7, v8 in p3 do
                        local _ = v7 - 1
                        local t1 = {}

                        for v9, v10 in v8 do
                            t1[v9] = v10
                        end

                        local totalProgress = v8.totalProgress

                        t1.currentProgress = math.clamp(Attribute, 0, totalProgress)
                        t1.completed = Attribute >= v8.totalProgress
                        v6[v7] = t1
                    end

                    return v6
                end)
            end

            connection = ProgressInstance:GetAttributeChangedSignal(ProgressAttribute):Connect(v5)
            Attribute = ProgressInstance:GetAttribute(ProgressAttribute)

            if Attribute == nil then
                Attribute = 0
            end

            local Attribute2 = Attribute

            v3(function(p4) -- line: 38
                -- upvalues: Attribute2 (copy)
                local v11 = table.create(#p4)

                for v12, v13 in p4 do
                    local _ = v12 - 1
                    local t2 = {}

                    for v14, v15 in v13 do
                        t2[v14] = v15
                    end

                    t2.currentProgress = math.clamp(Attribute2, 0, v13.totalProgress)
                    t2.completed = Attribute2 >= v13.totalProgress
                    v11[v12] = t2
                end

                return v11
            end)

            local connection2 = connection

            return function() -- line: 60
                -- upvalues: connection2 (copy)
                return connection2:Disconnect()
            end
        end

        local connection2 = default.Client:GetNamespace("Halloween2024Remotes"):Get("CrystalBroken"):Connect(function() -- line: 86
            -- upvalues: v3 (copy)
            local n1 = 1

            v3(function(p5) -- line: 65
                -- upvalues: n1 (copy)
                local v16 = table.create(#p5)

                for v17, v18 in p5 do
                    local _ = v17 - 1
                    local v20 = math.min(v18.currentProgress + n1, v18.totalProgress)
                    local t3 = {}

                    for v21, v22 in v18 do
                        t3[v21] = v22
                    end

                    t3.currentProgress = v20
                    t3.completed = v18.totalProgress <= v20
                    v16[v17] = t3
                end

                return v16
            end)
        end)
        local connection3 = default.Client:GetNamespace("Halloween2024Remotes"):Get("CrystalTurnedIn"):Connect(function(p6) -- line: 89
            -- upvalues: v3 (copy)
            local amount = p6.amount

            v3(function(p7) -- line: 65
                -- upvalues: amount (copy)
                local v23 = table.create(#p7)

                for v24, v25 in p7 do
                    local _ = v24 - 1
                    local v27 = math.min(v25.currentProgress + amount, v25.totalProgress)
                    local t4 = {}

                    for v28, v29 in v25 do
                        t4[v28] = v29
                    end

                    t4.currentProgress = v27
                    t4.completed = v25.totalProgress <= v27
                    v23[v24] = t4
                end

                return v23
            end)
        end)

        return function() -- line: 92
            -- upvalues: connection2 (copy), connection3 (copy)
            connection2:Disconnect()
            connection3:Disconnect()
        end
    end, {
        p1.ProgressInstance,
        p1.ProgressAttribute
    })

    local v30 = src.createRef()
    local v31, v32 = useState(p1.ScreenSizeY / 2.1550802139037435)

    useEffect(function() -- line: 100
        -- upvalues: v30 (copy), v32 (copy), Maid (copy)
        local v33 = Maid.new()
        local v34 = v30:getValue()

        if v34 then
            v33:GiveTask(v34:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- line: 104
                -- upvalues: v34 (copy), v32 (copy)
                v32(v34.AbsoluteSize.Y)
            end))
        end

        return function() -- line: 108
            -- upvalues: v33 (copy)
            v33:DoCleaning()
        end
    end, {})

    local v35 = v31 / 28
    local v36 = v31 * 0.1
    local t5 = {
        ResetOnSpawn = false
    }
    local t6 = {}
    local v37 = #t6
    local t7 = {
        [src.Ref] = v30,
        Size = UDim2.fromScale(0.3, 0.5),
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.fromScale(0.98, 0.02),
        BorderSizePixel = 0,
        BackgroundTransparency = 1
    }
    local t8 = {}
    local v38 = #t8
    local t9 = {
        BackgroundTransparency = 0.4,
        BorderSizePixel = 0,
        Size = UDim2.new(0.9, 0, 0, v36 * #v2 + v36 * 0.5),
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.fromScale(1, 0),
        BackgroundColor3 = ColorUtil.BLACK
    }
    local t10 = {}
    local v39 = #t10

    local function v40(p8, p9) -- line: 139
        -- upvalues: v35 (copy), v36 (copy), ColorUtil (copy), src (copy), BedwarsImageId (copy), Theme (copy), shouldScaleText (ref)
        return src.createElement("Frame", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.new(0.95, 0, 0, v36),
            AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.new(0.5, 0, 0, v36 * p9)
        }, {
            src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ZIndex = 10,
                Size = UDim2.new(0.1, 0, 0, v36 * 0.7),
                Image = BedwarsImageId.CHECK_CIRCLE_SOLID,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0.03333333333333333, 0, 0, v36 * 0.5),
                ImageColor3 = Theme.backgroundSuccess,
                ImageTransparency = p8.completed and 0 or 1
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                })
            }),
            src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ZIndex = 9,
                Size = UDim2.new(0.1, 0, 0, v36 * 0.7),
                Image = BedwarsImageId.CIRCLE_SOLID,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0.03333333333333333, 0, 0, v36 * 0.5),
                ImageColor3 = if p8.completed then Theme.backgroundTertiary else Theme.backgroundPrimary
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                })
            }),
            src.createElement("TextLabel", {
                RichText = true,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Text = "<b>" .. p8.description .. "</b>",
                Size = UDim2.new(0.75, 0, 0, v36),
                AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.new(0.1, 0, 0, v36 * 0.52),
                TextSize = v35 * 0.9,
                TextScaled = shouldScaleText(p8.description),
                TextYAlignment = Enum.TextYAlignment.Center,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextColor3 = ColorUtil.WHITE
            }),
            src.createElement("TextLabel", {
                RichText = true,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Text = "<b>" .. tostring(p8.currentProgress) .. "/" .. tostring(p8.totalProgress) .. "</b>",
                Size = UDim2.new(0.1, 0, 0, v36),
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, 0, 0, v36 * 0.52),
                TextSize = v35,
                TextYAlignment = Enum.TextYAlignment.Center,
                TextXAlignment = Enum.TextXAlignment.Right,
                TextColor3 = if p8.completed then Theme.backgroundSuccess else ColorUtil.WHITE
            })
        })
    end

    local v45 = table.create(#v2)

    for v46, v47 in v2 do
        v45[v46] = v40(v47, v46 - 1, v2)
    end

    local t15 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.new(0.95, 0, 0, v36 * #v2),
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(0.5, 0, 0, v36 * 0.5 / 2)
    }
    local t16 = {}
    local v48 = #t16

    for v49, v50 in v45 do
        t16[v48 + v49] = v50
    end

    t10[v39 + 1] = src.createElement("Frame", t15, t16)
    t10[v39 + 2] = src.createElement("UICorner", {
        CornerRadius = UDim.new(0, 6)
    })
    t8[v38 + 1] = src.createElement("Frame", t9, t10)
    t6[v37 + 1] = src.createElement("Frame", t7, t8)

    return src.createFragment({
        TaskTrackerGUI = src.createElement("ScreenGui", t5, t6)
    })
end

function shouldScaleText(p10) -- line: 233
    return #string.gsub(p10, "<[^<>]->", "") > 27
end

return {
    HalloweenQuestTracker = src2.new(src)(v1)
}
