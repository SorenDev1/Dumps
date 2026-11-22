-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, Empty, SlideIn = out.ColorUtil, out.DeviceUtil, out.Empty, out.SlideIn
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local EnchantRuneWheel = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "game", "enchant-table", "ui", "enchant-table-right", "enchant-rune-wheel").EnchantRuneWheel
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta

local function v1(p1, p2) -- line: 14
    -- upvalues: RuntimeLib (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), SlideIn (copy), KnitClient (copy), src (copy), TweenService (copy), EnchantRuneWheel (copy), getItemMeta (copy)
    local useEffect = p2.useEffect
    local v2 = src.createRef()
    local v3 = getItemMeta(p1.item)
    local image = v3.image
    local v4 = Color3.fromRGB(255, 255, 255)
    local tier = p1.tier

    if tier == 1 then
        v4 = Color3.fromRGB(61, 255, 0)
    elseif tier == 2 then
        v4 = Color3.fromRGB(0, 204, 255)
    elseif tier == 3 then
        v4 = Color3.fromRGB(173, 0, 255)
    end

    useEffect(function() -- line: 39
        -- upvalues: v2 (copy), RuntimeLib (copy), DeviceUtil (copy), KnitClient (copy), TweenService (copy)
        local v5 = v2:getValue()
        local connection
        local v6 = true

        if v5 then
            RuntimeLib.Promise.delay(1):andThen(function() -- line: 45
                -- upvalues: v5 (copy), connection (ref), v6 (ref), DeviceUtil (copy), KnitClient (copy), TweenService (copy)
                if not v6 then
                    return nil
                end

                local v7 = TweenService:Create(v5, TweenInfo.new(0.35), {
                    Position = UDim2.fromScale(0.5, -0.2)
                })

                v7:Play()
                connection = v7.Completed:Connect(function() -- line: 53
                    -- upvalues: DeviceUtil (copy), KnitClient (copy)
                    if not DeviceUtil.isHoarceKat() then
                        KnitClient.Controllers.MysteriousBoxController:unmountItemPopup()
                    end
                end)
            end)
        end

        return function() -- line: 61
            -- upvalues: connection (ref), v6 (ref)
            v6 = false

            if connection then
                connection:Disconnect()
            end
        end
    end, {})

    local function v8() -- line: 68
        -- upvalues: image (copy), src (copy)
        return src.createElement("ImageLabel", {
            ScaleType = "Fit",
            BackgroundTransparency = 1,
            ZIndex = 2,
            Size = UDim2.fromScale(0.8, 0.8),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Image = image
        })
    end

    return src.createElement("ScreenGui", {
        ResetOnSpawn = false
    }, {
        src.createElement(SlideIn, {}, {
            src.createElement(Empty, {
                Position = UDim2.fromScale(0.5, 0.2),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Size = UDim2.fromScale(0.25, 0.25),
                [src.Ref] = v2
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                }),
                src.createElement(EnchantRuneWheel, {
                    RuneTransparency = 0,
                    Color = v4,
                    Size = UDim2.fromScale(1, 1),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5)
                }),
                v8(),
                src.createElement("Frame", {
                    AutomaticSize = "X",
                    BackgroundTransparency = 0.3,
                    ZIndex = 3,
                    Size = UDim2.fromScale(0.75, 0.18),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.85),
                    BackgroundColor3 = ColorUtil.BLACK
                }, {
                    src.createElement("UIPadding", {
                        PaddingLeft = UDim.new(0.005, 0),
                        PaddingRight = UDim.new(0.005, 0)
                    }),
                    src.createElement("UICorner", {
                        CornerRadius = UDim.new(0, 6)
                    }),
                    src.createElement("TextLabel", {
                        TextScaled = true,
                        RichText = true,
                        TextXAlignment = "Center",
                        TextYAlignment = "Center",
                        BackgroundTransparency = 1,
                        ZIndex = 4,
                        Size = UDim2.fromScale(1, 0.65),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.fromScale(0.5, 0.5),
                        Text = "<b>" .. v3.displayName .. "</b>",
                        TextColor3 = ColorUtil.WHITE
                    }, {
                        src.createElement("UITextSizeConstraint", {
                            MaxTextSize = 16
                        })
                    })
                })
            })
        })
    })
end

return {
    ItemPopUp = src2.new(src)(v1)
}
