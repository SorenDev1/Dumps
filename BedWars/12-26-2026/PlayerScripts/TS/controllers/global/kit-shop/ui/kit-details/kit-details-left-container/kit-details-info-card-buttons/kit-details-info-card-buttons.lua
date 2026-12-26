-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, Empty = out.ColorUtil, out.DeviceUtil, out.Empty
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local ArmorTrimUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-util").ArmorTrimUtil
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local getBedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").getBedwarsKitMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local KitContractRewards = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "kit-contract", "kit-contract-rewards").KitContractRewards
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local KitDetailsArmorTrimButton = RuntimeLib.import(script, script.Parent, "buttons", "kit-details-armor-trim-button").KitDetailsArmorTrimButton
local KitDetailsContractButton = RuntimeLib.import(script, script.Parent, "buttons", "kit-details-contract-button").KitDetailsContractButton

local function v1(p1, p2) -- line: 20
    -- upvalues: Flamework (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), KnitClient (copy), src (copy), BedwarsAppIds (copy), ArmorTrimUtil (copy), BedwarsKit (copy), getBedwarsKitMeta (copy), BedwarsImageId (copy), KitContractRewards (copy), PlaceUtil (copy), KitDetailsArmorTrimButton (copy), KitDetailsContractButton (copy)
    local _, _, _ = p2.useState, p2.useMemo, p2.useEffect
    local v2

    if p1.SelectedBundle then
        v2 = false
    else
        local v3 = if DeviceUtil.isHoarceKat() then true else KnitClient.Controllers.UnlockController:isKitUnlocked(p1.SelectedKit or BedwarsKit.NONE) and PlaceUtil.isLobbyServer()

        if v3 then
            local BLACK_LISTED_ARMOR_TRIM_KITS = ArmorTrimUtil.BLACK_LISTED_ARMOR_TRIM_KITS
            local v4 = p1.SelectedKit or BedwarsKit.NONE

            v2 = table.find(BLACK_LISTED_ARMOR_TRIM_KITS, v4) == nil
        else
            v2 = v3
        end
    end

    local v5, v6

    if p1.SelectedKit == BedwarsKit.NONE then
        v5 = false
        v6 = false
    else
        v5 = not not getBedwarsKitMeta(p1.SelectedKit).lore

        local v7 = KitContractRewards[p1.SelectedKit] ~= nil

        if v7 then
            local v8 = KitContractRewards[p1.SelectedKit]

            if v8 ~= nil then
                v8 = v8.disabled
            end

            v7 = not v8
        end

        v6 = not not v7
    end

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

    local t3 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0.075, 0)
        })
    }
    local v13 = #t3
    local v14 = v2 and src.createElement(KitDetailsArmorTrimButton, {
        SelectedKit = p1.SelectedKit,
        store = p1.store,
        Size = UDim2.fromScale(0.325, 1)
    })

    if v14 then
        t3[v13 + 1] = v14
    end

    local v15 = #t3
    local v16 = v6 and src.createElement(KitDetailsContractButton, {
        SelectedKit = p1.SelectedKit,
        store = p1.store,
        Size = UDim2.fromScale(0.325, 1)
    })

    if v16 then
        t3[v15 + 1] = v16
    end

    local v17 = #t3

    v5 = v5 and src.createElement(Empty, {
        Size = UDim2.fromScale(0.2, 1)
    }, {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 3)
        }),
        src.createElement("TextButton", {
            Size = UDim2.fromScale(1, 0.5),
            BackgroundColor3 = Color3.fromRGB(45, 45, 45),
            Text = "",
            [src.Event.Activated] = function() -- line: 107
                -- upvalues: p1 (copy), Flamework (copy), BedwarsAppIds (copy)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.LORE, {
                    SelectedKit = p1.SelectedKit
                })
            end
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 4)
            }),
            src.createElement("Frame", {
                Size = UDim2.fromScale(1, 1),
                BackgroundColor3 = ColorUtil.WHITE
            }, {
                src.createElement("UIGradient", {
                    Rotation = -90,
                    Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 1),
                        NumberSequenceKeypoint.new(0.5, 1),
                        NumberSequenceKeypoint.new(1, 0.9)
                    })
                }),
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0, 4)
                })
            }),
            src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(0.8, 0.8),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Image = BedwarsImageId.SCROLL_SOLID,
                ScaleType = Enum.ScaleType.Fit
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                })
            })
        }),
        src.createElement(Empty, {
            Size = UDim2.fromScale(1, 0.1)
        })
    })

    if v5 then
        t3[v17 + 1] = v5
    end

    return src.createElement(Empty, t2, t3)
end

return {
    KitDetailsInfoCardButtons = src2.new(src)(v1)
}
