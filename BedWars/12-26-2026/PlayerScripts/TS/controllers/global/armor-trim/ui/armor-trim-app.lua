-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, Empty, SlideIn, AudioManager = out.DeviceUtil, out.Empty, out.SlideIn, out.AudioManager
local UILayers = out.UILayers
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local FullScreenMenu = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "components", "full-screen-menu", "full-screen-menu").FullScreenMenu
local FullScreenMenuBackgroundPresets = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "components", "full-screen-menu", "full-screen-menu-background-presets").FullScreenMenuBackgroundPresets
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local ArmorTrimType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-type").ArmorTrimType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local ArmorTrimCore = RuntimeLib.import(script, script.Parent, "armor-trim-core").ArmorTrimCore
local ArmorTrimToolbar = RuntimeLib.import(script, script.Parent, "armor-trim-toolbar").ArmorTrimToolbar

local function v1(p1, p2) -- line: 20
    -- upvalues: Flamework (copy), DeviceUtil (copy), Empty (copy), SlideIn (copy), AudioManager (copy), UILayers (copy), src (copy), FullScreenMenu (copy), FullScreenMenuBackgroundPresets (copy), BedwarsAppIds (copy), ArmorTrimType (copy), GameSound (copy), ArmorTrimCore (copy), ArmorTrimToolbar (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(false)

    useEffect(function() -- line: 24
        -- upvalues: AudioManager (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.UI_OPEN_2)

        return function() -- line: 26
            -- upvalues: AudioManager (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.UI_CLOSE_2)
        end
    end, {})

    local function v4() -- line: 30
        -- upvalues: v2 (copy), v3 (copy)
        v3(not v2)
    end

    local function v5() -- line: 33
        -- upvalues: Flamework (copy), UILayers (copy)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeLayer(UILayers.MAIN)
    end

    local function v6() -- line: 36
        -- upvalues: p1 (copy), Flamework (copy), BedwarsAppIds (copy)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.KIT_DETAILS_APP, {
            SelectedKit = p1.SelectedKit
        })
    end

    local t1 = {}
    local t2 = {}

    for v7, v8 in FullScreenMenuBackgroundPresets.GENERIC_BW_IMAGE_PRESET do
        t2[v7] = v8
    end

    t1.Background = t2
    t1.ContainerSize = UDim2.fromScale(1, 1)
    t1.DisableScaleComponent = true
    t1.ExitButton = {
        OnClick = v5
    }
    t1.BackButton = {
        OnClick = v6
    }

    return src.createElement(FullScreenMenu, t1, {
        src.createElement(SlideIn, {}, {
            src.createElement("UIPadding", {
                PaddingTop = UDim.new(DeviceUtil.isSmallScreen() and 0.1 or 0.02, 0),
                PaddingBottom = UDim.new(0.11, 0)
            }),
            src.createElement(Empty, {
                Size = UDim2.fromScale(1, 1)
            }, {
                src.createElement("Frame", {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Size = UDim2.fromScale(1, 1)
                }, {
                    src.createElement("UIListLayout", {
                        FillDirection = Enum.FillDirection.Vertical
                    }),
                    src.createElement(ArmorTrimToolbar, {
                        SelectedKit = p1.SelectedKit,
                        Size = UDim2.fromScale(1, 0.09),
                        OnViewAll = v4,
                        ViewAll = v2
                    }),
                    src.createElement(ArmorTrimCore, {
                        store = p1.store,
                        SelectedKit = p1.SelectedKit,
                        ArmorTrimType = ArmorTrimType.TRIM_1,
                        ViewAll = v2
                    })
                })
            })
        })
    })
end

local v9 = src2.new(src)(v1)

return {
    ArmorTrimApp = src3.connect(function(p3, p4) -- line: 90
        local t5 = {
            store = p3
        }

        for v10, v11 in p4 do
            t5[v10] = v11
        end

        return t5
    end)(v9)
}
