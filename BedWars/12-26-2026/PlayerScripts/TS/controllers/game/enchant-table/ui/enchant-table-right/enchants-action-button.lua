-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Button, ColorUtil, DeviceUtil, StringUtil = out.Button, out.ColorUtil, out.DeviceUtil, out.StringUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local EnchantButton = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "enchant", "enchant-meta").EnchantButton
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil

local function v1(_, p2) -- line: 14
    -- upvalues: Button (copy), ColorUtil (copy), DeviceUtil (copy), StringUtil (copy), KnitClient (copy), src (copy), Players (copy), EnchantButton (copy), InventoryUtil (copy)
    local _ = p2.useEffect
    local EnchantPriceModifier = Players.LocalPlayer:GetAttribute("EnchantPriceModifier")

    if EnchantPriceModifier == nil then
        EnchantPriceModifier = 1
    end

    local v3 = math.floor(EnchantButton.price * EnchantPriceModifier)
    local v4 = "<b>" .. tostring(v3) .. " " .. StringUtil.capitalizeFirstLetter(EnchantButton.currency) .. (if v3 > 1 then "s" else "") .. "</b>"
    local v5 = if DeviceUtil.isHoarceKat() then true else InventoryUtil.hasEnough(Players.LocalPlayer, EnchantButton.currency, v3)

    if not v5 then
        v4 = "<b>Requires " .. tostring(v3) .. " " .. StringUtil.capitalizeFirstLetter(EnchantButton.currency) .. (if v3 > 1 then "s" else "") .. "</b>"
    end

    local t1 = {
        hoverBrightness = 0.2,
        Selectable = true,
        LayoutOrder = 2,
        ZIndex = 10,
        GamepadShouldAutoSelect = true,
        Size = UDim2.fromScale(1, 1),
        Text = v4,
        TextLabel = {
            ZIndex = 11
        },
        OnClick = function() -- OnClick | line: 42
            -- upvalues: v5 (copy), KnitClient (copy)
            task.spawn(function() -- line: 29
                -- upvalues: v5 (copy), KnitClient (copy)
                if not v5 then
                    return nil
                end

                KnitClient.Controllers.EnchantTableController:researchEnchant()
            end)
        end,
        BackgroundColor3 = if v5 then EnchantButton.buttonColor else ColorUtil.darken(EnchantButton.buttonColor, 0.2)
    }
    local t2 = {}
    local v6 = #t2
    local v7 = v5 and src.createElement("UIGradient", {
        Rotation = 90,
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, ColorUtil.brighten(EnchantButton.buttonColor, 0.9)),
            ColorSequenceKeypoint.new(1, ColorUtil.darken(EnchantButton.buttonColor, 0.9))
        })
    })

    if v7 then
        t2[v6 + 1] = v7
    end

    t2[#t2 + 1] = src.createElement("UIStroke", {
        Thickness = 2,
        Color = ColorUtil.brighten(EnchantButton.buttonColor, 0.1)
    })

    return src.createElement(Button, t1, t2)
end

return {
    EnchantActionButton = src2.new(src)(v1)
}
