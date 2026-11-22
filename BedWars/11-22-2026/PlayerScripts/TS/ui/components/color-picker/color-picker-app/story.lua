-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local signal = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "signal")
local DEFAULT_ARMOR_TRIM_PLAYER_VIEWPORT_SELECTION = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "controllers", "global", "armor-trim", "ui", "armor-trim-player-viewport").DEFAULT_ARMOR_TRIM_PLAYER_VIEWPORT_SELECTION
local ArmorTrimPlayerViewportBase = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "controllers", "global", "armor-trim", "ui", "armor-trim-player-viewport-base").ArmorTrimPlayerViewportBase
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent, "rodux", "create-rodux-app").CreateRoduxApp
local ArmorTrimEffectRank = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-rank").ArmorTrimEffectRank
local ArmorTrimType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-type").ArmorTrimType
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local ColorPickerApp = RuntimeLib.import(script, script.Parent, "color-picker-app").ColorPickerApp

return function(p1) -- line: 14
    -- upvalues: Maid (copy), src (copy), signal (copy), DEFAULT_ARMOR_TRIM_PLAYER_VIEWPORT_SELECTION (copy), ArmorTrimPlayerViewportBase (copy), CreateRoduxApp (copy), ArmorTrimEffectRank (copy), ArmorTrimType (copy), BedwarsKit (copy), Theme (copy), ColorPickerApp (copy)
    local v1 = Maid.new()
    local v2 = signal.new()

    v1:GiveTask(v2)

    local v3 = CreateRoduxApp("ColorPickerApp", ColorPickerApp, {
        AppId = "ColorPickerApp"
    }, {
        Children = src.createFragment({
            ViewportCard = src.createElement(ArmorTrimPlayerViewportBase, {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ButtonMode = "ALWAYS_VISIBLE",
                ColorSignal = v2,
                SelectedKit = BedwarsKit.BARBARIAN,
                ArmorTrimType = ArmorTrimType.TRIM_2,
                ArmorTrimEffectRank = ArmorTrimEffectRank.T2,
                StartingSelection = {
                    armorSet = DEFAULT_ARMOR_TRIM_PLAYER_VIEWPORT_SELECTION.armorSet,
                    displayMode = DEFAULT_ARMOR_TRIM_PLAYER_VIEWPORT_SELECTION.displayMode
                },
                ViewportProps = {
                    BackgroundTransparency = 0.5,
                    BackgroundColor3 = Theme.backgroundPrimary
                }
            })
        }),
        OnSelect = function(_) -- OnSelect | line: 40
            print("Close")
        end,
        OnUpdateColor = function(p3) -- OnUpdateColor | line: 43
            -- upvalues: v2 (copy)
            v2:Fire(p3)
        end,
        OnClose = function() -- OnClose | line: 46
            -- upvalues: v1 (copy)
            v1:DoCleaning()
        end
    }, {
        Parent = p1
    })

    return function() -- line: 52
        -- upvalues: v3 (copy), src (copy)
        return src.unmount(v3)
    end
end
