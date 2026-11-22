-- https://lua.expert

local BlockEngine = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local t1 = {
    OVERRIDE_VALUE_NAME = "BlockEngineCharacter"
}

local function getOverride(p1) -- line: 17
    local BlockEngineCharacter = p1:FindFirstChild("BlockEngineCharacter")

    if not (if BlockEngineCharacter == nil then BlockEngineCharacter else BlockEngineCharacter:IsA("ObjectValue")) then
        return nil
    end

    local Value = BlockEngineCharacter.Value

    return if (if Value == nil then Value else Value:IsA("Model")) and Value.Parent then Value else nil
end

t1.getOverride = getOverride

function t1.getActingCharacter(p2) -- line: 42
    -- upvalues: getOverride (copy)
    return getOverride(p2) or p2.Character
end

function t1.setup() -- line: 47
    -- upvalues: BlockEngine (copy), getOverride (copy)
    BlockEngine:setCharacterResolver(function(p3) -- line: 48
        -- upvalues: getOverride (copy)
        return getOverride(p3) or p3.Character
    end)
end

return {
    BlockEngineCharacter = t1
}
