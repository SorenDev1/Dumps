-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local DeviceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").DeviceUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local UserInputService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").UserInputService
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId

local function v1(_, p2) -- line: 8
    -- upvalues: DeviceUtil (copy), src (copy), UserInputService (copy), BedwarsImageId (copy)
    local v2 = p2.useState(true)
    local v3 = UDim2.fromScale(0.15, 0.15)

    if not DeviceUtil.isSmallScreen() then
        v3 = UDim2.fromScale(0.11, 0.11)
    end

    if UserInputService.KeyboardEnabled then
        return src.createFragment()
    end

    return src.createElement("ScreenGui", {
        ResetOnSpawn = false,
        IgnoreGuiInset = true
    }, {
        src.createElement("ImageButton", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Image = if v2 then BedwarsImageId.FLASHLIGHT_ON_MOBILE else BedwarsImageId.FLASHLIGHT_OFF_MOBILE,
            Size = v3,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = if DeviceUtil.isSmallScreen() then UDim2.fromScale(0.85, 0.4) else UDim2.fromScale(0.85, 0.52)
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1,
                DominantAxis = "Height"
            })
        })
    })
end

return {
    IlluminatorTableUi = src2.new(src)(v1)
}
