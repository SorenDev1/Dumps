-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DarkBackground, DeviceUtil, SlideIn = out.ColorUtil, out.DarkBackground, out.DeviceUtil, out.SlideIn
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local LassoWarsUpgrades = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "lasso-wars", "lasso-wars-upgrade-meta").LassoWarsUpgrades
local LassoWarsUpgradeCard = RuntimeLib.import(script, script.Parent, "lasso-wars-upgrade-card").LassoWarsUpgradeCard

local function v2(p1, p2) -- line: 17
    -- upvalues: RuntimeLib (copy), Flamework (copy), ColorUtil (copy), DarkBackground (copy), DeviceUtil (copy), SlideIn (copy), v1 (copy), src (copy), Players (copy), BedwarsAppIds (copy), LassoWarsUpgrades (copy), LassoWarsUpgradeCard (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v3 = #v1.keys(LassoWarsUpgrades)
    local v4 = UDim2.new(1 / v3, 0, 1, 0)
    local v5 = DeviceUtil.isSmallScreen()

    useEffect(function() -- line: 24
        -- upvalues: RuntimeLib (copy), Flamework (copy), Players (copy), BedwarsAppIds (copy)
        local v6 = true
        local LocalPlayer = Players.LocalPlayer

        if LocalPlayer ~= nil then
            LocalPlayer = LocalPlayer.Character
        end

        if LocalPlayer then
            local Position = Players.LocalPlayer.Character:GetPrimaryPartCFrame().Position

            RuntimeLib.Promise.defer(function() -- line: 32
                -- upvalues: v6 (ref), Position (copy), Flamework (copy), Players (copy), BedwarsAppIds (copy)
                while true do
                    local v7 = task.wait(0.2)

                    if v7 ~= 0 and v7 == v7 then
                        v7 = v7 and v6
                    end

                    local Character, v8

                    if v7 == 0 then
                        v8 = true
                    elseif v7 == v7 and v7 then
                        Character = Players.LocalPlayer.Character

                        if Character ~= nil then
                            Character = Character:GetPrimaryPartCFrame().Position
                        end

                        v8 = false
                    else
                        v8 = true
                    end

                    if v8 then
                        break
                    end

                    if ((if Character == nil then Vector3.new() else Character) - Position).Magnitude > 6 then
                        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.LASSO_WARS_UPGRADE_SHOP_APP)
                    end
                end
            end)
        end

        return function() -- line: 56
            -- upvalues: v6 (ref)
            v6 = false
        end
    end, {})

    local t1 = {
        DisplayOrder = 20,
        ResetOnSpawn = false
    }
    local t2 = {
        src.createElement(DarkBackground, {
            BackgroundTransparency = 0.4,
            AppId = p1.AppId
        })
    }
    local v9 = #t2
    local t3 = {}
    local v10 = #t3
    local t4 = {
        BackgroundTransparency = 1,
        Modal = true,
        Size = if v5 then UDim2.fromScale(0.9, 0.7) else UDim2.fromScale(0.8, 0.5),
        Position = UDim2.fromScale(0.5, 0.45),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }
    local t5 = {}
    local _ = #t5
    local t6 = {
        BackgroundTransparency = 0,
        LayoutOrder = 1,
        BorderSizePixel = 0,
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = Color3.fromHex("#AC714A"),
        Size = UDim2.fromScale(1, 1)
    }
    local t7 = {
        src.createElement("UIStroke", {
            Thickness = 3,
            Color = Color3.fromHex("#3A160E")
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 10)
        })
    }
    local _ = #t7
    local t8 = {
        LayoutOrder = 1,
        BorderSizePixel = 0,
        BackgroundTransparency = 0,
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = Color3.fromHex("#C3976A"),
        Size = UDim2.fromScale(0.95, 0.88)
    }
    local t9 = {
        src.createElement("UIStroke", {
            Thickness = 3,
            Color = Color3.fromHex("#924A36")
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 10)
        }),
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            Text = "Lasso Upgrades",
            TextScaled = true,
            TextStrokeTransparency = 0.2,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.1),
            Size = UDim2.fromScale(1, 0.2),
            TextColor3 = ColorUtil.WHITE,
            Font = Enum.Font.SourceSansBold,
            TextXAlignment = Enum.TextXAlignment.Center,
            TextYAlignment = Enum.TextYAlignment.Center
        })
    }
    local _ = #t9
    local v11 = v1.keys(LassoWarsUpgrades)
    local t10 = {}
    local n1 = 0

    for v12, v13 in v11 do
        local _ = v12 - 1
        local v14 = LassoWarsUpgrades[v13]
        local v15 = src.createElement(LassoWarsUpgradeCard, {
            cardSize = v4,
            upgradeMeta = v14,
            upgradeType = v13,
            LayoutOrder = v14.layoutOrder
        })

        if v15 ~= nil then
            n1 += 1
            t10[n1] = v15
        end
    end

    local t11 = {
        LayoutOrder = 1,
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.58),
        Size = UDim2.fromScale(0.95, 0.7)
    }
    local t12 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    local v16 = #t12

    for v17, v18 in t10 do
        t12[v16 + v17] = v18
    end

    t9.UpgradeArea = src.createElement("Frame", t11, t12)
    t7.InnerBackground = src.createElement("Frame", t8, t9)
    t5.OuterBackground = src.createElement("Frame", t6, t7)
    t3[v10 + 1] = src.createElement("ImageButton", t4, t5)
    t2[v9 + 1] = src.createElement(SlideIn, {}, t3)

    return src.createFragment({
        LassoWarsUpgradeShopApp = src.createElement("ScreenGui", t1, t2)
    })
end

local v19 = src2.new(src)(v2)

return {
    LassoWarsUpgradeShopApp = src3.connect(function(_, p4) -- line: 184
        local t13 = {}

        for v20, v21 in p4 do
            t13[v20] = v21
        end

        return t13
    end)(v19)
}
