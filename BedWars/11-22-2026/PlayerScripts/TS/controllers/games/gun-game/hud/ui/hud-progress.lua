-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local gunGameStages = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "gun-game", "gun-game-stages").gunGameStages
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.FIRST = 0
t1[0] = "FIRST"
self.MIDDLE = 1
t1[1] = "MIDDLE"
self.LAST = 2
t1[2] = "LAST"

local t4 = {
    start = 1,
    progress = 1,
    place = "1st (tied)",
    highlightFirst = true,
    highlightMiddle = false,
    highlightLast = false,
    win = #gunGameStages,
    lastImageId = getItemMeta(gunGameStages[1][1].item).image,
    currentImageId = getItemMeta(gunGameStages[2][1].item).image,
    nextImageId = getItemMeta(gunGameStages[3][1].item).image
}
local HudProgress = src.Component:extend("HudProgress")

function HudProgress.init(p1, _) -- line: 40
    -- upvalues: Maid (copy), t4 (copy)
    p1.connectionMaid = Maid.new()
    p1:setState({
        progress = t4.progress,
        lastImageId = t4.lastImageId,
        currentImageId = t4.currentImageId,
        nextImageId = t4.nextImageId,
        place = t4.place,
        highlightFirst = t4.highlightFirst,
        highlightMiddle = t4.highlightMiddle,
        highlightLast = t4.highlightLast
    })
    p1:listenForProgressUpdates()
    p1:listenForLeaderboardUpdates()
end

function HudProgress.render(p3) -- line: 55
    -- upvalues: src (copy), self (copy)
    return src.createFragment({
        p3:createStageIndicator(),
        p3:createWeaponLabel(Vector2.new(0.44, 0.06), p3.state.lastImageId, self.FIRST),
        p3:createWeaponLabel(Vector2.new(0.51, 0.06), p3.state.currentImageId, self.MIDDLE),
        p3:createWeaponLabel(Vector2.new(0.58, 0.06), p3.state.nextImageId, self.LAST),
        p3:createPlaceIndicator()
    })
end

function HudProgress.willUnmount(p4) -- line: 64
    p4.connectionMaid:DoCleaning()
end

function HudProgress.createStageIndicator(p5) -- line: 67
    -- upvalues: ColorUtil (copy), src (copy), Theme (copy)
    local v2 = 0.925 * (p5.state.progress / p5.props.win)
    local v3 = ColorUtil.brighten(Theme.backgroundPrimary, 0.3)

    return src.createFragment({
        src.createElement("Frame", {
            BackgroundTransparency = 0.25,
            Size = UDim2.fromScale(0.19, 0.027),
            Position = UDim2.fromScale(0.41, 0.11),
            BackgroundColor3 = Theme.backgroundPrimary
        }, {
            src.createElement("UIStroke", {
                Thickness = 1,
                Color = v3
            }),
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.2, 0)
            }),
            src.createElement("Frame", {
                Size = UDim2.fromScale(v2, 0.5),
                Position = UDim2.fromScale(0.04, 0.25),
                BackgroundColor3 = v3
            }, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0.2, 0)
                })
            })
        }),
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            TextStrokeTransparency = 0,
            RichText = true,
            TextScaled = true,
            ZIndex = 3,
            Position = UDim2.fromScale(0.565, 0.105),
            FontSize = Enum.FontSize.Size28,
            Size = UDim2.fromScale(0.05, 0.05),
            TextColor3 = Color3.fromRGB(255, 255, 255),
            TextStrokeColor3 = Color3.fromRGB(0, 0, 0),
            Font = Enum.Font.LuckiestGuy,
            Text = tostring(p5.state.progress) .. " / " .. tostring(p5.props.win)
        })
    })
end

function HudProgress.createPlaceIndicator(p6) -- line: 111
    -- upvalues: src (copy)
    return src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        TextStrokeTransparency = 0,
        RichText = true,
        Position = UDim2.fromScale(0.51, 0),
        FontSize = Enum.FontSize.Size24,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextStrokeColor3 = Color3.fromRGB(0, 0, 0),
        Font = Enum.Font.LuckiestGuy,
        Text = p6.state.place
    })
end

function HudProgress.createWeaponLabel(p7, p8, p9, p10) -- line: 124
    -- upvalues: ColorUtil (copy), src (copy), Theme (copy), self (copy)
    local v6 = p10 == self.FIRST and p7.state.highlightFirst
    local v7 = p10 == self.MIDDLE and p7.state.highlightMiddle
    local v8 = p10 == self.LAST and p7.state.highlightLast
    local t6 = {
        transparency = 0.7,
        backgroundColor = Theme.backgroundPrimary,
        strokeColor = Theme.backgroundPrimary,
        size = UDim2.fromScale(0.05, 0.05)
    }

    if v6 or v7 then
        t6.size = UDim2.fromScale(0.07, 0.07)
        t6.transparency = 0
    end

    if v8 then
        t6.size = UDim2.fromScale(0.07, 0.07)
        t6.transparency = 0
        t6.backgroundColor = Color3.new(220, 188, 129)
        t6.strokeColor = Color3.new(220, 188, 129)
    end

    return src.createElement("ImageLabel", {
        BackgroundTransparency = 0.5,
        Position = UDim2.fromScale(p8.X, p8.Y),
        Size = t6.size,
        ScaleType = Enum.ScaleType.Fit,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Image = p9,
        BackgroundColor3 = t6.backgroundColor,
        ImageTransparency = t6.transparency
    }, {
        src.createElement("UIStroke", {
            Thickness = 2,
            Color = ColorUtil.brighten(t6.strokeColor, 0.3)
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.1, 0)
        })
    })
end

function HudProgress.listenForProgressUpdates(p11) -- line: 165
    -- upvalues: gunGameStages (copy), getItemMeta (copy), default (copy), t4 (copy)
    local connection = default.Client:WaitFor("GunGameUpdate"):expect():Connect(function(p12) -- line: 166
        -- upvalues: p11 (copy), gunGameStages (copy), getItemMeta (copy), t4 (copy)
        local lastImageId, currentImageId, nextImageId

        if p12.progress == p11.props.start then
            lastImageId = t4.lastImageId
            currentImageId = t4.currentImageId
            nextImageId = t4.nextImageId
            p11:updateHighlightStates(true, false, false)
        elseif p12.progress == p11.props.win then
            lastImageId = getItemMeta(gunGameStages[p12.progress - 3 + 1][1].item).image
            currentImageId = getItemMeta(gunGameStages[p12.progress - 2 + 1][1].item).image
            nextImageId = getItemMeta(gunGameStages[p12.progress - 1 + 1][1].item).image
            p11:updateHighlightStates(false, false, true)
        else
            lastImageId = getItemMeta(gunGameStages[p12.progress - 2 + 1][1].item).image
            currentImageId = getItemMeta(gunGameStages[p12.progress - 1 + 1][1].item).image
            nextImageId = getItemMeta(gunGameStages[p12.progress + 1][1].item).image
            p11:updateHighlightStates(false, true, false)
        end

        p11:setState({
            progress = p12.progress,
            lastImageId = lastImageId,
            currentImageId = currentImageId,
            nextImageId = nextImageId
        })
    end)

    p11.connectionMaid:GiveTask(connection)
end

function HudProgress.listenForLeaderboardUpdates(p13) -- line: 198
    -- upvalues: default (copy)
    local connection = default.Client:WaitFor("GunGameLeaderboardUpdate"):expect():Connect(function(p14) -- line: 199
        -- upvalues: p13 (copy)
        local v9 = p13:ordinalSuffix(p14.place)

        if p14.tied then
            v9 ..= " (tied)"
        end

        p13:setState({
            place = v9
        })
    end)

    p13.connectionMaid:GiveTask(connection)
end

function HudProgress.ordinalSuffix(_, p16) -- line: 210
    local v10 = p16 % 10
    local v11 = p16 % 100

    if v10 == 1 and v11 ~= 11 then
        return tostring(p16) .. "st"
    end

    if v10 == 2 and v11 ~= 12 then
        return tostring(p16) .. "nd"
    end

    if v10 ~= 3 or v11 == 13 then
        return tostring(p16) .. "th"
    end

    return tostring(p16) .. "rd"
end

function HudProgress.updateHighlightStates(p17, p18, p19, p20) -- line: 224
    p17:setState({
        highlightFirst = p18,
        highlightMiddle = p19,
        highlightLast = p20
    })
end

return {
    HudProgressWrapper = function() -- HudProgressWrapper | line: 232
        -- upvalues: src (copy), t4 (copy), HudProgress (copy)
        return src.createElement("ScreenGui", {
            ResetOnSpawn = false
        }, {
            src.createElement(HudProgress, {
                start = t4.start,
                win = t4.win
            })
        })
    end,
    HudProgress = HudProgress
}
