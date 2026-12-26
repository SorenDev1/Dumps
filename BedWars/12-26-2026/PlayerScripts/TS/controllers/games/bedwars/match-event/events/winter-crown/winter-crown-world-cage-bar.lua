-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ProgressBar = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ProgressBar
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")

local function WinterCrownCageBarParts(p1) -- line: 5
    -- upvalues: ProgressBar (copy), src (copy)
    return src.createFragment({
        CageHealth = src.createElement(ProgressBar, {
            Pills = 4,
            AcceptZero = true,
            AutoLocalize = false,
            GradientRotation = 0,
            BarBackgroundTransparency = 0.3,
            Size = UDim2.fromScale(1, 1),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Progress = math.clamp(p1.Progress, 0, 1),
            BarGradient = ColorSequence.new({
                ColorSequenceKeypoint.new(0, p1.BarEdgeColor),
                ColorSequenceKeypoint.new(1, p1.BarColor)
            }),
            BarBackgroundColor = Color3.fromRGB(20, 30, 45),
            BarCornerRadius = UDim.new(0.3, 0)
        }),
        CageHealthPercent = src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            TextScaled = true,
            TextStrokeTransparency = 0,
            AutoLocalize = false,
            ZIndex = 60,
            Text = p1.Text,
            Size = UDim2.fromScale(1, 1),
            TextXAlignment = Enum.TextXAlignment.Center,
            TextYAlignment = Enum.TextYAlignment.Center,
            FontFace = Font.fromName("RobotoMono", Enum.FontWeight.Bold),
            TextColor3 = Color3.fromRGB(255, 255, 255),
            TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
        }, {
            src.createElement("UIPadding", {
                PaddingTop = UDim.new(0.12, 0),
                PaddingBottom = UDim.new(0.12, 0),
                PaddingLeft = UDim.new(0.05, 0),
                PaddingRight = UDim.new(0.05, 0)
            })
        })
    })
end

return {
    WinterCrownWorldCageBar = function(p2) -- WinterCrownWorldCageBar | line: 44
        -- upvalues: src (copy), WinterCrownCageBarParts (copy)
        return src.createFragment({
            WinterCrownCageBar = src.createElement("BillboardGui", {
                AlwaysOnTop = true,
                LightInfluence = 0,
                ResetOnSpawn = false,
                Adornee = p2.Adornee,
                Size = p2.Size,
                MaxDistance = p2.MaxDistance,
                ZIndexBehavior = Enum.ZIndexBehavior.Sibling
            }, {
                CageBar = src.createElement(WinterCrownCageBarParts, {
                    Progress = p2.Progress,
                    Text = p2.Text,
                    BarColor = p2.BarColor,
                    BarEdgeColor = p2.BarEdgeColor
                })
            })
        })
    end,
    WinterCrownScreenCageBar = function(p3) -- WinterCrownScreenCageBar | line: 64
        -- upvalues: src (copy), WinterCrownCageBarParts (copy)
        return src.createFragment({
            WinterCrownCageBar = src.createElement("ScreenGui", {
                ResetOnSpawn = false,
                ZIndexBehavior = Enum.ZIndexBehavior.Sibling
            }, {
                CageBarFrame = src.createElement("Frame", {
                    BackgroundTransparency = 1,
                    AnchorPoint = Vector2.new(0.5, 0),
                    Position = p3.Position,
                    Size = UDim2.fromOffset(p3.PixelSize.X, p3.PixelSize.Y)
                }, {
                    CageBar = src.createElement(WinterCrownCageBarParts, {
                        Progress = p3.Progress,
                        Text = p3.Text,
                        BarColor = p3.BarColor,
                        BarEdgeColor = p3.BarEdgeColor
                    })
                })
            })
        })
    end
}
