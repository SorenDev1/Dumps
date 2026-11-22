-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, OfflinePlayerUtil = out.ColorUtil, out.DeviceUtil, out.OfflinePlayerUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local GamePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "player-util").GamePlayerUtil

local function v1(p1, p2) -- line: 13
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), OfflinePlayerUtil (copy), src (copy), Players (copy), ClientStore (copy), BedwarsImageId (copy), GamePlayerUtil (copy)
    local _, _ = p2.useState, p2.useEffect
    local v2 = {
        id = "4",
        name = "Orange",
        members = {
            [OfflinePlayerUtil.Dummy.Bryan3838.userId] = OfflinePlayerUtil.Dummy.Bryan3838,
            [OfflinePlayerUtil.Dummy.oiogy.userId] = OfflinePlayerUtil.Dummy.oiogy,
            [OfflinePlayerUtil.Dummy.Rascal.userId] = OfflinePlayerUtil.Dummy.Rascal
        },
        color = Color3.fromRGB(255, 166, 71)
    }
    local v3 = if DeviceUtil.isHoarceKat() then "3" else GamePlayerUtil.getGamePlayer(Players.LocalPlayer):getTeamId()

    if not DeviceUtil.isHoarceKat() then
        v2 = nil

        for v4, v5 in ClientStore:getState().Game.teams do
            local _ = v4 - 1

            if v5.id == p1.WinningTeamId == true then
                v2 = v5
                break
            end

            v2 = nil
        end
    end

    local v6 = v3 == (if v2 == nil then v2 else v2.id)
    local t1 = {
        BackgroundTransparency = 1,
        Size = p1.Size or UDim2.fromScale(0.5, 0.5),
        AnchorPoint = p1.AnchorPoint or Vector2.new(0.5, 0.5),
        Position = p1.Position or UDim2.fromScale(0.5, 0.5),
        LayoutOrder = p1.LayoutOrder
    }
    local t2 = {}
    local createElement = src.createElement
    local t3 = {
        ImageTransparency = 0.8,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1)
    }

    if v6 then
        t3.Image = BedwarsImageId.TROPHY_SOLID
        t3.ImageColor3 = Color3.fromHex("FFBD54")
    else
        t3.Image = BedwarsImageId.BURST_ICON
        t3.ImageColor3 = ColorUtil.WHITE
    end

    t3.ScaleType = Enum.ScaleType.Fit
    t3.Visible = not DeviceUtil.isSmallScreen()
    t2.MatchOutcomeImage = createElement("ImageLabel", t3)

    local _ = #t2
    local t4 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1)
    }
    local t5 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder
        }),
        MatchOutcome = src.createElement("TextLabel", {
            TextScaled = true,
            BackgroundTransparency = 1,
            LayoutOrder = 0,
            Size = UDim2.fromScale(1, DeviceUtil.isSmallScreen() and 0.6 or 0.5),
            Text = v6 and "VICTORY" or "DEFEAT",
            Font = Enum.Font.LuckiestGuy,
            TextColor3 = if v6 then ColorUtil.hexColor(8585079) else ColorUtil.WHITE
        })
    }
    local _ = #t5
    local t7 = {
        Size = UDim2.fromScale(1, DeviceUtil.isSmallScreen() and 0.3 or 0.2),
        Text = if v2 then string.upper(v2.name) .. " TEAM WINS" else "",
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
        TextColor3 = if v2 ~= nil then v2.color else v2
    }

    t7.TextScaled = true
    t7.BackgroundTransparency = 1
    t7.LayoutOrder = 1
    t5.WinningTeam = src.createElement("TextLabel", t7)
    t2.MatchOutcomeText = src.createElement("Frame", t4, t5)

    return src.createFragment({
        MatchOutcomeWrapper = src.createElement("Frame", t1, t2)
    })
end

return {
    MatchOutcome = src2.new(src)(v1)
}
