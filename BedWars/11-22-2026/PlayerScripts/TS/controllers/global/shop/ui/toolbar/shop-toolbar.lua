-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil = out.ColorUtil, out.DeviceUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local TaxTheme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shop", "shop-tax-util").TaxTheme
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local VoidWorldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "world", "void", "void-world-util").VoidWorldUtil
local ShopToolbar = src.Component:extend("ShopToolbar")

function ShopToolbar.init(_) -- line: 15
end

function ShopToolbar.render(p2) -- line: 17
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), KnitClient (copy), src (copy), ItemType (copy), TaxTheme (copy), Theme (copy), VoidWorldUtil (copy)
    local ObservedInventory = p2.props.ObservedInventory

    if ObservedInventory ~= nil then
        ObservedInventory = ObservedInventory.inventory
    end

    local n1 = 0
    local n2 = 0
    local n3 = 0
    local n4 = 0
    local n5 = 0

    if ObservedInventory ~= nil then
        local items = ObservedInventory.items

        local function v1(p3) -- line: 31
            -- upvalues: n1 (ref), n2 (ref), n3 (ref), n4 (ref), n5 (ref), ItemType (copy)
            if p3.itemType == ItemType.IRON then
                local v2 = n1

                n1 = v2 + p3.amount
            elseif p3.itemType == ItemType.DIAMOND then
                local v3 = n2

                n2 = v3 + p3.amount
            elseif p3.itemType == ItemType.EMERALD then
                local v4 = n3

                n3 = v4 + p3.amount
            elseif p3.itemType == ItemType.VOID_CRYSTAL then
                local v5 = n4

                n4 = v5 + p3.amount
            elseif p3.itemType == ItemType.GOLD then
                local v6 = n5

                n5 = v6 + p3.amount
            end
        end

        for v7, v8 in items do
            v1(v8, v7 - 1, items)
        end
    end

    if p2.props.IsHomeBase then
        local ObservedInventory = p2.props.ObservedInventory

        if ObservedInventory ~= nil then
            ObservedInventory = ObservedInventory.observedChest

            if ObservedInventory ~= nil then
                ObservedInventory = ObservedInventory.items

                if ObservedInventory ~= nil then
                    local function v9(p4) -- line: 56
                        -- upvalues: ItemType (copy)
                        if p4 == "empty" then
                            return false
                        end

                        return p4.itemType == ItemType.DIAMOND
                    end

                    local v10

                    for v11, v12 in ObservedInventory do
                        local _ = v11 - 1

                        if (v12 ~= "empty" and v12.itemType == ItemType.DIAMOND) == true then
                            v10 = v12
                            break
                        end

                        v10 = nil
                    end

                    ObservedInventory = v10
                end
            end
        end

        if ObservedInventory ~= nil then
            ObservedInventory = ObservedInventory.amount
        end

        if ObservedInventory == nil then
            ObservedInventory = 0
        end

        n2 += ObservedInventory
    end

    local v14 = "    <font color=\"#FF55FF\">" .. tostring(n4) .. " Void Crystal</font>"

    if not VoidWorldUtil.VOID_ENABLED then
        v14 = ""
    end

    local v17 = "    <font color=\"" .. ColorUtil.richTextColor(Theme.mcGold) .. "\">" .. tostring(n5) .. " Gold</font>"

    if n5 < 1 then
        v17 = ""
    end

    local v23 = "<b>" .. tostring(n1) .. " Iron    <font color=\"#55FFFF\">" .. tostring(n2) .. " Diamond</font>    <font color=\"#55FF99\">" .. tostring(n3) .. " Emerald</font>" .. v17 .. v14 .. "</b>"
    local v24 = src.createRef()
    local v25 = not DeviceUtil.isHoarceKat() and KnitClient.Controllers.ShopTaxController:isTaxed()
    local t1 = {
        BorderSizePixel = 0,
        Size = p2.props.Size,
        BackgroundColor3 = ColorUtil.hexColor(3092550)
    }
    local t2 = {
        src.createElement("TextLabel", {
            Text = "Item Shop",
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            TextScaled = true,
            TextXAlignment = "Left",
            Size = UDim2.fromScale(0.3, 0.5),
            Position = UDim2.fromScale(0.03, 0.5),
            AnchorPoint = Vector2.new(0, 0.5),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextColor3 = Color3.fromRGB(255, 255, 255)
        })
    }
    local v26 = #t2

    v25 = v25 and src.createFragment({
        TaxWarningIcon = src.createElement("ImageLabel", {
            [src.Ref] = v24,
            Image = TaxTheme.WarningImage,
            Size = UDim2.fromScale(0.05, 0.8),
            Position = UDim2.fromScale(0.5, 0.45),
            AnchorPoint = Vector2.new(0.5, 0.45),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ScaleType = Enum.ScaleType.Fit,
            ImageTransparency = 0,
            [src.Event.MouseEnter] = function(p5) -- line: 144
                local TaxWarningMsg = p5:FindFirstChild("TaxWarningMsg")

                if TaxWarningMsg then
                    TaxWarningMsg.Visible = true
                end
            end,
            [src.Event.MouseLeave] = function(p6) -- line: 150
                local TaxWarningMsg = p6:FindFirstChild("TaxWarningMsg")

                if TaxWarningMsg then
                    TaxWarningMsg.Visible = false
                end
            end
        }, {
            TaxWarningMsg = src.createElement("Frame", {
                BackgroundTransparency = 0,
                BorderSizePixel = 0,
                ZIndex = 2,
                BackgroundColor3 = Theme.backgroundSecondary,
                Size = UDim2.fromScale(4, 1.6),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 1.8)
            }, {
                src.createElement("UIStroke", {
                    Thickness = 2,
                    Color = ColorUtil.hexColor(3092550)
                }),
                src.createElement("TextLabel", {
                    Text = "<b>Early Game Tax:</b> You were given too much iron.",
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Font = "Roboto",
                    TextScaled = true,
                    TextWrapped = true,
                    RichText = true,
                    TextXAlignment = "Center",
                    TextYAlignment = "Center",
                    ZIndex = 3,
                    TextColor3 = Color3.fromRGB(255, 255, 255),
                    Size = UDim2.fromScale(1, 1)
                })
            })
        })
    })

    if v25 then
        t2[v26 + 1] = v25
    end

    t2[#t2 + 1] = src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Font = "Roboto",
        TextScaled = true,
        RichText = true,
        TextXAlignment = "Right",
        Text = v23,
        Size = UDim2.fromScale(0.97, 0.45),
        Position = UDim2.fromScale(0.98, 0.5),
        AnchorPoint = Vector2.new(1, 0.5),
        TextColor3 = Color3.fromRGB(255, 255, 255)
    })

    return src.createElement("Frame", t1, t2)
end

return {
    ShopToolbar = ShopToolbar
}
