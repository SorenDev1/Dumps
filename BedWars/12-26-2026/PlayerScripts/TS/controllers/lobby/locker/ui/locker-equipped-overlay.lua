-- https://lua.expert

local src = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local v1 = Color3.fromRGB(255, 222, 64)

return {
    LockerEquippedOverlay = function() -- LockerEquippedOverlay | line: 5
        -- upvalues: src (copy), v1 (copy)
        return src.createFragment({
            EquippedHighlight = src.createElement("Frame", {
                BackgroundTransparency = 0.8,
                BorderSizePixel = 0,
                ZIndex = 1,
                Interactable = false,
                Size = UDim2.fromScale(1, 1),
                BackgroundColor3 = v1
            }, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0, 5)
                }),
                src.createElement("UIStroke", {
                    Thickness = 2,
                    ZIndex = 4,
                    Color = v1,
                    BorderStrokePosition = Enum.BorderStrokePosition.Inner
                })
            })
        })
    end
}
