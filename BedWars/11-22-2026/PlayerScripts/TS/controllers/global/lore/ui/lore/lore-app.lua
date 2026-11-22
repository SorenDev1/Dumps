-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DarkBackground, DeviceUtil, SlideIn, AudioManager = out.DarkBackground, out.DeviceUtil, out.SlideIn, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local LoreReader = RuntimeLib.import(script, script.Parent, "reader", "lore-reader").LoreReader
local LoreReaderToolbar = RuntimeLib.import(script, script.Parent, "toolbar", "lore-toolbar").LoreReaderToolbar

local function v1(p1, p2) -- line: 16
    -- upvalues: Flamework (copy), DarkBackground (copy), DeviceUtil (copy), SlideIn (copy), AudioManager (copy), src (copy), BedwarsAppIds (copy), GameSound (copy), LoreReader (copy), LoreReaderToolbar (copy)
    local _ = p2.useState

    p2.useEffect(function() -- line: 19
        -- upvalues: AudioManager (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.UI_OPEN_2)

        return function() -- line: 21
            -- upvalues: AudioManager (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.UI_CLOSE_2)
        end
    end, {})

    local function v2() -- line: 25
        -- upvalues: p1 (copy), Flamework (copy), BedwarsAppIds (copy)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.KIT_DETAILS_APP, {
            SelectedKit = p1.SelectedKit
        })
    end

    return src.createElement("ScreenGui", {
        DisplayOrder = 20,
        IgnoreGuiInset = DeviceUtil.isSmallScreen()
    }, {
        src.createElement(DarkBackground, {
            AppId = p1.AppId,
            ImageButtonProps = {
                ZIndex = -99
            },
            OnClick = function() -- OnClick | line: 39
                -- upvalues: p1 (copy), Flamework (copy), BedwarsAppIds (copy)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.KIT_DETAILS_APP, {
                    SelectedKit = p1.SelectedKit
                })

                return false
            end
        }),
        src.createElement(SlideIn, {}, {
            src.createElement("ImageButton", {
                BackgroundTransparency = 1,
                Modal = true,
                Size = UDim2.fromScale(DeviceUtil.isSmallScreen() and 0.85 or 0.75, DeviceUtil.isSmallScreen() and 0.85 or 0.75),
                Position = UDim2.fromScale(0.5, DeviceUtil.isSmallScreen() and 0.02 or 0.1),
                AnchorPoint = Vector2.new(0.5, 0)
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1.6386036960985626
                }),
                src.createElement("UIListLayout", {
                    FillDirection = Enum.FillDirection.Vertical
                }),
                src.createElement(LoreReaderToolbar, {
                    Size = UDim2.fromScale(1, 0.09),
                    OnBack = v2
                }),
                src.createElement(LoreReader, {
                    SelectedKit = p1.SelectedKit,
                    Size = UDim2.fromScale(1, 0.91)
                })
            })
        })
    })
end

local v4 = src2.new(src)(v1)

return {
    LoreApp = src3.connect(function(p3, p4) -- line: 71
        local t5 = {
            store = p3
        }

        for v5, v6 in p4 do
            t5[v5] = v6
        end

        return t5
    end)(v4)
}
