-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local DeviceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").DeviceUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local StudioQueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "_config", "studio-config-override").StudioQueueType
local EventMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-meta").EventMeta
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default

local function v1(p1, p2) -- line: 11
    -- upvalues: DeviceUtil (copy), KnitClient (copy), src (copy), StudioQueueType (copy), EventMeta (copy), getQueueMeta (copy), default (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2 = EventMeta[p1.EventType]
    local v3, v4 = useState((KnitClient.Controllers.GlobalTeamsController:getCollectedPointsDuringMatch()))
    local v5 = if DeviceUtil.isHoarceKat() then StudioQueueType else KnitClient.Controllers.MatchController:getQueueType()
    local v6 = not not (v5 and getQueueMeta(v5).disableTeamEventCollectable)

    useEffect(function() -- line: 22
        -- upvalues: v4 (copy), default (copy)
        local connection = default.Client:Get("TeamEventCollectableCollected"):Connect(function(p3) -- line: 23
            -- upvalues: v4 (copy)
            v4(p3.amountAfterCollection)
        end)

        return function() -- line: 26
            -- upvalues: connection (copy)
            connection:Disconnect()
        end
    end, {})

    local v7 = not v6

    if v7 then
        local t1 = {
            Size = UDim2.fromScale(0.8, 0.8),
            SizeConstraint = Enum.SizeConstraint.RelativeYY
        }
        local customPagesConfig = v2.customPagesConfig

        if customPagesConfig ~= nil then
            customPagesConfig = customPagesConfig.setTeamPage

            if customPagesConfig ~= nil then
                customPagesConfig = customPagesConfig.eventContributionCurrency
            end
        end

        t1.Image = customPagesConfig
        t1.BackgroundTransparency = 1
        t1.BorderSizePixel = 0
        v7 = src.createElement("ImageLabel", t1)
    end

    local t2 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.fromScale(1.16, 0.5),
        Size = UDim2.fromScale(0.15, 0.5)
    }
    local t3 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Left",
            VerticalAlignment = "Center",
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 2)
        })
    }
    local v8 = #t3

    if v7 then
        t3[v8 + 1] = v7
    end

    local v9 = #t3
    local v10 = not v6 and src.createElement("TextLabel", {
        TextScaled = true,
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.5, 0.5),
        TextColor3 = Color3.fromRGB(255, 255, 255),
        Text = tostring(v3),
        TextXAlignment = Enum.TextXAlignment.Left,
        Font = Enum.Font.Roboto
    })

    if v10 then
        t3[v9 + 1] = v10
    end

    return src.createFragment({
        HotbarTeamEventCollectableDisplay = src.createElement("Frame", t2, t3)
    })
end

return {
    HotbarTeamEventCollectableDisplay = src2.new(src)(v1)
}
