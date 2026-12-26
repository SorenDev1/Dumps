-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService = services.Players, services.RunService
local AfkPlaceUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "afk-area", "afk-place", "afk-place-utils").AfkPlaceUtils
local NametagConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "nametag", "nametag-config").NametagConfig

local function v1(p1, p2) -- line: 11
    -- upvalues: KnitClient (copy), src (copy), Players (copy), RunService (copy), AfkPlaceUtils (copy), NametagConfig (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(nil)
    local v4
    local v5 = p1.initialPlayerDpsData
    local _, v6 = useState("0.00")
    local v7, v8 = useState("0.00")
    local v9, v10 = useState("0.00")

    useEffect(function() -- line: 20
        -- upvalues: p1 (copy), v3 (copy), v4 (ref), v5 (ref), v6 (copy), v8 (copy), v10 (copy), KnitClient (copy), Players (copy), RunService (copy)
        v3(p1.initialTargetDpsData)
        v4 = p1.initialTargetDpsData
        KnitClient.Controllers.TrainingRoomDpsCounterController.syncEvents.PlayerDpsUpdatedEvent:connect(function(p3) -- line: 25
            -- upvalues: p1 (copy), v3 (copy), v4 (ref), v5 (ref), v6 (copy), Players (copy)
            if p3.player ~= Players.LocalPlayer then
                return
            end

            v5 = p3.dpsData

            local v11 = p3.dpsData.targetDamageDataMap[p1.entityInstance]

            if not v11 then
                return
            end

            v3(v11)
            v4 = v11
            v6(string.format("%.2f", v11.totalDamage))
        end)

        local connection = RunService.Heartbeat:Connect(function() -- line: 38
            -- upvalues: v4 (ref), v5 (ref), v8 (copy), v10 (copy)
            if not v4 or not v5 or not v5.isRecording then
                return nil
            end

            local v12 = tick() - v4.damageRecordingStartTime

            v10((string.format("%.2f", v12)))

            local v14 = v4.totalDamage / v12

            v8((string.format("%.2f", v14)))
        end)

        return function() -- line: 55
            -- upvalues: connection (copy)
            connection:Disconnect()
        end
    end, {})

    return src.createFragment({
        ["TrainingRoomEntityDpsBillboard_" .. p1.entityInstance.Name] = src.createElement("BillboardGui", {
            StudsOffsetWorldSpace = Vector3.new(0, 6.5, 0),
            AlwaysOnTop = true,
            ResetOnSpawn = false,
            AutoLocalize = false,
            Adornee = p1.entityInstance,
            Size = UDim2.fromScale(10, 5),
            MaxDistance = NametagConfig.BillboardMaxDistanceGame
        }, {
            src.createElement("Frame", {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Size = UDim2.fromScale(1, 1)
            }, {
                src.createElement("UIListLayout", {
                    FillDirection = "Vertical",
                    VerticalAlignment = "Bottom",
                    HorizontalAlignment = "Left",
                    SortOrder = "LayoutOrder",
                    Padding = UDim.new(0, 6)
                }),
                src.createElement("TextLabel", {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    TextStrokeTransparency = 1,
                    TextSize = 12,
                    LayoutOrder = 0,
                    Text = "Total Damage: " .. string.format("%.2f", if v2 then v2.totalDamage else 0),
                    AnchorPoint = Vector2.new(0, 0),
                    Size = UDim2.new(1, 0, 0, 13),
                    FontFace = Font.fromName("Roboto", Enum.FontWeight.Regular),
                    AutomaticSize = Enum.AutomaticSize.X,
                    Font = AfkPlaceUtils.Theme.font,
                    TextXAlignment = Enum.TextXAlignment.Right,
                    TextColor3 = Color3.new(1, 0.23, 0.23)
                }),
                src.createElement("TextLabel", {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    TextStrokeTransparency = 1,
                    TextSize = 12,
                    LayoutOrder = 1,
                    Text = "Damage Per Second: " .. v7,
                    AnchorPoint = Vector2.new(0, 0),
                    Size = UDim2.new(1, 0, 0, 13),
                    FontFace = Font.fromName("Roboto", Enum.FontWeight.Regular),
                    AutomaticSize = Enum.AutomaticSize.X,
                    Font = AfkPlaceUtils.Theme.font,
                    TextXAlignment = Enum.TextXAlignment.Right,
                    TextColor3 = Color3.new(1, 0.23, 0.23)
                }),
                src.createElement("TextLabel", {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    TextStrokeTransparency = 1,
                    TextSize = 12,
                    LayoutOrder = 2,
                    Text = "Time: " .. v9,
                    AnchorPoint = Vector2.new(0, 0),
                    Size = UDim2.new(1, 0, 0, 13),
                    FontFace = Font.fromName("Roboto", Enum.FontWeight.Regular),
                    AutomaticSize = Enum.AutomaticSize.X,
                    Font = AfkPlaceUtils.Theme.font,
                    TextXAlignment = Enum.TextXAlignment.Right,
                    TextColor3 = Color3.new(1, 0.23, 0.23)
                })
            })
        })
    })
end

return {
    TrainingRoomEntityDpsBillboard = src2.new(src)(v1)
}
