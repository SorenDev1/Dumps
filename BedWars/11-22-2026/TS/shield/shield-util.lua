-- https://lua.expert

local ShieldType = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "shield", "shield-type").ShieldType

return {
    getShieldColor = function(p1) -- getShieldColor | line: 4
        -- upvalues: ShieldType (copy)
        if p1 == ShieldType.TINKER_MACHINE then
            return ColorSequence.new(Color3.fromRGB(255, 112, 0), Color3.fromRGB(252, 153, 0))
        end

        if p1 == ShieldType.FINAL_STAND then
            return ColorSequence.new(Color3.fromRGB(255, 18, 0), Color3.fromRGB(252, 0, 0))
        end

        return ColorSequence.new(Color3.fromRGB(240, 240, 240), Color3.fromRGB(199, 199, 199))
    end
}
