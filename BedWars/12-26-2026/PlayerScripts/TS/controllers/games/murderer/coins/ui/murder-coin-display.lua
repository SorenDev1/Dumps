-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local MurdererBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "murderer-game", "murderer-balance").MurdererBalance

local function v1(p1, p2) -- line: 8
    -- upvalues: ColorUtil (copy), src (copy), BedwarsImageId (copy), MurdererBalance (copy)
    local _ = p2.useState

    return src.createFragment({
        MurderCoinDisplay = src.createElement("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.3, 1)
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 4
            }),
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                VerticalAlignment = "Center",
                Padding = UDim.new(0, 4)
            }),
            src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 0.8),
                Image = BedwarsImageId.COIN,
                ScaleType = Enum.ScaleType.Fit
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                })
            }),
            src.createElement("TextLabel", {
                Font = "LuckiestGuy",
                RichText = true,
                TextScaled = true,
                TextXAlignment = "Left",
                TextYAlignment = "Center",
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(0.8, 0.8),
                Text = tostring(p1.coins) .. "<font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(189, 189, 189)) .. "\">/" .. tostring(MurdererBalance.CRATE_COST) .. "</font>",
                TextColor3 = Color3.fromRGB(255, 255, 255)
            })
        })
    })
end

return {
    MurderCoinDisplay = src2.new(src)(v1)
}
