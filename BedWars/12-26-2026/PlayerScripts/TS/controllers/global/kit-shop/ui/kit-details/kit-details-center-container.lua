-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Empty, PlayerViewport = out.Empty, out.PlayerViewport
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local KitViewport = RuntimeLib.import(script, script.Parent.Parent, "misc", "kit-viewport").KitViewport

local function v1(p1, p2) -- line: 9
    -- upvalues: Empty (copy), PlayerViewport (copy), src (copy), KitViewport (copy)
    local _ = p2.useState
    local t1 = {}

    for v2, v3 in p1 do
        t1[v2] = v3
    end

    t1.SelectedKit = nil
    t1.SelectedKitSkin = nil
    t1.ItemImage = nil

    local t2 = {}

    for v4, v5 in t1 do
        t2[v4] = v5
    end

    return src.createElement(Empty, t2, {
        if p1.SelectedKit ~= nil then src.createElement(KitViewport, {
            Kit = p1.SelectedKit,
            Skin = p1.SelectedKitSkin,
            Size = UDim2.fromScale(1.1, 1.1),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5)
        })
            elseif p1.ItemImage == nil then src.createElement(PlayerViewport, {
                Rotate = true,
                Size = UDim2.fromScale(1.1, 1.1),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5)
            })
            else src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1.1, 1.1),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Image = p1.ItemImage,
                ScaleType = Enum.ScaleType.Fit
            })
    })
end

return {
    KitDetailsCenterContainer = src2.new(src)(v1)
}
