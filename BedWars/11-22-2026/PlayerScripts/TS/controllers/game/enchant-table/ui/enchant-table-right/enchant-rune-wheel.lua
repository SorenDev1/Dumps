-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Empty = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

local function v1(p1, p2) -- line: 8
    -- upvalues: Empty (copy), src (copy), TweenService (copy), images (copy)
    local useEffect = p2.useEffect
    local t1 = {}

    for v2, v3 in p1 do
        t1[v2] = v3
    end

    t1.Color = nil
    t1.RuneTransparency = nil
    t1.RuneSize = nil

    local v4 = p1.Color or Color3.fromRGB(242, 156, 48)
    local RuneTransparency = p1.RuneTransparency

    if RuneTransparency == nil then
        RuneTransparency = 0.6
    end

    local v5 = p1.RuneSize or UDim2.fromScale(1, 1)
    local v6 = src.createRef()
    local v7 = src.createRef()
    local v8 = src.createRef()
    local v9 = src.createRef()
    local v10 = src.createRef()

    useEffect(function() -- line: 30
        -- upvalues: v6 (copy), v7 (copy), v8 (copy), v9 (copy), TweenService (copy)
        local v11 = v6:getValue()
        local v12 = v7:getValue()
        local v13 = v8:getValue()
        local v14 = v9:getValue()

        if v11 then
            TweenService:Create(v11, TweenInfo.new(20, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1), {
                Rotation = 180
            }):Play()
        end

        if v12 then
            TweenService:Create(v12, TweenInfo.new(12, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1), {
                Rotation = 180
            }):Play()
        end

        if v13 then
            TweenService:Create(v13, TweenInfo.new(16, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1), {
                Rotation = -180
            }):Play()
        end

        if v14 then
            TweenService:Create(v14, TweenInfo.new(18, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1), {
                Rotation = -180
            }):Play()
        end
    end, {})

    local t2 = {}

    for v15, v16 in t1 do
        t2[v15] = v16
    end

    return src.createElement(Empty, t2, {
        OuterRuneWheel = src.createElement("ImageLabel", {
            Image = images.match_mechanics.enchantments.enchant_rune_wheel_center,
            Size = v5,
            ScaleType = "Fit",
            BackgroundTransparency = 1,
            ImageColor3 = v4,
            ImageTransparency = RuneTransparency,
            [src.Ref] = v6
        }),
        Square = src.createElement("ImageLabel", {
            Image = images.match_mechanics.enchantments.enchant_rune_wheel_inner,
            Size = v5,
            ScaleType = "Fit",
            BackgroundTransparency = 1,
            ImageColor3 = v4,
            ImageTransparency = RuneTransparency,
            [src.Ref] = v7
        }),
        SquareDiamond = src.createElement("ImageLabel", {
            Image = images.match_mechanics.enchantments.enchant_rune_wheel_square_diamond,
            Size = v5,
            ScaleType = "Fit",
            BackgroundTransparency = 1,
            ImageColor3 = v4,
            ImageTransparency = RuneTransparency,
            [src.Ref] = v8
        }),
        InnerRuneWheel = src.createElement("ImageLabel", {
            Image = images.match_mechanics.enchantments.enchant_rune_wheel_square,
            Size = v5,
            ScaleType = "Fit",
            BackgroundTransparency = 1,
            ImageColor3 = v4,
            ImageTransparency = RuneTransparency,
            [src.Ref] = v9
        }),
        CenterPiece = src.createElement("ImageLabel", {
            Image = images.match_mechanics.enchantments.enchant_rune_wheel_outer,
            Size = v5,
            ScaleType = "Fit",
            BackgroundTransparency = 1,
            ImageColor3 = v4,
            ImageTransparency = RuneTransparency,
            [src.Ref] = v10
        })
    })
end

return {
    EnchantRuneWheel = src2.new(src)(v1)
}
