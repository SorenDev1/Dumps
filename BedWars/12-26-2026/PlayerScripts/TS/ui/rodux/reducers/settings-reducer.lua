-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "settings", "settings-util").makeStarterSettings()

return {
    SettingsReducer = function(p1, p2) -- SettingsReducer | line: 6
        -- upvalues: v1 (copy), v2 (copy)
        local v3 = if p1 == nil then v2 else p1

        if p2.type == "SettingsUpdateAll" then
            return v1.deepCopy(p2.settings)
        end

        if p2.type ~= "SettingsUpdateSome" then
            return v3
        end

        local v4 = v1.deepCopy(v3)

        for _, v5 in v1.keys(p2.settings) do
            v4[v5] = p2.settings[v5]
        end

        return v4
    end
}
