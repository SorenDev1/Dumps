-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ProgressBar = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ProgressBar
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local RavenKitBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "raven", "raven-balance").RavenKitBalance

local function v1(_, p2) -- line: 11
    -- upvalues: ProgressBar (copy), KnitClient (copy), Maid (copy), src (copy), Players (copy), BedwarsKitSkinMeta (copy), RavenKitBalance (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(0)
    local v4, v5 = useState(0.01)
    local v6 = src.createRef()

    useEffect(function() -- line: 17
        -- upvalues: v3 (copy), Maid (copy), Players (copy), RavenKitBalance (copy)
        local v7 = Maid.new()

        v7:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal(RavenKitBalance.RESOURCE_ATTR_NAME):Connect(function() -- line: 19
            -- upvalues: v3 (copy), Players (copy), RavenKitBalance (copy)
            local Attribute = Players.LocalPlayer:GetAttribute(RavenKitBalance.RESOURCE_ATTR_NAME)

            if Attribute == nil then
                Attribute = 0
            end

            v3(Attribute)
        end))

        return function() -- line: 27
            -- upvalues: v7 (copy)
            return v7:DoCleaning()
        end
    end, {})
    useEffect(function() -- line: 31
        -- upvalues: v2 (copy), v5 (copy)
        v5(v2 / 100)
    end, { v2 })

    local v8 = Color3.fromRGB(10, 255, 0)
    local Character = Players.LocalPlayer.Character

    if Character then
        local raven = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(Character)].raven

        if raven ~= nil then
            raven = raven.barColor
        end

        v8 = raven or v8
    end

    return src.createElement("Frame", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromScale(0.55, 0.15)
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 12.441176470588236
        }),
        src.createElement("Frame", {
            BorderSizePixel = 0,
            ZIndex = 10,
            AnchorPoint = Vector2.new(0.5, 0.1),
            Position = UDim2.new(0.25, 0, 0, 0),
            Size = UDim2.new(0, 3, 0.9, 0),
            BackgroundColor3 = Color3.fromRGB(84, 84, 84)
        }),
        src.createElement("Frame", {
            BorderSizePixel = 0,
            ZIndex = 10,
            AnchorPoint = Vector2.new(0.5, 0.1),
            Position = UDim2.new(0.5, 0, 0, 0),
            Size = UDim2.new(0, 3, 0.9, 0),
            BackgroundColor3 = Color3.fromRGB(84, 84, 84)
        }),
        src.createElement("Frame", {
            BorderSizePixel = 0,
            ZIndex = 10,
            AnchorPoint = Vector2.new(0.5, 0.1),
            Position = UDim2.new(0.75, 0, 0, 0),
            Size = UDim2.new(0, 3, 0.9, 0),
            BackgroundColor3 = Color3.fromRGB(84, 84, 84)
        }),
        src.createElement(ProgressBar, {
            LayoutOrder = 1,
            AcceptZero = true,
            Progress = v4,
            BarRef = v6,
            BarColor = v8,
            Size = UDim2.fromScale(1, 1)
        })
    })
end

return {
    RavenEnergyBar = src2.new(src)(v1)
}
