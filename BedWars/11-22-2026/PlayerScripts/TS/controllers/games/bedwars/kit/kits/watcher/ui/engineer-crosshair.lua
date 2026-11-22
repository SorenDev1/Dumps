-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local EngineerCrosshair = src.Component:extend("EngineerCrosshair")

function EngineerCrosshair.init(_) -- line: 8
end

function EngineerCrosshair.render(_) -- line: 10
    -- upvalues: src (copy), BedwarsImageId (copy)
    return src.createElement("ImageLabel", {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(0.08, 0.08),
        Image = BedwarsImageId.TURRET_CROSSHAIR
    }, { src.createElement("UIAspectRatioConstraint") })
end

return {
    EngineerCrosshairWrapper = function() -- EngineerCrosshairWrapper | line: 22
        -- upvalues: src (copy), EngineerCrosshair (copy)
        return src.createElement("ScreenGui", {
            ResetOnSpawn = false,
            IgnoreGuiInset = true
        }, { src.createElement(EngineerCrosshair) })
    end,
    EngineerCrosshair = EngineerCrosshair
}
