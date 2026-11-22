-- https://lua.expert

return {
    getArmorTrimEffect = function(p1, p2) -- getArmorTrimEffect | line: 10
        local condition = p1.condition

        if condition == "None" then
            return p1.effectType
        end

        if condition == "TrimColor" then
            if p2 == nil then
                return p1.default
            end

            return (p1.effectType(p2))
        end

        if condition == "Select" then
            return p1.default
        end
    end
}
