-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local v1 = Color3.fromRGB(217, 217, 217)

return {
    CatalogSectionDivider = function(p1) -- CatalogSectionDivider | line: 7
        -- upvalues: ColorUtil (copy), src (copy), BedwarsImageId (copy), v1 (copy)
        local t1 = {}

        for v2, v3 in p1 do
            t1[v2] = v3
        end

        t1.Text = nil
        t1[src.Children] = nil

        local t2 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 0, 24)
        }

        for v4, v5 in t1 do
            t2[v4] = v5
        end

        return src.createElement("Frame", t2, {
            src.createElement("Frame", {
                BorderSizePixel = 0,
                Size = UDim2.new(0.3, 0, 0, 2),
                Position = UDim2.fromScale(0, 0.5),
                AnchorPoint = Vector2.new(0, 0.5),
                BackgroundColor3 = v1
            }),
            src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0.4, 0),
                Position = UDim2.fromScale(0, 0.5),
                AnchorPoint = Vector2.new(0, 0),
                Image = BedwarsImageId.CARET_DOWN,
                ImageColor3 = v1
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1.3355855855855854
                })
            }),
            src.createElement("TextLabel", {
                TextScaled = true,
                TextXAlignment = "Center",
                TextYAlignment = "Center",
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(0.36, 1),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Text = p1.Text,
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                TextColor3 = ColorUtil.WHITE
            }),
            src.createElement("Frame", {
                BorderSizePixel = 0,
                Size = UDim2.new(0.3, 0, 0, 2),
                Position = UDim2.fromScale(1, 0.5),
                AnchorPoint = Vector2.new(1, 0.5),
                BackgroundColor3 = v1
            }),
            src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0.4, 0),
                Position = UDim2.fromScale(1, 0.5),
                AnchorPoint = Vector2.new(1, 0),
                Image = BedwarsImageId.CARET_DOWN,
                ImageColor3 = v1
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1.3355855855855854
                })
            })
        })
    end
}
