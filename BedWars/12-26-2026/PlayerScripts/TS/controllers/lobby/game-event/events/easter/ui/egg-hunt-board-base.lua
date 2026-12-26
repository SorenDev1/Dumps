-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")

local function v1(p1, p2) -- line: 5
    -- upvalues: src (copy)
    local _ = p2.useState

    return src.createElement("SurfaceGui", {
        LightInfluence = 0.25,
        Brightness = 1.5,
        Face = Enum.NormalId.Front,
        SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
    }, { src.createElement(p1.uiHook, p1.hookProps) })
end

return {
    EggHuntBoardBase = src2.new(src)(v1)
}
