-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "kit", "oasis", "oasis-constants")
local OasisTargetIndicator, OasisVesselMode = v1.OasisTargetIndicator, v1.OasisVesselMode

local function v2(p1, p2) -- line: 8
    -- upvalues: src (copy), OasisTargetIndicator (copy), OasisVesselMode (copy)
    local _ = p2.useState

    return src.createFragment({
        OasisModeIndicator = src.createElement("Frame", {
            BackgroundTransparency = 0.5,
            Size = UDim2.fromScale(0.15, 1),
            BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 8)
            }),
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 3.667
            }),
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                HorizontalAlignment = "Center",
                VerticalAlignment = "Center",
                SortOrder = "LayoutOrder"
            }),
            src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.fromScale(1, 1),
                Image = OasisTargetIndicator[p1.mode].Icon
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                })
            }),
            src.createElement("TextLabel", {
                Font = "RobotoCondensed",
                RichText = true,
                TextScaled = true,
                TextXAlignment = "Left",
                TextYAlignment = "Center",
                BackgroundTransparency = 1,
                LayoutOrder = 2,
                Size = UDim2.fromScale(1, 1),
                Text = "<b>" .. (p1.mode == OasisVesselMode.HEAL and "HEAL" or "BUFF") .. "</b>",
                TextColor3 = Color3.fromRGB(255, 255, 255)
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1.3
                })
            })
        })
    })
end

return {
    OasisVesselModeUi = src2.new(src)(v2)
}
