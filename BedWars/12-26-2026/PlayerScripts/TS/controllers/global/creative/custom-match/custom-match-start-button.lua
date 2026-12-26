-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedWarsAudioBuses = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "audio", "bedwars-audio-buses").BedWarsAudioBuses
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Button, ColorUtil, Empty, AudioManager = out.Button, out.ColorUtil, out.Empty, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 14
    -- upvalues: BedWarsAudioBuses (copy), Button (copy), ColorUtil (copy), Empty (copy), AudioManager (copy), src (copy), default (copy), GameSound (copy), Theme (copy)
    local v2, v3 = p2.useState(false)

    return src.createElement(Empty, {
        Size = UDim2.fromScale(1, 1),
        LayoutOrder = p1.LayoutOrder
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 4,
            DominantAxis = "Height"
        }),
        src.createElement(Button, {
            Text = "<b>START MATCH</b>",
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = if v2 then ColorUtil.brighten(Theme.Gray, 0.5) else Theme.backgroundSuccess,
            OnClick = function() -- OnClick | line: 29
                -- upvalues: v2 (copy), v3 (copy), BedWarsAudioBuses (copy), AudioManager (copy), default (copy), GameSound (copy), Theme (copy)
                if v2 then
                    AudioManager:playAudio(Theme.sound.uiDisabled, {
                        bus = BedWarsAudioBuses.MATCH_MUSIC
                    })
                else
                    v3(true)
                    AudioManager:playAudio(GameSound.UI_CLICK)
                    default.Client:GetNamespace("CustomMatches"):Get("StartGame"):CallServerAsync():andThen(function(_) -- line: 34
                    end)
                end
            end
        })
    })
end

return {
    CustomMatchStartButton = src2.new(src)(v1)
}
