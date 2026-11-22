-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, Empty, ImageId, ScaleComponent = out.DeviceUtil, out.Empty, out.ImageId, out.ScaleComponent
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService = services.Players, services.RunService
local LobbyHudSideButton = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lobby", "lobby-hud", "lobby-hud-side", "lobby-hud-side-button").LobbyHudSideButton
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local AfkPlaceUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "afk-area", "afk-place", "afk-place-utils").AfkPlaceUtils
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId

local function v1(_, p2) -- line: 22
    -- upvalues: Flamework (copy), DeviceUtil (copy), Empty (copy), ImageId (copy), ScaleComponent (copy), KnitClient (copy), src (copy), Players (copy), RunService (copy), LobbyHudSideButton (copy), ClientStore (copy), BedwarsAppIds (copy), AfkPlaceUtils (copy), QueueType (copy), BedwarsImageId (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(nil)
    local v4, v5 = useState("0.00")
    local v6, v7 = useState("0.00")
    local v8, v9 = useState(true)
    local dpsData

    useEffect(function() -- line: 30
        -- upvalues: v3 (copy), v5 (copy), v7 (copy), dpsData (ref), KnitClient (copy), Players (copy), RunService (copy)
        KnitClient.Controllers.TrainingRoomDpsCounterController.syncEvents.PlayerDpsUpdatedEvent:connect(function(p3) -- line: 31
            -- upvalues: v3 (copy), v5 (copy), v7 (copy), dpsData (ref), Players (copy)
            if p3.player ~= Players.LocalPlayer then
                return
            end

            v3(p3.dpsData)
            dpsData = p3.dpsData

            if p3.clear then
                v7("0.00")
                v5("0.00")
            end
        end)
        RunService.Heartbeat:Connect(function() -- line: 41
            -- upvalues: v5 (copy), v7 (copy), dpsData (ref)
            if not dpsData or not dpsData.isRecording then
                return nil
            end

            local v10 = tick() - dpsData.damageRecordingStartTime

            v5((string.format("%.2f", v10)))

            local v12 = dpsData.totalDamage / v10

            v7((string.format("%.2f", v12)))
        end)
    end, {})

    local t1 = {
        ResetOnSpawn = false
    }
    local t2 = {}
    local v14 = #t2
    local t3 = {
        Size = UDim2.fromOffset(110, 600),
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.fromScale(0.01, DeviceUtil.isSmallScreen() and 0.43 or 0.5)
    }
    local t4 = {
        src.createElement(ScaleComponent, {
            MaximumSize = Vector2.new(110, 600)
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            VerticalAlignment = "Center",
            HorizontalAlignment = "Left",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 6)
        }),
        src.createElement(LobbyHudSideButton, {
            Text = "COMMANDS",
            Icon = ImageId.WARNING,
            OnClick = function() -- OnClick | line: 80
                -- upvalues: Flamework (copy), BedwarsAppIds (copy)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.TRAINING_ROOM_COMMANDS_APP, {})
            end
        }),
        if v8 then src.createElement(LobbyHudSideButton, {
            Text = "STOP DPS",
            Icon = BedwarsImageId.SWORD_ICON,
            OnClick = function() -- OnClick | line: 87
                -- upvalues: v9 (copy), KnitClient (copy)
                v9(false)
                KnitClient.Controllers.TrainingRoomDpsCounterController:setDpsTrackingEnabled(false)
            end
        }) else src.createElement(LobbyHudSideButton, {
            Text = "RESTART DPS",
            Icon = BedwarsImageId.SWORD_ICON,
            OnClick = function() -- OnClick | line: 94
                -- upvalues: v9 (copy), KnitClient (copy)
                v9(true)
                KnitClient.Controllers.TrainingRoomDpsCounterController:setDpsTrackingEnabled(true)
            end
        })
    }
    local v19 = #t4
    local v20 = KnitClient.Controllers.MatchController:getQueueType() ~= QueueType.CUSTOM_KIT_CREATION and src.createElement(LobbyHudSideButton, {
        Text = "CHANGE KIT",
        Icon = ImageId.HELMET_SOLID,
        OnClick = function() -- OnClick | line: 104
            -- upvalues: Flamework (copy), ClientStore (copy), BedwarsAppIds (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.KIT_SHOP_APP, {
                ShowAllKits = true,
                SelectedKit = ClientStore:getState().Bedwars.kit
            })
        end
    })

    if v20 then
        t4[v19 + 1] = v20
    end

    t2[v14 + 1] = src.createElement(Empty, t3, t4)
    t2[v14 + 2] = src.createElement(Empty, {
        Size = UDim2.fromScale(0.5, 0.25),
        AnchorPoint = Vector2.new(1, 1),
        Position = UDim2.fromScale(1, 0.3)
    }, {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            VerticalAlignment = "Top",
            HorizontalAlignment = "Right",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 5)
        }),
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            TextStrokeTransparency = 1,
            TextSize = 15,
            Text = "Total Damage: " .. string.format("%.2f", if v2 then v2.totalDamage else 0),
            AnchorPoint = Vector2.new(1, 1),
            Size = UDim2.fromScale(1, 0.15),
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
            TextSize = 15,
            Text = "Damage Per Second: " .. v6,
            AnchorPoint = Vector2.new(1, 1),
            Size = UDim2.fromScale(1, 0.15),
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
            TextSize = 15,
            Text = "Time: " .. v4,
            AnchorPoint = Vector2.new(1, 1),
            Size = UDim2.fromScale(1, 0.15),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Regular),
            AutomaticSize = Enum.AutomaticSize.X,
            Font = AfkPlaceUtils.Theme.font,
            TextXAlignment = Enum.TextXAlignment.Right,
            TextColor3 = Color3.new(1, 0.23, 0.23)
        })
    })

    return src.createElement("ScreenGui", t1, t2)
end

local v23 = src2.new(src)(v1)

return {
    TrainingRoomHudSide = src3.connect(function(_, p5) -- line: 173
        local t9 = {}

        for v24, v25 in p5 do
            t9[v24] = v25
        end

        return t9
    end)(v23)
}
