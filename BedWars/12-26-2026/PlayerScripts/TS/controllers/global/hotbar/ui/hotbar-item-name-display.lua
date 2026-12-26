-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta

local function v1(p1) -- line: 6
    -- upvalues: RuntimeLib (copy), src (copy), getItemMeta (copy)
    local v2 = src.createRef()
    local hotbarSlot = p1.store.Inventory.observedInventory.hotbarSlot
    local item = p1.store.Inventory.observedInventory.hotbar[hotbarSlot + 1].item

    if item ~= nil then
        item = item.itemType
    end

    if item == nil then
        return src.createFragment()
    end

    local displayName = getItemMeta(item).displayName

    if item == nil then
        return src.createFragment()
    end

    task.delay(1.5, function() -- line: 21
        -- upvalues: v2 (copy), RuntimeLib (copy)
        RuntimeLib.try(function() -- line: 22
            -- upvalues: v2 (copy)
            v2:getValue().Text = ""
        end, function() -- line: 24
        end)
    end)

    return src.createFragment({
        src.createElement("TextLabel", {
            [src.Ref] = v2,
            Text = displayName,
            Size = UDim2.fromScale(0.37, 0.37),
            Position = UDim2.fromScale(0.5, -0.7),
            BackgroundTransparency = 100,
            BorderSizePixel = 0,
            TextColor3 = Color3.fromRGB(255, 255, 255),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextScaled = true,
            AnchorPoint = Vector2.new(0.5, 0.5)
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.1, 0)
            }),
            src.createElement("UIPadding", {
                PaddingTop = UDim.new(0.15, 0),
                PaddingBottom = UDim.new(0.15, 0)
            })
        })
    })
end

return {
    HotbarItemNameDisplay = src2.new(src)(v1)
}
