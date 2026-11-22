-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local DeviceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").DeviceUtil
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local KitShopItemList = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "kit-shop", "ui", "lobby-kit-shop", "kit-shop-item-list").KitShopItemList
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local PlayerProfileEmpty = RuntimeLib.import(script, script.Parent, "player-profile-empty").PlayerProfileEmpty

local function v2(p1, p2) -- line: 11
    -- upvalues: DeviceUtil (copy), v1 (copy), src (copy), KitShopItemList (copy), BedwarsKit (copy), Theme (copy), PlayerProfileEmpty (copy)
    local _ = p2.useState
    local t1 = {
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Theme.backgroundPrimary
    }
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v3, v4 in FrameProps do
            t1[v3] = v4
        end
    end

    local kits = p1.ProfileData.kits

    if kits ~= nil then
        kits = #kits == 0
    end

    local t2 = {}
    local v5 = #t2 + 1

    if kits then
        t2[v5] = src.createElement(PlayerProfileEmpty, {
            Text = "No kits owned.",
            Size = UDim2.fromScale(1, 1)
        })
    else
        t2[v5] = src.createElement(KitShopItemList, {
            SelectionMode = "VIEW_ONLY",
            ExcludeNonShopKits = true,
            Size = UDim2.fromScale(1, 1),
            store = p1.store,
            SelectedKit = p1.ProfileData.equipped.activeKit,
            CustomKitView = if DeviceUtil.isHoarceKat() then v1.values(BedwarsKit) else p1.ProfileData.kits,
            ScrollingFrameProps = {
                Size = UDim2.fromScale(1, DeviceUtil.isSmallScreen() and 0.92 or 0.94)
            }
        })
    end

    return src.createElement("Frame", t1, t2)
end

return {
    PlayerProfileKits = src2.new(src)(v2)
}
