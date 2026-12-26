-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Button, ImageId = out.Button, out.ImageId
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 11
    -- upvalues: Flamework (copy), Button (copy), ImageId (copy), src (copy), BedwarsAppIds (copy), Theme (copy)
    local _ = p2.useState

    return src.createElement(Button, {
        Selectable = false,
        Size = p1.Size,
        BackgroundColor3 = Theme.backgroundSuccess,
        OnClick = function() -- OnClick | line: 17
            -- upvalues: Flamework (copy), BedwarsAppIds (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.BATTLEPASS, {})
        end,
        LayoutOrder = p1.LayoutOrder
    }, {
        src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            SizeConstraint = "RelativeYY",
            ScaleType = "Fit",
            Image = ImageId.TICKET,
            ImageColor3 = Color3.fromRGB(255, 255, 255),
            Size = UDim2.fromScale(0.67, 0.65),
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.fromScale(0.2, 0.5)
        }),
        src.createElement("TextLabel", {
            Text = "BATTLE PASS",
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            TextScaled = true,
            TextXAlignment = "Left",
            Size = UDim2.fromScale(0.42, 0.45),
            Position = UDim2.fromScale(0.36, 0.5),
            AnchorPoint = Vector2.new(0, 0.5),
            TextColor3 = Color3.fromRGB(255, 255, 255),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
        })
    })
end

return {
    KitShopBattlePassButton = src2.new(src)(v1)
}
