-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local CurrentlyEquipped = RuntimeLib.import(script, script.Parent, "currently-equipped").CurrentlyEquipped
local FavoriteKits = RuntimeLib.import(script, script.Parent, "favorite-kits").FavoriteKits

local function v1(p1, p2) -- line: 8
    -- upvalues: src (copy), Theme (copy), CurrentlyEquipped (copy), FavoriteKits (copy)
    local _ = p2.useState
    local t1 = {
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Theme.backgroundPrimary
    }
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v2, v3 in FrameProps do
            t1[v2] = v3
        end
    end

    local t2 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    local v4 = #t2
    local v5 = next(p1.ProfileData.favoriteKitData) ~= nil and src.createElement(FavoriteKits, {
        LayoutOrder = 0,
        ProfileData = p1.ProfileData,
        Size = UDim2.fromScale(0.5, 0.95)
    })

    if v5 then
        t2[v4 + 1] = v5
    end

    t2[#t2 + 1] = src.createElement(CurrentlyEquipped, {
        LayoutOrder = 1,
        ProfileData = p1.ProfileData,
        Size = UDim2.fromScale(0.5, 1)
    })

    return src.createElement("Frame", t1, t2)
end

return {
    PlayerProfileEquipped = src2.new(src)(v1)
}
