-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local ArmorTrimColorButton = RuntimeLib.import(script, script.Parent, "armor-trim-color-button").ArmorTrimColorButton
local ArmorTrimEffectButton = RuntimeLib.import(script, script.Parent, "armor-trim-effect-button").ArmorTrimEffectButton
local ArmorTrimPlayerViewportBase = RuntimeLib.import(script, script.Parent, "armor-trim-player-viewport-base").ArmorTrimPlayerViewportBase
local t1 = {}

t1.DEFAULT_ARMOR_TRIM_PLAYER_VIEWPORT_SELECTION = RuntimeLib.import(script, script.Parent, "armor-trim-player-viewport-base").DEFAULT_ARMOR_TRIM_PLAYER_VIEWPORT_SELECTION

local function v1(p1) -- line: 10
    -- upvalues: src (copy), ArmorTrimColorButton (copy), ArmorTrimEffectButton (copy), ArmorTrimPlayerViewportBase (copy)
    local t2 = {}

    for v2, v3 in p1 do
        t2[v2] = v3
    end

    t2.renderArmorTrimColorControl = function(p2) -- line: 15
        -- upvalues: src (copy), ArmorTrimColorButton (copy), ArmorTrimEffectButton (copy)
        return {
            src.createFragment({
                SwitchArmorTrimColorButton = src.createElement(ArmorTrimColorButton, {
                    BackgroundTransparency = 1,
                    Selectable = true,
                    Position = UDim2.new(1, -6, 0, 6),
                    AnchorPoint = Vector2.new(1, 0),
                    Size = UDim2.fromScale(0.23, 0.23),
                    SelectedKit = p2.selectedKit,
                    ArmorTrimType = p2.armorTrimType,
                    ArmorTrimEffectRank = p2.armorTrimEffectRank,
                    DefaultColor = p2.armorTrimColor,
                    OnColorSelected = p2.onColorSelected
                })
            }),
            src.createFragment({
                SwitchArmorTrimEffectButton = src.createElement(ArmorTrimEffectButton, {
                    BackgroundTransparency = 1,
                    Position = UDim2.new(1, -6, 1, -16),
                    AnchorPoint = Vector2.new(1, 1),
                    Size = UDim2.fromScale(0.23, 0.23),
                    SelectedKit = p2.selectedKit,
                    ArmorTrimType = p2.armorTrimType,
                    ArmorTrimEffectRank = p2.armorTrimEffectRank,
                    DefaultColor = p2.armorTrimColor
                })
            })
        }
    end

    return src.createElement(ArmorTrimPlayerViewportBase, t2)
end

t1.ArmorTrimPlayerViewport = src2.new(src)(v1)

return t1
