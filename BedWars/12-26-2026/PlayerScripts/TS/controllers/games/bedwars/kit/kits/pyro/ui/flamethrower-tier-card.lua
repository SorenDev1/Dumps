-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, LineButton, LineFrame = out.ColorUtil, out.LineButton, out.LineFrame
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local getFlamethrowerUpgradeMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "pyro", "flamethrower-upgrade").getFlamethrowerUpgradeMeta
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default

local function v1(p1, p2) -- line: 14
    -- upvalues: ColorUtil (copy), LineButton (copy), LineFrame (copy), KnitClient (copy), src (copy), Players (copy), getFlamethrowerUpgradeMeta (copy), InventoryUtil (copy), default (copy)
    local _ = p2.useState
    local v2 = p1.UpgradeMap[p1.Upgrade]

    if v2 == nil then
        v2 = -1
    end

    local v3 = v2 + 1
    local v4 = getFlamethrowerUpgradeMeta(p1.Upgrade)
    local v5 = if v3 < #v4.tiers then v4.tiers[v3 + 1] else nil
    local v6 = v5

    if v5 then
        local LocalPlayer = Players.LocalPlayer
        local v7 = if v5 == nil then v5 else v5.currency
        local v8 = if v5 == nil then v5 else v5.price

        v6 = InventoryUtil.hasEnough(LocalPlayer, v7, v8)
    end

    local v9 = not not v6
    local v10 = not not (p1.Locked and v3 + 1 == 4)
    local createElement = src.createElement
    local t1 = {
        BackgroundTransparency = 1,
        Size = p1.Size,
        Position = p1.Position,
        AnchorPoint = p1.AnchorPoint
    }
    local v11 = src.createElement("UIListLayout", {
        FillDirection = "Vertical",
        HorizontalAlignment = "Center",
        SortOrder = "LayoutOrder"
    })
    local v12 = src.createElement("Frame", {
        BackgroundTransparency = 1,
        LayoutOrder = 0,
        Size = UDim2.fromScale(1, 0.18867924528301888)
    }, {
        src.createElement("TextLabel", {
            Font = "RobotoCondensed",
            RichText = true,
            TextScaled = true,
            TextXAlignment = "Left",
            TextYAlignment = "Bottom",
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.6, 0.9),
            Position = UDim2.fromScale(0, 0),
            Text = "<b>" .. v4.name .. ":</b>  Tier " .. tostring(v3),
            TextColor3 = ColorUtil.WHITE
        })
    })
    local createElement2 = src.createElement
    local t2 = {
        BackgroundTransparency = 0.5,
        BorderSizePixel = 0,
        LayoutOrder = 1,
        Size = UDim2.fromScale(1, 0.9270440251572327),
        BackgroundColor3 = ColorUtil.hexColor(0)
    }
    local createElement3 = src.createElement
    local t3 = {
        BorderWidthPixels = 2,
        BorderTransparency = 1,
        BorderColor3 = ColorUtil.WHITE,
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }
    local v13 = src.createElement("UIListLayout", {
        SortOrder = "LayoutOrder",
        FillDirection = "Vertical",
        HorizontalAlignment = "Center"
    })
    local v14 = src.createElement("Frame", {
        BackgroundTransparency = 1,
        LayoutOrder = 0,
        Size = UDim2.fromScale(1, 0.5)
    }, {
        src.createElement("TextLabel", {
            Font = "RobotoCondensed",
            TextXAlignment = "Center",
            TextYAlignment = "Center",
            TextScaled = true,
            BackgroundTransparency = 1,
            Text = if v5 then v5.name else "",
            Size = UDim2.fromScale(0.95, 0.45),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            TextColor3 = ColorUtil.WHITE
        })
    })
    local createElement6 = src.createElement
    local t6 = {
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        Size = UDim2.fromScale(1, 0.5)
    }
    local createElement7 = src.createElement
    local t7 = {
        Size = UDim2.fromScale(0.95, 0.8),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Color3 = ColorUtil.hexColor(16727624),
        Text = if not v5 then "MAXED" elseif v10 then "LOCKED" else tostring(v5.price) .. " " .. string.upper(v5.currency) .. (v5.price == 1 and "" or "S"),
        OnClick = function() -- OnClick | line: 126
            -- upvalues: p1 (copy), KnitClient (copy), default (copy)
            default.Client:Get("UpgradeFlamethrower"):CallServerAsync(p1.Upgrade):andThen(function(p3) -- line: 128
                -- upvalues: p1 (copy), KnitClient (copy)
                if p3 then
                    KnitClient.Controllers.FlamethrowerController:upgrade()
                    p1.SetUpgrades(p3)
                end
            end)
        end
    }

    if v9 then
        v9 = v5 ~= nil and not v10
    end

    t7.Enabled = v9

    return createElement("Frame", t1, {
        v11,
        v12,
        createElement2("Frame", t2, {
            createElement3(LineFrame, t3, {
                v13,
                v14,
                createElement6("Frame", t6, { createElement7(LineButton, t7) })
            })
        })
    })
end

return {
    FlamethrowerTierCard = src2.new(src)(v1)
}
