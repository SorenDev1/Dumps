-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Empty = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService

local function v1(p1, p2) -- line: 7
    -- upvalues: Empty (copy), src (copy), TweenService (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v2 = src.createRef()
    local v3 = src.createRef()

    useEffect(function() -- line: 12
        -- upvalues: v2 (copy), v3 (copy), TweenService (copy)
        local v4 = v2:getValue()
        local v5 = v3:getValue()

        if v4 and v5 then
            local v6 = TweenInfo.new(1, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out)
            local v7 = TweenService:Create(v4, v6, {
                Rotation = -20,
                Position = UDim2.new(0.3, 0, 0.5, 0)
            })
            local v8 = TweenService:Create(v5, v6, {
                Rotation = 35,
                Position = UDim2.new(0.7, 0, 0.5, 0)
            })

            task.delay(0.1, function() -- line: 26
                -- upvalues: v7 (copy), v8 (copy)
                v7:Play()
                v8:Play()
            end)
        end
    end, {})

    return src.createFragment({
        WeaponBreakEffect = src.createElement("ScreenGui", {}, {
            src.createElement(Empty, {
                Size = UDim2.fromScale(0.15, 0.15),
                Position = UDim2.fromScale(0.42, 0.7)
            }, {
                WeaponBreakEffect1 = src.createElement("ImageLabel", {
                    [src.Ref] = v2,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    Size = UDim2.fromScale(1, 1),
                    SizeConstraint = "RelativeYY",
                    BackgroundTransparency = 1,
                    Image = p1.WeaponImage,
                    ImageTransparency = 0,
                    ZIndex = 10
                }, {
                    src.createElement("UIGradient", {
                        Rotation = 0,
                        Transparency = NumberSequence.new({
                            NumberSequenceKeypoint.new(0, 0),
                            NumberSequenceKeypoint.new(0.48, 0),
                            NumberSequenceKeypoint.new(0.5, 1),
                            NumberSequenceKeypoint.new(1, 1)
                        })
                    })
                }),
                WeaponBreakEffect2 = src.createElement("ImageLabel", {
                    [src.Ref] = v3,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    Size = UDim2.fromScale(1, 1),
                    SizeConstraint = "RelativeYY",
                    BackgroundTransparency = 1,
                    Image = p1.WeaponImage,
                    ImageTransparency = 0,
                    ZIndex = 10
                }, {
                    src.createElement("UIGradient", {
                        Rotation = 0,
                        Transparency = NumberSequence.new({
                            NumberSequenceKeypoint.new(0, 1),
                            NumberSequenceKeypoint.new(0.48, 1),
                            NumberSequenceKeypoint.new(0.5, 0),
                            NumberSequenceKeypoint.new(1, 0)
                        })
                    })
                })
            })
        })
    })
end

return {
    WeaponBreakEffect = src2.new(src)(v1)
}
