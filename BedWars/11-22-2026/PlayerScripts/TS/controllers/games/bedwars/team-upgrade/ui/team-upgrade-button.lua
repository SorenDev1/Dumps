-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Button, AudioManager = out.Button, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local isAtMaxTeamUpgradeTier = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "team-upgrade", "team-upgrade-meta").isAtMaxTeamUpgradeTier
local TeamUpgradeUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "team-upgrade", "team-upgrade-util").TeamUpgradeUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local TeamUpgradeTheme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "team-upgrade", "team-upgrade-theme").TeamUpgradeTheme

local function v1(p1, p2) -- line: 12
    -- upvalues: Button (copy), AudioManager (copy), src (copy), isAtMaxTeamUpgradeTier (copy), TeamUpgradeUtil (copy), GameSound (copy), TeamUpgradeTheme (copy)
    local _, _ = p2.useState, p2.useEffect
    local IsHomeBase = p1.IsHomeBase
    local v2, v3

    if isAtMaxTeamUpgradeTier(p1.CurrentTier, p1.TeamUpgrade) then
        v2 = true
        v3 = false
    else
        v2 = false
        v3 = TeamUpgradeUtil.hasEnoughForTeamUpgrade(p1.ObservedInventory, p1.TeamUpgrade, p1.CurrentTier + 1, IsHomeBase)
    end

    local t1 = {
        ZIndex = 60
    }
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v4, v5 in FrameProps do
            t1[v4] = v5
        end
    end

    local createElement = src.createElement
    local v6 = src.createElement("UIListLayout", {
        SortOrder = "LayoutOrder",
        VerticalAlignment = "Center",
        FillDirection = Enum.FillDirection.Horizontal,
        Padding = UDim.new(0.05, 0)
    })
    local v7 = if v2 then src.createElement(Button, {
        LayoutOrder = 1,
        BackgroundTransparency = 0.7,
        Text = "<b>MAX</b>",
        Selectable = true,
        ZIndex = 60,
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = TeamUpgradeTheme.disabled,
        TextLabel = {
            ZIndex = 61,
            TextTransparency = 0.7,
            Size = UDim2.fromScale(0.8, 0.55)
        },
        OnClick = function() -- OnClick | line: 90
            -- upvalues: AudioManager (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.UI_CLICK)
        end,
        CornerRadius = UDim.new(0.1, 0),
        GamepadShouldAutoSelect = p1.GamepadShouldAutoSelect
    })
        elseif v3 then src.createElement(Button, {
            LayoutOrder = 1,
            Text = "<b>UPGRADE</b>",
            Selectable = true,
            ZIndex = 60,
            Size = UDim2.fromScale(1, 1),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundColor3 = TeamUpgradeTheme.success,
            OnClick = function() -- OnClick | line: 48
                -- upvalues: p1 (copy)
                p1.Purchased()
            end,
            TextLabel = {
                ZIndex = 61,
                Size = UDim2.fromScale(0.8, 0.55)
            },
            CornerRadius = UDim.new(0.1, 0),
            GamepadShouldAutoSelect = p1.GamepadShouldAutoSelect
        })
        else src.createElement(Button, {
            LayoutOrder = 1,
            Text = "<b>NOT ENOUGH</b>",
            Selectable = true,
            ZIndex = 60,
            Size = UDim2.fromScale(1, 1),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundColor3 = TeamUpgradeTheme.error,
            OnClick = function() -- OnClick | line: 66
                -- upvalues: AudioManager (copy), GameSound (copy)
                AudioManager:playAudio(GameSound.UI_CLICK)
            end,
            TextLabel = {
                ZIndex = 61,
                Size = UDim2.fromScale(0.8, 0.55)
            },
            CornerRadius = UDim.new(0.1, 0),
            GamepadShouldAutoSelect = p1.GamepadShouldAutoSelect
        })

    return createElement("Frame", t1, {
        v6,
        v7
    })
end

return {
    TeamUpgradeButton = src2.new(src)(v1)
}
