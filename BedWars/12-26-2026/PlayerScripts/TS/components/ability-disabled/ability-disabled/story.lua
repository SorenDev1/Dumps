-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AbilityDisabled = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AbilityDisabled
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")

return function(p1) -- line: 5
    -- upvalues: AbilityDisabled (copy), src (copy)
    local v1 = src.mount(src.createElement(AbilityDisabled), p1)

    return function() -- line: 7
        -- upvalues: v1 (copy), src (copy)
        src.unmount(v1)
    end
end
