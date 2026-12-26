-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Empty, AudioManager = out.Empty, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local NewsMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "news", "news-types").NewsMeta
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound

local function v1(p1, p2) -- line: 11
    -- upvalues: Empty (copy), AudioManager (copy), src (copy), BedwarsImageId (copy), NewsMeta (copy), GameSound (copy)
    local useState, _ = p2.useState, p2.useEffect
    local v2 = NewsMeta[p1.SelectedNews]
    local v3, v4 = useState(0)

    local function v5() -- line: 17
        -- upvalues: p1 (copy), AudioManager (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.UI_CLICK_2)
        p1.SetSelectedNews(nil)
    end

    local function v6() -- line: 21
        -- upvalues: v3 (copy), v4 (copy)
        v4((v3 + 1) % 2)
    end

    return src.createFragment({
        NewsReader = src.createElement(Empty, {
            LayoutOrder = 2,
            Size = UDim2.fromScale(1, 1)
        }, {
            src.createElement("ImageButton", {
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Image = v2.pageAssetIds[v3 + 1],
                Size = UDim2.fromScale(1, 1),
                ScaleType = Enum.ScaleType.Fit,
                BackgroundTransparency = 1,
                [src.Event.MouseButton1Click] = v6
            }, {
                src.createElement("Frame", {
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(1, 0.05),
                    Position = UDim2.fromScale(0, 0.03)
                }, {
                    GoBackIcon = src.createElement("ImageButton", {
                        Size = UDim2.fromScale(1, 1),
                        AnchorPoint = Vector2.new(0, 0.5),
                        Position = UDim2.fromScale(0.05, 0.5),
                        Image = BedwarsImageId.HOME,
                        SizeConstraint = Enum.SizeConstraint.RelativeYY,
                        ScaleType = Enum.ScaleType.Fit,
                        ImageTransparency = 0.2,
                        BackgroundTransparency = 1,
                        [src.Event.Activated] = v5
                    })
                }),
                NextPageIcon = src.createElement("ImageButton", {
                    Size = UDim2.fromScale(0.05, 0.1),
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.fromScale(1, 0.5),
                    Image = BedwarsImageId.TRIANGLE_ARROW_RIGHT,
                    ScaleType = Enum.ScaleType.Fit,
                    ImageTransparency = 0.2,
                    BackgroundTransparency = 1,
                    [src.Event.Activated] = v6
                }),
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1.2828752642706132
                })
            })
        })
    })
end

return {
    Issue2Reader = src2.new(src)(v1)
}
