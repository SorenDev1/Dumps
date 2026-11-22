-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Button, ColorUtil, DeviceUtil, StringUtil = out.Button, out.ColorUtil, out.DeviceUtil, out.StringUtil
local UIUtil = out.UIUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ToolEnchantButton = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "enchant", "enchant-meta").ToolEnchantButton
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil

local function v1(p1, p2) -- line: 15
    -- upvalues: Button (copy), ColorUtil (copy), DeviceUtil (copy), StringUtil (copy), UIUtil (copy), KnitClient (copy), src (copy), Players (copy), ToolEnchantButton (copy), InventoryUtil (copy)
    local useEffect = p2.useEffect
    local v2 = src.createRef()

    useEffect(function() -- line: 19
        -- upvalues: v2 (copy), DeviceUtil (copy), UIUtil (copy)
        if DeviceUtil.isGamepadControls() then
            UIUtil:selectGui((v2:getValue()))
        end
    end, {})

    local function v4(p3) -- line: 25
        -- upvalues: StringUtil (copy)
        local _ = string.split(p3, "_")
        local v5 = ""
        local n1 = 0
        local v6 = false

        while true do
            if v6 then
                n1 += 1
            else
                v6 = true
            end

            if not (n1 < #_) then
                break
            end

            local v7 = v5 .. StringUtil.capitalizeFirstLetter(_[n1 + 1])

            if n1 < #_ - 1 then
                v7 ..= " "
            end

            v5 = v7
        end

        return v5
    end

    local EnchantPriceModifier = Players.LocalPlayer:GetAttribute("EnchantPriceModifier")

    if EnchantPriceModifier == nil then
        EnchantPriceModifier = 1
    end

    local v9 = math.floor(ToolEnchantButton.price * EnchantPriceModifier)
    local v10 = "<b>" .. tostring(v9) .. " " .. v4(ToolEnchantButton.currency) .. (if v9 > 1 then "s" else "") .. "</b>"
    local v11 = if DeviceUtil.isHoarceKat() then true else InventoryUtil.hasEnough(Players.LocalPlayer, ToolEnchantButton.currency, v9)

    if not v11 then
        v10 = "<b>Requires " .. tostring(v9) .. " " .. v4(ToolEnchantButton.currency) .. (if v9 > 1 then "s" else "") .. "</b>"
    end

    local t1 = {
        [src.Ref] = v2,
        Size = UDim2.fromScale(1, 1),
        Text = v10,
        TextLabel = {
            ZIndex = 11
        },
        OnClick = function() -- OnClick | line: 74
            -- upvalues: v11 (copy), KnitClient (copy)
            task.spawn(function() -- line: 60
                -- upvalues: v11 (copy), KnitClient (copy)
                if not v11 then
                    return nil
                end

                KnitClient.Controllers.EnchantTableController:researchToolEnchant()
            end)
        end,
        BackgroundColor3 = if v11 then ToolEnchantButton.buttonColor else ColorUtil.darken(ToolEnchantButton.buttonColor, 0.2),
        hoverBrightness = 0.2,
        Selectable = true,
        LayoutOrder = 2,
        ZIndex = 10
    }
    local t2 = {}
    local v12 = #t2
    local v13 = v11 and src.createElement("UIGradient", {
        Rotation = 90,
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, ColorUtil.brighten(ToolEnchantButton.buttonColor, 0.9)),
            ColorSequenceKeypoint.new(1, ColorUtil.darken(ToolEnchantButton.buttonColor, 0.9))
        })
    })

    if v13 then
        t2[v12 + 1] = v13
    end

    t2[#t2 + 1] = src.createElement("UIStroke", {
        Thickness = 2,
        Color = ColorUtil.brighten(ToolEnchantButton.buttonColor, 0.1)
    })

    return src.createElement(Button, t1, t2)
end

return {
    ToolEnchantActionButton = src2.new(src)(v1)
}
