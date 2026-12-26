-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local clock_icon = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images").ui.hud.clock_icon
local t1 = {
    "<b>Preparing shop   </b>",
    "<b>Preparing shop.  </b>",
    "<b>Preparing shop.. </b>",
    "<b>Preparing shop...</b>"
}

local function v1(p1, p2) -- line: 13
    -- upvalues: src (copy), TweenService (copy), clock_icon (copy), t1 (copy)
    local useEffect = p2.useEffect
    local v2 = src.createRef()
    local v3 = true
    local n1 = 0

    useEffect(function() -- line: 19
        -- upvalues: v2 (copy), v3 (ref), n1 (ref), t1 (copy)
        local v4 = v2:getValue()

        if v4 then
            task.spawn(function() -- line: 22
                -- upvalues: v4 (copy), v3 (ref), n1 (ref), t1 (copy)
                while v3 do
                    v4.Text = t1[n1 % #t1 + 1]
                    n1 += 1
                    task.wait(1)
                end
            end)
        end

        return function() -- line: 31
            -- upvalues: v3 (ref)
            v3 = false
        end
    end)

    local v7 = src.createRef()
    local v8 = TweenInfo.new(p1.shopOpensIn, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut)

    useEffect(function() -- line: 38
        -- upvalues: v7 (copy), v8 (copy), TweenService (copy)
        local v9 = v7:getValue()

        if v9 then
            TweenService:Create(v9, v8, {
                Size = UDim2.fromScale(0, v9.Size.Y.Scale)
            }):Play()
        end

        return function() -- line: 46
        end
    end)

    return src.createFragment({
        TravelingMerchantCountdown = src.createElement("BillboardGui", {
            StudsOffset = Vector3.new(1.25, 5, 0),
            AlwaysOnTop = true,
            MaxDistance = 30,
            ResetOnSpawn = false,
            Size = UDim2.fromScale(6, 0.8),
            Adornee = p1.wagonInstance
        }, {
            src.createElement("TextLabel", {
                RichText = true,
                [src.Ref] = v2,
                Text = t1[1],
                Font = Enum.Font.RobotoMono,
                Size = UDim2.fromOffset(300, 100),
                AnchorPoint = Vector2.new(0.5, 0),
                Position = UDim2.fromScale(0.5, 0),
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                TextSize = 26,
                TextColor3 = Color3.fromRGB(255, 255, 255)
            }, {
                src.createElement("UIPadding", {
                    PaddingTop = UDim.new(-1.5, 0)
                })
            }),
            CountdownContainer = src.createElement("Frame", {
                BorderSizePixel = 0,
                BackgroundTransparency = 0.5,
                Size = UDim2.fromScale(1, 1),
                BackgroundColor3 = Color3.fromRGB(0, 0, 0)
            }, {
                ClockIcon = src.createElement("ImageLabel", {
                    BackgroundTransparency = 1,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.1, 0.5),
                    Image = clock_icon,
                    Size = UDim2.fromScale(0.25, 0.75)
                }, {
                    src.createElement("UIAspectRatioConstraint", {
                        AspectRatio = 0.87,
                        DominantAxis = Enum.DominantAxis.Height
                    })
                }),
                InnerCountdownProgress = src.createElement("Frame", {
                    BackgroundTransparency = 0.75,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Size = UDim2.fromScale(0.75, 0.6),
                    Position = UDim2.fromScale(0.5725, 0.5),
                    BackgroundColor3 = Color3.fromRGB(0, 0, 0)
                }, {
                    OuterCountdownProgress = src.createElement("Frame", {
                        [src.Ref] = v7,
                        Size = UDim2.fromScale(0.95, 0.75),
                        Position = UDim2.fromScale(0.025, 0.1),
                        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                        BorderSizePixel = 0
                    }),
                    src.createElement("UICorner", {
                        CornerRadius = UDim.new(0, 4)
                    })
                }),
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0, 8)
                }),
                src.createElement("UIStroke", {
                    Thickness = 5,
                    Color = Color3.fromRGB(255, 255, 255)
                })
            })
        })
    })
end

return {
    TravelingMerchantUnlockCountdown = src2.new(src)(v1)
}
