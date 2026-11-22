-- https://lua.expert

local v1 = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "string-utils")
local t2 = {
    "skull-island"
}
local t1 = {
    MAPS = t2
}

t1.isValidMap = function(p1) -- line: 9
    -- upvalues: v1 (copy), t2 (copy)
    local v2 = false

    for v3, v4 in t2 do
        local _ = v3 - 1

        if v1.includes(string.lower(p1), string.lower(v4)) then
            v2 = true
            break
        end
    end

    return v2
end

t1.BarrelPromptMaxDistance = 6

return {
    PirateMap = t1
}
