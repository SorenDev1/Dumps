-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, TooltipContainer = out.AutoSizedText, out.TooltipContainer
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemToolTip = src.PureComponent:extend("ItemToolTip")

function ItemToolTip.init(_, _) -- line: 11
end

function ItemToolTip.render(p3) -- line: 13
    -- upvalues: AutoSizedText (copy), TooltipContainer (copy), src (copy), getItemMeta (copy)
    local item = p3.props.item

    if item == nil then
        return nil
    end

    local v1 = getItemMeta(item)
    local v2 = (if v1 == nil then v1 else v1.description) ~= nil and src.createElement(AutoSizedText, {
        TextSize = 14,
        Text = v1.description,
        Font = Enum.Font.SourceSansSemibold,
        Limits = Vector2.new(300, 500)
    })
    local t1 = {
        src.createElement(AutoSizedText, {
            TextSize = 16,
            Text = v1.displayName,
            Font = Enum.Font.SourceSansBold,
            Limits = Vector2.new(300, 60)
        })
    }
    local v3 = #t1

    if v2 then
        t1[v3 + 1] = v2
    end

    local v4 = #t1
    local v5 = p3.props.showTechnicalName and src.createElement(AutoSizedText, {
        TextSize = 12,
        TextTransparency = 0.3,
        Text = item,
        Font = Enum.Font.SourceSansSemibold,
        Limits = Vector2.new(300, 500)
    })

    if v5 then
        t1[v4 + 1] = v5
    end

    return src.createElement(TooltipContainer, {}, t1)
end

return {
    ItemToolTip = ItemToolTip
}
