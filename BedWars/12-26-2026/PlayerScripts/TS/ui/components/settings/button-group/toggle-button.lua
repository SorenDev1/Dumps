-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, AudioManager = out.ColorUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 11
    -- upvalues: Flamework (copy), ColorUtil (copy), AudioManager (copy), src (copy), GameSound (copy), Theme (copy)
    local _ = p2.useState
    local t1 = {
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0, 0),
        Position = UDim2.fromScale(0.5, 0),
        Size = UDim2.fromScale(0.5, 1),
        BackgroundColor3 = if p1.disabled then Theme.backgroundTertiary elseif p1.Active then p1.ActiveColor or Theme.backgroundSuccess else Theme.backgroundTertiary
    }
    local FrameProps = p1.FrameProps

    t1.BackgroundTransparency = if FrameProps ~= nil then FrameProps.BackgroundTransparency else FrameProps
    t1.TextColor3 = ColorUtil.WHITE
    t1.TextTransparency = p1.disabled and 0.5 or 0
    t1.Font = "Roboto"
    t1.Text = if p1.Active then "<b>" .. p1.Text .. "</b>" else p1.Text
    t1.TextXAlignment = "Center"
    t1.TextScaled = true
    t1.RichText = true
    t1.AutoButtonColor = not p1.disabled

    t1[src.Event.Activated] = function() -- line: 33
        -- upvalues: p1 (copy), Flamework (copy), AudioManager (copy), GameSound (copy)
        if p1.disabled then
            AudioManager:playAudio(GameSound.UI_ERROR)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                message = "This setting is disabled. Check setting description for more info"
            })

            return nil
        end

        AudioManager:playAudio(GameSound.UI_CLICK)

        local SetValue = p1.SetValue

        if SetValue ~= nil then
            SetValue(p1.Value)
        end
    end

    local FrameProps2 = p1.FrameProps

    if FrameProps2 then
        for v2, v3 in FrameProps2 do
            t1[v2] = v3
        end
    end

    return src.createFragment({
        ["ToggleButton_" .. p1.Value] = src.createElement("TextButton", t1, {
            src.createElement("UIPadding", {
                PaddingTop = UDim.new(0.15, 0),
                PaddingBottom = UDim.new(0.15, 0),
                PaddingLeft = UDim.new(0.1, 0),
                PaddingRight = UDim.new(0.1, 0)
            }),
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 18
            })
        })
    })
end

return {
    ToggleButton = src2.new(src)(v1)
}
