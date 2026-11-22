-- https://lua.expert

local GetAsphaltAssetFromPath = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "asphalt-helpers").GetAsphaltAssetFromPath

return {
    getMapAsset = function(p1) -- getMapAsset | line: 4
        -- upvalues: GetAsphaltAssetFromPath (copy)
        return GetAsphaltAssetFromPath({ "maps", p1 })
    end
}
