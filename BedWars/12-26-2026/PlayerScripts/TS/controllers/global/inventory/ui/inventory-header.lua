-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace

local function v1(p1) -- line: 6
    -- upvalues: src (copy), Workspace (copy)
    local t1 = {
        Text = p1.Title
    }
    local Height = p1.Height

    if Height == nil then
        Height = 0.03 * Workspace.CurrentCamera.ViewportSize.Y
    end

    t1.Size = UDim2.new(1, 0, 0, Height)
    t1.TextScaled = true
    t1.FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
    t1.BackgroundTransparency = 1
    t1.BorderSizePixel = 0
    t1.TextXAlignment = "Left"
    t1.TextColor3 = Color3.fromRGB(255, 255, 255)

    return src.createElement("TextLabel", t1)
end

return {
    InventoryHeader = src2.new(src)(v1)
}
