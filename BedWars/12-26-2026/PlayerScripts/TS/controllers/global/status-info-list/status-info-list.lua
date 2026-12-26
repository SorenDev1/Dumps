-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local DeviceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").DeviceUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")

local function v1(p1, p2) -- line: 6
    -- upvalues: DeviceUtil (copy), src (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v2 = src.createRef()

    useEffect(function() -- line: 10
        -- upvalues: p1 (copy), v2 (copy)
        local v3 = v2:getValue()

        if v3 then
            p1.SetupRef(v3)
        end
    end, {})

    return src.createFragment({
        StatusInfoListGui = src.createElement("ScreenGui", {
            ResetOnSpawn = false
        }, {
            FakeHotbar = src.createElement("Frame", {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Size = UDim2.fromScale(0.6, DeviceUtil.isSmallScreen() and 0.13 or 0.08),
                AnchorPoint = Vector2.new(0.5, 1),
                Position = UDim2.fromScale(0.5, DeviceUtil.isSmallScreen() and 0.95 or 0.99)
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 9
                }),
                StatusInfoList = src.createElement("Frame", {
                    AnchorPoint = Vector2.new(0, 1),
                    Position = UDim2.fromScale(0.08, -0.45),
                    Size = UDim2.fromScale(1, 0.45),
                    BackgroundTransparency = 1,
                    [src.Ref] = v2
                }, {
                    src.createElement("UIListLayout", {
                        FillDirection = "Horizontal",
                        VerticalAlignment = "Center",
                        SortOrder = "LayoutOrder",
                        HorizontalAlignment = if DeviceUtil.isSmallScreen() then Enum.HorizontalAlignment.Left else Enum.HorizontalAlignment.Right,
                        Padding = UDim.new(0, 2)
                    })
                })
            })
        })
    })
end

return {
    StatusInfoList = src2.new(src)(v1)
}
