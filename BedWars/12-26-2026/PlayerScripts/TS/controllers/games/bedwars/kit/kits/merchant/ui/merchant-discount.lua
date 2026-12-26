-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Empty = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "merchant", "merchant-types")
local discountColor, discountImage = v1.discountColor, v1.discountImage
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v2(p1, p2) -- line: 11
    -- upvalues: Empty (copy), src (copy), TweenService (copy), discountColor (copy), discountImage (copy), Theme (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v3 = src.createRef()

    useEffect(function() -- line: 15
        -- upvalues: v3 (copy), TweenService (copy)
        local v4 = v3:getValue()
        local v12 = (function() -- line: 17
            -- upvalues: v4 (copy), TweenService (copy)
            if not v4 then
                return
            end

            local v6 = TweenInfo.new(0.3, Enum.EasingStyle.Exponential)
            local v8 = TweenService:Create(v4, v6, {
                Position = UDim2.fromScale(0, 0)
            })
            local Descendants = v4:GetDescendants()

            local function v9(p3) -- line: 26
                -- upvalues: v6 (copy), TweenService (copy)
                if p3:IsA("TextLabel") then
                    TweenService:Create(p3, v6, {
                        TextTransparency = 0
                    }):Play()
                elseif p3:IsA("ImageLabel") then
                    TweenService:Create(p3, v6, {
                        ImageTransparency = 0
                    }):Play()
                elseif p3:IsA("UIStroke") then
                    TweenService:Create(p3, v6, {
                        Transparency = 0
                    }):Play()
                end
            end

            for v10, v11 in Descendants do
                v9(v11, v10 - 1, Descendants)
            end

            return v8
        end)()

        if v12 ~= nil then
            v12:Play()
        end

        return function() -- line: 51
        end
    end, {})

    return src.createFragment({
        DiscountElementWrapper = src.createElement(Empty, {
            ZIndex = 100,
            Size = UDim2.fromOffset(225, 40),
            Position = UDim2.fromScale(0.025, 0)
        }, {
            DiscountElement = src.createElement("Frame", {
                Size = UDim2.fromScale(1, 1),
                Position = UDim2.fromScale(-1, 0),
                ZIndex = 100,
                BackgroundColor3 = Theme.backgroundPrimary,
                BorderSizePixel = 3,
                BorderColor3 = discountColor[p1.item.tier],
                [src.Ref] = v3
            }, {
                src.createElement("ImageLabel", {
                    BackgroundTransparency = 1,
                    ZIndex = 102,
                    Image = discountImage[p1.item.tier],
                    Size = UDim2.fromOffset(32, 32),
                    Position = UDim2.fromScale(0.075, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0.5)
                }),
                src.createElement("TextLabel", {
                    TextSize = 22,
                    BackgroundTransparency = 1,
                    ZIndex = 101,
                    Font = Enum.Font.Roboto,
                    Text = tostring(p1.refund) .. " " .. p1.item.item.currency .. " refunded",
                    TextColor3 = Color3.fromRGB(255, 255, 255),
                    Position = UDim2.fromScale(0.5, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0.5)
                })
            })
        })
    })
end

return {
    MerchantDiscount = src2.new(src)(v2)
}
