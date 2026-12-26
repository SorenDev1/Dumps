-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Empty = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local EnchantRuneWheel = RuntimeLib.import(script, script.Parent, "enchant-rune-wheel").EnchantRuneWheel

local function v1(p1, p2) -- line: 9
    -- upvalues: Empty (copy), src (copy), TweenService (copy), BedwarsImageId (copy), EnchantRuneWheel (copy)
    local useEffect = p2.useEffect
    local ENCHANTING_TABLE = BedwarsImageId.ENCHANTING_TABLE
    local v2 = src.createRef()

    useEffect(function() -- line: 13
        -- upvalues: v2 (copy), TweenService (copy)
        local v3 = v2:getValue()

        if v3 then
            TweenService:Create(v3, TweenInfo.new(1.25, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1, true), {
                Position = UDim2.fromScale(0.5, 0.475)
            }):Play()
        end
    end, {})

    return src.createElement(Empty, {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = p1.Size,
        LayoutOrder = p1.LayoutOrder
    }, {
        src.createElement(EnchantRuneWheel, {
            RuneTransparency = 0.4,
            Color = p1.ThemeColor,
            Size = UDim2.fromScale(1, 1),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5)
        }),
        EnchantTableRender = src.createElement("ImageLabel", {
            Image = ENCHANTING_TABLE,
            Size = UDim2.fromScale(0.95, 0.95),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.525),
            ScaleType = "Fit",
            BackgroundTransparency = 1,
            [src.Ref] = v2
        })
    })
end

return {
    EnchantShowCase = src2.new(src)(v1)
}
