-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local SlideIn, AudioManager, UILayers = out.SlideIn, out.AudioManager, out.UILayers
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local FullScreenMenu = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "components", "full-screen-menu", "full-screen-menu").FullScreenMenu
local FullScreenMenuBackgroundPresets = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "components", "full-screen-menu", "full-screen-menu-background-presets").FullScreenMenuBackgroundPresets
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local KitContractCore = RuntimeLib.import(script, script.Parent, "kit-contract-core").KitContractCore

local function v1(p1, p2) -- line: 16
    -- upvalues: Flamework (copy), SlideIn (copy), AudioManager (copy), UILayers (copy), src (copy), FullScreenMenu (copy), FullScreenMenuBackgroundPresets (copy), BedwarsAppIds (copy), GameSound (copy), KitContractCore (copy)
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
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.KIT_CONTRACT_APP)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.KIT_DETAILS_APP, {
            SelectedKit = p1.SelectedKit
        })
    end

    local function v3() -- line: 31
        -- upvalues: Flamework (copy), UILayers (copy)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeLayer(UILayers.MAIN)
    end

    local t1 = {}
    local t2 = {}

    for v4, v5 in FullScreenMenuBackgroundPresets.GENERIC_BW_IMAGE_PRESET do
        t2[v4] = v5
    end

    t2.OnClick = v3
    t1.Background = t2
    t1.BackButton = {
        OnClick = v2
    }
    t1.ExitButton = {
        OnClick = v3
    }

    return src.createElement(FullScreenMenu, t1, {
        src.createElement(SlideIn, {}, {
            src.createElement("UIPadding", {
                PaddingTop = UDim.new(0.025, 0)
            }),
            KitContractCore = src.createElement(KitContractCore, {
                Size = UDim2.fromScale(1, 0.875),
                Position = UDim2.fromScale(0.5, 0),
                AnchorPoint = Vector2.new(0.5, 0),
                SelectedKit = p1.SelectedKit,
                store = p1.store
            })
        })
    })
end

local v6 = src2.new(src)(v1)

return {
    KitContractApp = src3.connect(function(p3, p4) -- line: 63
        local t5 = {
            store = p3
        }

        for v7, v8 in p4 do
            t5[v7] = v8
        end

        return t5
    end)(v6)
}
