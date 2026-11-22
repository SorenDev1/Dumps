-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService

local function v1(p1, p2) -- line: 7
    -- upvalues: ColorUtil (copy), src (copy), TweenService (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v2 = src.createRef()
    local v3 = src.createRef()

    useEffect(function() -- line: 12
        -- upvalues: v2 (copy), v3 (copy), TweenService (copy)
        local v4 = v2:getValue()
        local v5 = v3:getValue()

        if not v4 or not v5 then
            return nil
        end

        local v6 = TweenService:Create(v4, TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
            Position = UDim2.new(0.2, 0, 0.4, 0),
            Size = UDim2.new(0.15, 0, 0.5, 0)
        })
        local v7 = TweenService:Create(v4, TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
            Position = UDim2.new(0.1, 0, 0.3, 0),
            Size = UDim2.new(0.1, 0, 0.5, 0)
        })
        local v8 = TweenService:Create(v5, TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
            Position = UDim2.new(0.8, 0, 0.4, 0),
            Size = UDim2.new(0.15, 0, 0.5, 0)
        })
        local v9 = TweenService:Create(v5, TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
            Position = UDim2.new(0.9, 0, 0.3, 0),
            Size = UDim2.new(0.1, 0, 0.5, 0)
        })

        task.delay(0.2, function() -- line: 34
            -- upvalues: v6 (copy), v8 (copy)
            v6:Play()
            v8:Play()
        end)
        v6.Completed:Connect(function() -- line: 38
            -- upvalues: v7 (copy)
            v7:Play()
        end)
        v7.Completed:Connect(function() -- line: 41
            -- upvalues: v6 (copy)
            v6:Play()
        end)
        v8.Completed:Connect(function() -- line: 44
            -- upvalues: v9 (copy)
            v9:Play()
        end)
        v9.Completed:Connect(function() -- line: 47
            -- upvalues: v8 (copy)
            v8:Play()
        end)
    end)

    return src.createFragment({
        TournamentArrowGui = src.createElement("BillboardGui", {
            Brightness = 2.8,
            Size = UDim2.fromScale(10, 10),
            Adornee = p1.Character.Head
        }, {
            src.createElement("TextLabel", {
                Size = UDim2.fromScale(0.1, 0.5),
                Position = UDim2.fromScale(0.1, 0.3),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Text = "<b>➡</b>",
                Font = "LuckiestGuy",
                TextScaled = true,
                RichText = true,
                TextColor3 = ColorUtil.WHITE,
                BackgroundTransparency = 1,
                TextXAlignment = Enum.TextXAlignment.Center,
                TextYAlignment = Enum.TextYAlignment.Center,
                TextStrokeTransparency = 0,
                Rotation = 45,
                [src.Ref] = v2
            }, {
                src.createElement("UIGradient", {
                    Rotation = 90,
                    Color = ColorSequence.new({
                        ColorSequenceKeypoint.new(0, Color3.fromHex("#f8e50a")),
                        ColorSequenceKeypoint.new(1, Color3.fromHex("#f8023e"))
                    })
                })
            }),
            src.createElement("TextLabel", {
                Size = UDim2.fromScale(0.1, 0.5),
                Position = UDim2.fromScale(0.9, 0.3),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Text = "<b>➡</b>",
                Font = "LuckiestGuy",
                TextScaled = true,
                RichText = true,
                TextColor3 = ColorUtil.WHITE,
                BackgroundTransparency = 1,
                TextXAlignment = Enum.TextXAlignment.Center,
                TextYAlignment = Enum.TextYAlignment.Center,
                TextStrokeTransparency = 0,
                Rotation = 135,
                [src.Ref] = v3
            }, {
                src.createElement("UIGradient", {
                    Rotation = 90,
                    Color = ColorSequence.new({
                        ColorSequenceKeypoint.new(0, Color3.fromHex("#f8e50a")),
                        ColorSequenceKeypoint.new(1, Color3.fromHex("#f8023e"))
                    })
                })
            })
        })
    })
end

return {
    TournamentWinnerArrowBillboard = src2.new(src)(v1)
}
