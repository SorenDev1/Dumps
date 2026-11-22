-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local CLUE_TO_TEXTURE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "scene", "constants", "halloween-graveyard-scene-constants").CLUE_TO_TEXTURE
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local v1 = UDim2.fromScale(0.5, -0.5)
local v2 = UDim2.fromScale(0.5, 0.065)

local function v3(p1, p2) -- line: 14
    -- upvalues: src (copy), TweenService (copy), CLUE_TO_TEXTURE (copy), Theme (copy), v1 (copy), v2 (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v4 = src.createRef()
    local v5 = src.createRef()

    useEffect(function() -- line: 21
        -- upvalues: p1 (copy), v4 (copy), v5 (copy), TweenService (copy), CLUE_TO_TEXTURE (copy), v1 (copy), v2 (copy)
        local connection = p1.clueDiscoveredSignal:Connect(function(p3) -- line: 23
            -- upvalues: v4 (copy), v5 (copy), TweenService (copy), CLUE_TO_TEXTURE (copy), v1 (copy), v2 (copy)
            local v6 = v4:getValue()
            local v7 = v5:getValue()

            if not v6 or not v7 then
                return nil
            end

            v7.Image = CLUE_TO_TEXTURE[p3]

            local v8 = TweenService:Create(v6, TweenInfo.new(2, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {
                Position = v2
            })

            v8:Play()

            local connection

            connection = v8.Completed:Connect(function() -- line: 38
                -- upvalues: v6 (copy), connection (ref), TweenService (copy), v1 (copy)
                connection:Disconnect()
                task.delay(2, function() -- line: 40
                    -- upvalues: v6 (copy), TweenService (copy), v1 (copy)
                    TweenService:Create(v6, TweenInfo.new(2, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {
                        Position = v1
                    }):Play()
                end)
            end)
        end)

        return function() -- line: 47
            -- upvalues: connection (copy)
            connection:Disconnect()
        end
    end, {})

    return src.createElement("ScreenGui", {
        ResetOnSpawn = true
    }, {
        ScreenContainer = src.createElement("Frame", {
            BorderSizePixel = 0,
            Transparency = 1,
            Size = UDim2.fromScale(1, 1),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5)
        }, {
            ClueContainer = src.createElement("Frame", {
                [src.Ref] = v4,
                Size = UDim2.fromScale(0.365, 0.075),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = v1,
                BorderSizePixel = 0,
                BackgroundColor3 = Theme.Gray,
                Transparency = 0.5
            }, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0, 3)
                }),
                src.createElement("UIStroke", {
                    Thickness = 2,
                    Color = Color3.fromRGB(255, 255, 255)
                }),
                ClueIcon = src.createElement("ImageLabel", {
                    [src.Ref] = v5,
                    Size = UDim2.fromScale(0.14, 0.14),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    ScaleType = Enum.ScaleType.Fit,
                    SizeConstraint = Enum.SizeConstraint.RelativeXX,
                    Position = UDim2.fromScale(0.1, 0.5),
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    Image = "",
                    ImageColor3 = Color3.new(0, 700, 700)
                }),
                ClueText = src.createElement("TextLabel", {
                    Text = "Clue Discovered",
                    RichText = true,
                    TextScaled = true,
                    BackgroundTransparency = 1,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.575, 0.5),
                    Size = UDim2.fromScale(0.7, 0.8),
                    Font = Enum.Font.RobotoMono,
                    TextColor3 = Color3.fromRGB(255, 255, 255)
                })
            })
        })
    })
end

return {
    ClueDiscovered = src2.new(src)(v3)
}
