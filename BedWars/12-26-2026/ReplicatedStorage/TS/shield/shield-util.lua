-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local WINTER_CROWN_THEME_COLOR = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match-event", "winter-crown", "winter-crown-constants").WINTER_CROWN_THEME_COLOR
local ShieldType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shield", "shield-type").ShieldType

return {
    getShieldColor = function(p1) -- getShieldColor | line: 5
        -- upvalues: WINTER_CROWN_THEME_COLOR (copy), ShieldType (copy)
        if p1 == ShieldType.TINKER_MACHINE then
            return ColorSequence.new(Color3.fromRGB(255, 112, 0), Color3.fromRGB(252, 153, 0))
        end

        if p1 == ShieldType.FINAL_STAND then
            return ColorSequence.new(Color3.fromRGB(255, 18, 0), Color3.fromRGB(252, 0, 0))
        end

        if p1 == ShieldType.WINTER_CROWN or p1 == ShieldType.WINTER_CROWN_RESOLVE then
            return ColorSequence.new(WINTER_CROWN_THEME_COLOR)
        end

        return ColorSequence.new(Color3.fromRGB(240, 240, 240), Color3.fromRGB(199, 199, 199))
    end
}
