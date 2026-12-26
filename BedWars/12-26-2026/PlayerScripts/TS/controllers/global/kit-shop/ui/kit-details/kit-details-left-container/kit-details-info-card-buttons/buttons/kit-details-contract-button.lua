-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil = out.ColorUtil, out.DeviceUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local KitContractRewards = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "kit-contract", "kit-contract-rewards").KitContractRewards
local KitContractUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "kit-contract", "kit-contract-utils").KitContractUtils
local KitDetailsButton = RuntimeLib.import(script, script.Parent.Parent, "kit-details-button").KitDetailsButton

local function v1(p1, p2) -- line: 15
    -- upvalues: Flamework (copy), ColorUtil (copy), DeviceUtil (copy), KnitClient (copy), src (copy), BedwarsAppIds (copy), BedwarsImageId (copy), KitContractRewards (copy), KitContractUtils (copy), KitDetailsButton (copy)
    local useState, useEffect, useMemo = p2.useState, p2.useEffect, p2.useMemo
    local v2 = KitContractRewards[p1.SelectedKit]

    if v2 ~= nil then
        v2 = v2.rewards
    end

    local v3 = p1.store.Lobby.kitStatsProfiles[p1.SelectedKit]

    if v3 == nil then
        v3 = {
            wins = 0,
            kills = 0
        }
    end

    local v4, v5 = useState(v3)
    local v6 = useMemo(function() -- line: 34
        -- upvalues: p1 (copy), v2 (ref), v4 (copy), KitContractUtils (copy)
        if not v2 then
            return nil
        end

        local tier = 1
        local n1 = 0
        local v7 = false

        while true do
            if v7 then
                n1 += 1
            else
                v7 = true
            end

            if n1 < #v2 then
                local v8 = KitContractUtils.getProgressBarPercentage(v2[n1 + 1].tier, p1.SelectedKit, v4)

                tier = v2[n1 + 1].tier

                if v8 < 1 then
                    break
                end

                continue
            end

            break
        end

        return tier
    end, {})

    useEffect(function() -- line: 60
        -- upvalues: p1 (copy), v5 (copy), DeviceUtil (copy), KnitClient (copy)
        if p1.store.Lobby.kitStatsProfiles[p1.SelectedKit] ~= nil or DeviceUtil.isHoarceKat() then
            return nil
        end

        KnitClient.Controllers.KitContractController:getKitStats(p1.SelectedKit):andThen(function(p3) -- line: 71
            -- upvalues: v5 (copy)
            if p3 then
                v5(p3)
            end
        end)
    end, {})

    local t1 = {}

    for v9, v10 in p1 do
        t1[v9] = v10
    end

    t1.SelectedKit = nil
    t1.store = nil

    local t2 = {}

    for v11, v12 in t1 do
        t2[v11] = v12
    end

    t2.Title = "CONTRACT"
    t2.Subtitle = "VIEW"

    t2.OnClick = function() -- line: 91
        -- upvalues: p1 (copy), Flamework (copy), BedwarsAppIds (copy)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.KIT_CONTRACT_APP, {
            SelectedKit = p1.SelectedKit
        })
    end

    local v13 = if v6 == nil then 1 else v6

    t2.Progress = KitContractUtils.getProgressBarPercentage(v13, p1.SelectedKit, v4)

    return src.createElement(KitDetailsButton, t2, {
        src.createElement("Frame", {
            Size = UDim2.fromScale(1, 0.7),
            Position = UDim2.fromScale(0, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundColor3 = Color3.fromRGB(87, 87, 87)
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(1, 0)
            }),
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            }),
            src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                TextScaled = true,
                TextStrokeTransparency = 0,
                TextTransparency = 0.25,
                ZIndex = 100,
                Size = UDim2.fromScale(1, 0.35),
                Position = UDim2.fromScale(0.5, 1),
                AnchorPoint = Vector2.new(0.5, 0.8),
                Text = "LV." .. tostring(v6),
                TextColor3 = ColorUtil.WHITE,
                TextStrokeColor3 = ColorUtil.BLACK,
                FontFace = Font.fromName("Roboto", Enum.FontWeight.ExtraBold),
                TextXAlignment = Enum.TextXAlignment.Center,
                TextYAlignment = Enum.TextYAlignment.Center
            }),
            src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(0.75, 0.75),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Image = BedwarsImageId.SCROLL_SOLID,
                ScaleType = Enum.ScaleType.Fit
            })
        })
    })
end

return {
    KitDetailsContractButton = src2.new(src)(v1)
}
