-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local ProductionConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "_config", "production-config").ProductionConfig
local StudioConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "_config", "studio-config-override").StudioConfig

return {
    getConfig = function(p1) -- getConfig | line: 6
        -- upvalues: RunService (copy), ProductionConfig (copy), StudioConfig (copy)
        local v1 = ProductionConfig[p1]
        local v2 = RunService:IsStudio()
        local v3, v4

        if v2 then
            v3 = StudioConfig[p1]
            v4 = v3 == nil
        end

        if not v2 or v4 then
            return v1
        end

        return v3
    end
}
