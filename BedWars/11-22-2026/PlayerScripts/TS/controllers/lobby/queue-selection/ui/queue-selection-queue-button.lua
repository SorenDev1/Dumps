-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, UIUtil = out.ColorUtil, out.DeviceUtil, out.UIUtil
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local UserInputService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").UserInputService
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local v2 = RuntimeLib.import(script, script.Parent.Parent.Parent, "lobby-hud", "lobby-play-menu", "lobby-play-menu-pages")
local LobbyPlayMenuPage, LobbyPlayMenuPageMeta = v2.LobbyPlayMenuPage, v2.LobbyPlayMenuPageMeta

local function v3(p1, p2) -- line: 16
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), UIUtil (copy), v1 (copy), src (copy), UserInputService (copy), getQueueMeta (copy), Theme (copy), LobbyPlayMenuPage (copy), LobbyPlayMenuPageMeta (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v4 = src.createRef()

    useEffect(function() -- line: 20
        -- upvalues: v4 (copy), UIUtil (copy), UserInputService (copy)
        if UserInputService.GamepadEnabled then
            UIUtil:selectGui(v4:getValue())
        end
    end, {})

    local v5 = v1.entries(LobbyPlayMenuPageMeta)

    local function v6(p3) -- line: 26
        -- upvalues: p1 (copy), LobbyPlayMenuPage (copy)
        local v7 = p3[1]
        local v8

        for v9, v10 in p3[2].queueCardVariants do
            local _ = v9 - 1

            if v10.queueType == p1.QueueType == true then
                v8 = v10
                break
            end

            v8 = nil
        end

        return v8 ~= nil and v7 ~= LobbyPlayMenuPage.WELCOME
    end

    local v11

    for v12, v13 in v5 do
        if v6(v13, v12 - 1, v5) == true then
            v11 = v13
            break
        end
    end

    local v14

    if v11 then
        local _ = v11[1]

        for v15, v16 in v11[2].queueCardVariants do
            local _ = v15 - 1

            if v16.queueType == p1.QueueType == true then
                v14 = v16
                break
            end

            v14 = nil
        end

        if v14 ~= nil then
            v14 = v14.cardProps

            if v14 ~= nil then
                v14 = v14.CardData

                if v14 ~= nil then
                    v14 = v14.title
                end
            end
        end
    end

    local t1 = {
        [src.Ref] = v4,
        Size = UDim2.new(0.9, 0, 0, 50),
        BackgroundColor3 = ColorUtil.WHITE,
        BorderSizePixel = 0,
        Selectable = true,
        [src.Event.Activated] = function() -- line: 94
            -- upvalues: p1 (copy)
            p1.OnClick(p1.QueueType)
        end
    }
    local t2 = {
        src.createElement("UIStroke", {
            Thickness = 1,
            Color = Theme.textPrimary
        }, {
            src.createElement("UIGradient", {
                Rotation = -90,
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0),
                    NumberSequenceKeypoint.new(1, 1)
                })
            })
        }),
        src.createElement("UIGradient", {
            Rotation = 90,
            Color = ColorSequence.new(Color3.fromRGB(107, 112, 185), ColorUtil.darken(Color3.fromRGB(107, 112, 185), 0.8))
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        })
    }
    local v17 = #t2
    local t3 = {
        SizeConstraint = "RelativeXX",
        AutomaticSize = "Y",
        TextScaled = true,
        BackgroundTransparency = 1,
        RichText = true,
        Size = UDim2.fromScale(1, 0),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.4),
        TextColor3 = ColorUtil.WHITE,
        Text = if v14 == nil then getQueueMeta(p1.QueueType).title else v14
    }

    t2[v17 + 1] = src.createElement("TextLabel", t3, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = DeviceUtil.isSmallScreen() and 12 or 14
        })
    })
    t2[v17 + 2] = src.createElement("TextLabel", {
        SizeConstraint = "RelativeXX",
        AutomaticSize = "Y",
        BackgroundTransparency = 1,
        TextScaled = true,
        Text = "[Click to play]",
        Size = UDim2.fromScale(1, 0),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.7),
        TextColor3 = Color3.fromRGB(206, 206, 206)
    }, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = DeviceUtil.isSmallScreen() and 8 or 10
        })
    })

    return src.createElement("ImageButton", t1, t2)
end

return {
    QueueSelectionQueueButton = src2.new(src)(v3)
}
