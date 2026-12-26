-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Empty, Padding = out.Empty, out.Padding
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")

local function v1(p1, p2) -- line: 8
    -- upvalues: Empty (copy), Padding (copy), src (copy)
    local _, _ = p2.useState, p2.useEffect
    local t1 = {
        Size = UDim2.fromScale(1, 0.15),
        Position = UDim2.fromScale(0.5, 0),
        AnchorPoint = Vector2.new(0.5, 0)
    }
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v2, v3 in FrameProps do
            t1[v2] = v3
        end
    end

    local t2 = {}
    local _ = #t2
    local NavButtons = p1.NavButtons

    local function v4(p3) -- line: 25
        -- upvalues: p1 (copy), src (copy)
        return src.createElement("ImageButton", {
            Size = UDim2.fromScale(1, 0.8),
            BackgroundColor3 = Color3.fromRGB(0, 0, 0),
            BackgroundTransparency = 0.3,
            BorderSizePixel = 0,
            [src.Event.Activated] = function() -- line: 31
                -- upvalues: p3 (copy), p1 (copy)
                if p1.ActiveAppId == p3.Id then
                    return nil
                end

                p1.SetActiveAppId(p3.Id)
            end,
            ZIndex = 2
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(1, 0)
            }),
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            }),
            src.createElement("UIStroke", {
                Thickness = 2,
                Transparency = 0.5,
                Color = Color3.fromRGB(255, 255, 255)
            }, {
                src.createElement("UIGradient", {
                    Rotation = -90,
                    Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 0),
                        NumberSequenceKeypoint.new(0.5, 1),
                        NumberSequenceKeypoint.new(1, 1)
                    })
                })
            }),
            Icon = src.createElement("ImageLabel", {
                SizeConstraint = "RelativeYY",
                BackgroundTransparency = 1,
                ZIndex = 2,
                Size = UDim2.fromScale(0.8, 0.8),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Image = p3.Icon
            }),
            Title = src.createElement("TextLabel", {
                TextScaled = true,
                TextXAlignment = "Center",
                BackgroundTransparency = 1,
                ZIndex = 2,
                Text = p3.Title,
                Size = UDim2.fromScale(1.25, 0.45),
                Position = UDim2.fromScale(0.5, 1.45),
                AnchorPoint = Vector2.new(0.5, 1),
                TextColor3 = Color3.fromRGB(255, 255, 255),
                FontFace = Font.fromName("Roboto", Enum.FontWeight.ExtraBold)
            })
        })
    end

    local v6 = table.create(#NavButtons)

    for v7, v8 in NavButtons do
        v6[v7] = v4(v8, v7 - 1, NavButtons)
    end

    local t5 = {
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(0, -0.08)
    }
    local t6 = {
        src.createElement(Padding, {
            Padding = {
                Horizontal = 32
            }
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            Padding = UDim.new(0, 32)
        })
    }
    local v9 = #t6

    for v10, v11 in v6 do
        t6[v9 + v10] = v11
    end

    t2.NavButtons = src.createElement(Empty, t5, t6)
    t2.Background = src.createElement("Frame", {
        BackgroundTransparency = 0.7,
        BorderSizePixel = 0,
        ZIndex = 1,
        Size = UDim2.fromScale(1, 0.75),
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.fromScale(0, 0.5),
        BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    }, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 3)
        })
    })

    return src.createFragment({
        Navbar = src.createElement(Empty, t1, t2)
    })
end

return {
    AppNavbarHorizontal = src2.new(src)(v1)
}
