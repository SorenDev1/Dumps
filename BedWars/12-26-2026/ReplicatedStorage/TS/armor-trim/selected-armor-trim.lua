-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local ArmorTrimColorMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-color-meta").ArmorTrimColorMeta

return {
    migrateLegacySelectedArmorTrimColors = function(p1) -- migrateLegacySelectedArmorTrimColors | line: 10
        -- upvalues: v1 (copy), ArmorTrimColorMeta (copy)
        if p1 == nil then
            return false
        end

        local v2 = false

        for _, v3 in v1.entries(p1) do
            local v4 = v3[2]

            if v4 ~= nil then
                local color = v4.color

                if type(color) == "number" and ArmorTrimColorMeta[color] ~= nil then
                    local v5 = ArmorTrimColorMeta[color]

                    v2 = true
                    v4.color = {
                        r = v5.color.R,
                        g = v5.color.G,
                        b = v5.color.B
                    }
                end
            end
        end

        return v2
    end
}
