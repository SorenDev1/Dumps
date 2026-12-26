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

    useEffect(function() -- line: 11
        -- upvalues: v2 (copy), TweenService (copy)
        local v3 = v2:getValue()

        if not v3 then
            return nil
        end

        local v4 = TweenService:Create(v3, TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
            Size = UDim2.new(8, 0, 1.1, 0)
        })
        local v5 = TweenService:Create(v3, TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
            Size = UDim2.new(6, 0, 0.8, 0)
        })

        v4:Play()
        v4.Completed:Connect(function() -- line: 23
            -- upvalues: v5 (copy)
            v5:Play()
        end)
        v5.Completed:Connect(function() -- line: 26
            -- upvalues: v4 (copy)
            v4:Play()
        end)
    end, {})

    return src.createFragment({
        TournamentEmoteGui = src.createElement("BillboardGui", {
            Size = UDim2.fromScale(6, 0.8),
            StudsOffsetWorldSpace = Vector3.new(0, 3, 0),
            Adornee = p1.Character.Head,
            Brightness = 2.8,
            [src.Ref] = v2
        }, {
            src.createElement("TextLabel", {
                Text = "<b>Champion</b>",
                Font = "LuckiestGuy",
                TextScaled = true,
                RichText = true,
                BackgroundTransparency = 1,
                TextStrokeTransparency = 0,
                Size = UDim2.fromScale(1, 1),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                TextColor3 = ColorUtil.WHITE,
                TextXAlignment = Enum.TextXAlignment.Center,
                TextYAlignment = Enum.TextYAlignment.Center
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
    TournamentWinnerBillboard = src2.new(src)(v1)
}
