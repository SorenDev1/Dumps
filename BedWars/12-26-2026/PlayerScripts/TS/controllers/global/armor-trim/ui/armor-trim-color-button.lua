-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, Button, ColorUtil, TooltipContainer = out.AutoSizedText, out.Button, out.ColorUtil, out.TooltipContainer
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local signal = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "signal")
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local v1 = RuntimeLib.import(script, script.Parent, "armor-trim-player-viewport-base")
local ArmorTrimPlayerViewportBase, DEFAULT_ARMOR_TRIM_PLAYER_VIEWPORT_SELECTION = v1.ArmorTrimPlayerViewportBase, v1.DEFAULT_ARMOR_TRIM_PLAYER_VIEWPORT_SELECTION

local function v2(p1) -- line: 19
    -- upvalues: Flamework (copy), AutoSizedText (copy), Button (copy), ColorUtil (copy), TooltipContainer (copy), Maid (copy), src (copy), signal (copy), BedwarsAppIds (copy), BedwarsImageId (copy), Theme (copy), ArmorTrimPlayerViewportBase (copy), DEFAULT_ARMOR_TRIM_PLAYER_VIEWPORT_SELECTION (copy)
    local t1 = {}

    for v3, v4 in p1 do
        t1[v3] = v4
    end

    t1.OnColorSelected = nil
    t1.DefaultColor = nil
    t1.SelectedKit = nil
    t1.ArmorTrimType = nil
    t1.ArmorTrimEffectRank = nil

    local t2 = {
        OnClick = function() -- OnClick | line: 31
            -- upvalues: p1 (copy), Flamework (copy), Maid (copy), src (copy), signal (copy), BedwarsAppIds (copy), Theme (copy), ArmorTrimPlayerViewportBase (copy), DEFAULT_ARMOR_TRIM_PLAYER_VIEWPORT_SELECTION (copy)
            local v5 = Maid.new()
            local v6 = signal.new()

            v5:GiveTask(v6)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.COLOR_PICKER_APP, {
                Children = src.createFragment({
                    ViewportCard = src.createElement(ArmorTrimPlayerViewportBase, {
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        ButtonMode = "ALWAYS_VISIBLE",
                        ColorSignal = v6,
                        SelectedKit = p1.SelectedKit,
                        ArmorTrimType = p1.ArmorTrimType,
                        ArmorTrimEffectRank = p1.ArmorTrimEffectRank,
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
                Color = p1.DefaultColor,
                OnSelect = function(p2) -- OnSelect | line: 56
                    -- upvalues: v5 (copy), p1 (copy), Flamework (copy), BedwarsAppIds (copy)
                    local OnColorSelected = p1.OnColorSelected

                    if OnColorSelected ~= nil then
                        OnColorSelected(p2)
                    end

                    v5:DoCleaning()
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.COLOR_PICKER_APP)
                end,
                OnUpdateColor = function(p3) -- OnUpdateColor | line: 64
                    -- upvalues: v6 (copy)
                    v6:Fire(p3)
                end,
                OnClose = function() -- OnClose | line: 67
                    -- upvalues: v5 (copy), Flamework (copy), BedwarsAppIds (copy)
                    v5:DoCleaning()
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.COLOR_PICKER_APP)
                end
            })
        end
    }

    for v8, v9 in t1 do
        t2[v8] = v9
    end

    return src.createElement(Button, t2, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        }),
        src.createElement("Frame", {
            BackgroundTransparency = 0.75,
            ZIndex = 3,
            BackgroundColor3 = ColorUtil.BLACK,
            Size = UDim2.fromScale(1, 1),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5)
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.22, 0)
            }),
            src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ZIndex = 3,
                Image = BedwarsImageId.PALETTE_SOLID,
                ImageColor3 = p1.DefaultColor,
                Size = UDim2.fromScale(0.65, 0.65),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                ScaleType = Enum.ScaleType.Fit,
                SizeConstraint = Enum.SizeConstraint.RelativeYY
            })
        }),
        src.createElement(TooltipContainer, {}, {
            src.createElement(AutoSizedText, {
                Text = "Switch Color",
                TextSize = 16,
                Font = Enum.Font.SourceSansBold,
                Limits = Vector2.new(300, 60)
            })
        })
    })
end

return {
    ArmorTrimColorButton = src2.new(src)(v2)
}
