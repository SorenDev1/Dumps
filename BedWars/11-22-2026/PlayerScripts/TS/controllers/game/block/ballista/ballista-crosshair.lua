-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local BallistaCrosshair = src.Component:extend("BallistaCrosshair")

function BallistaCrosshair.init(_) -- line: 8
end

function BallistaCrosshair.render(_) -- line: 10
    -- upvalues: src (copy), BedwarsImageId (copy)
    return src.createFragment({
        BallistaCrosshair = src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            ImageTransparency = 0.2,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(0.08, 0.08),
            Image = BedwarsImageId.TURRET_CROSSHAIR
        }, { src.createElement("UIAspectRatioConstraint") })
    })
end

return {
    BallistaCrosshairWrapper = function() -- BallistaCrosshairWrapper | line: 25
        -- upvalues: src (copy), BallistaCrosshair (copy)
        return src.createElement("ScreenGui", {
            ResetOnSpawn = false,
            IgnoreGuiInset = true
        }, { src.createElement(BallistaCrosshair) })
    end,
    BallistaCrosshair = BallistaCrosshair
}
