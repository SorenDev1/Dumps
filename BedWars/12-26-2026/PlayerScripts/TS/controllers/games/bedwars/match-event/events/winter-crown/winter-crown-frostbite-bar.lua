-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ProgressBar = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ProgressBar
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local WinterCrownFrostbite = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match-event", "winter-crown", "winter-crown-constants").WinterCrownFrostbite
local WinterCrownCharacterAttribute = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match-event", "winter-crown", "winter-crown-types").WinterCrownCharacterAttribute
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function readFrostbite(p1) -- line: 10
    -- upvalues: WinterCrownFrostbite (copy), WinterCrownCharacterAttribute (copy)
    local Attribute = p1:GetAttribute(WinterCrownCharacterAttribute.WINTER_CROWN_FROSTBITE)

    if type(Attribute) ~= "number" then
        return 0
    end

    return (math.clamp(Attribute, 0, WinterCrownFrostbite.MAX))
end

local function v1(p2, p3) -- line: 14
    -- upvalues: ProgressBar (copy), Maid (copy), src (copy), WinterCrownFrostbite (copy), WinterCrownCharacterAttribute (copy), Theme (copy)
    local useState, useEffect = p3.useState, p3.useEffect
    local tuning = p2.tuning
    local Attribute = p2.character:GetAttribute(WinterCrownCharacterAttribute.WINTER_CROWN_FROSTBITE)
    local v3, v4 = useState(if type(Attribute) == "number" then math.clamp(Attribute, 0, WinterCrownFrostbite.MAX) else 0)

    useEffect(function() -- line: 19
        -- upvalues: p2 (copy), v4 (copy), Maid (copy), WinterCrownFrostbite (copy), WinterCrownCharacterAttribute (copy)
        local v5 = Maid.new()

        v5:GiveTask(p2.character:GetAttributeChangedSignal(WinterCrownCharacterAttribute.WINTER_CROWN_FROSTBITE):Connect(function() -- line: 21
            -- upvalues: p2 (copy), v4 (copy), WinterCrownFrostbite (copy), WinterCrownCharacterAttribute (copy)
            local Attribute = p2.character:GetAttribute(WinterCrownCharacterAttribute.WINTER_CROWN_FROSTBITE)

            return v4(if type(Attribute) == "number" then math.clamp(Attribute, 0, WinterCrownFrostbite.MAX) else 0)
        end))

        local Attribute = p2.character:GetAttribute(WinterCrownCharacterAttribute.WINTER_CROWN_FROSTBITE)

        v4(if type(Attribute) == "number" then math.clamp(Attribute, 0, WinterCrownFrostbite.MAX) else 0)

        return function() -- line: 26
            -- upvalues: v5 (copy)
            v5:DoCleaning()
        end
    end, {})

    return src.createElement(ProgressBar, {
        AcceptZero = true,
        Size = Theme.actionBarProgressBarSize:Lerp(UDim2.fromScale(0, 0), tuning.SIZE_SHRINK),
        Progress = math.clamp(v3 / WinterCrownFrostbite.MAX, 0, 1),
        Pills = tuning.PILLS,
        DividerTransparency = tuning.DIVIDER_TRANSPARENCY,
        BarColor = tuning.MIN_COLOR,
        ChangingBarColor = {
            MinBarColor = tuning.MIN_COLOR,
            MaxBarColor = tuning.MAX_COLOR
        },
        BarGradient = ColorSequence.new(tuning.SHEEN_TOP_COLOR, tuning.SHEEN_BOTTOM_COLOR),
        BarBackgroundColor = tuning.BACKGROUND_COLOR,
        BarBackgroundTransparency = tuning.BACKGROUND_TRANSPARENCY
    })
end

return {
    WinterCrownFrostbiteBar = src2.new(src)(v1)
}
