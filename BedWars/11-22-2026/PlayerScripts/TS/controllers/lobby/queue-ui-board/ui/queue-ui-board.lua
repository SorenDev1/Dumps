-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")

local function v1(p1, p2) -- line: 5
    -- upvalues: src (copy)
    local _, _ = p2.useState, p2.useEffect
    local t1 = {
        StudsOffsetWorldSpace = Vector3.new(0, -3, -6.5),
        ResetOnSpawn = false,
        MaxDistance = 200,
        Adornee = p1.Adornee,
        Size = UDim2.fromScale(6, 3)
    }
    local t2 = {}
    local _ = #t2
    local t3 = {
        BorderSizePixel = 1,
        ClipsDescendants = true,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3.fromRGB(26, 26, 31)
    }
    local config = p1.config

    if config ~= nil then
        config = config.noBackground
    end

    t3.BackgroundTransparency = config and 1 or 0.3
    t2.Container = src.createElement("Frame", t3, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        }),
        src.createElement(p1.uiHook, p1.hookProps)
    })

    return src.createFragment({
        QueueUiBoard = src.createElement("BillboardGui", t1, t2)
    })
end

return {
    QueueUiBoard = src2.new(src)(v1)
}
