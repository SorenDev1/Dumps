-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local getBedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").getBedwarsKitMeta
local PlayerViewport = RuntimeLib.import(script, script.Parent, "player-viewport").PlayerViewport
local KitViewport = src.Component:extend("KitViewport")

function KitViewport.init(_) -- line: 12
end

function KitViewport.render(p2) -- line: 14
    -- upvalues: src (copy), BedwarsKitSkin (copy), BedwarsKitSkinMeta (copy), BedwarsKit (copy), getBedwarsKitMeta (copy), PlayerViewport (copy)
    local t1 = {}

    for v1, v2 in p2.props do
        t1[v1] = v2
    end

    t1[src.Children] = nil
    t1.Kit = nil
    t1.Skin = nil

    if p2.props.Kit then
        local renderImage = getBedwarsKitMeta(BedwarsKit.GRIM_REAPER).renderImage

        if renderImage == nil then
            renderImage = ""
        end

        if p2.props.Kit then
            local v3 = getBedwarsKitMeta(p2.props.Kit)

            if v3 then
                renderImage = v3.renderImage
            else
                warn(p2.props.Kit .. " is not a valid kit")
            end
        end

        if p2.props.Skin and p2.props.Skin ~= BedwarsKitSkin.DEFAULT then
            local v4 = BedwarsKitSkinMeta[p2.props.Skin]

            if v4 then
                renderImage = v4.renderImage
            else
                warn(p2.props.Skin .. " is not a valid kit skin")
            end
        end

        local t2 = {
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            Image = renderImage,
            ScaleType = Enum.ScaleType.Fit,
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        }
        local ImageTransparency = p2.props.ImageTransparency

        t2.ImageTransparency = if ImageTransparency == nil then 0 else ImageTransparency
        t2.ZIndex = p2.props.ZIndex

        for v5, v6 in t1 do
            t2[v5] = v6
        end

        local t3 = {}
        local v7 = #t3
        local v8 = p2.props[src.Children]

        if v8 then
            for v9, v10 in v8 do
                if type(v9) == "number" then
                    t3[v7 + v9] = v10
                else
                    t3[v9] = v10
                end
            end
        end

        return src.createElement("ImageLabel", t2, t3)
    end

    local t4 = {}

    for v11, v12 in t1 do
        t4[v11] = v12
    end

    local t5 = {}
    local v13 = #t5
    local v14 = p2.props[src.Children]

    if v14 then
        for v15, v16 in v14 do
            if type(v15) == "number" then
                t5[v13 + v15] = v16
            else
                t5[v15] = v16
            end
        end
    end

    return src.createElement(PlayerViewport, t4, t5)
end

return {
    KitViewport = KitViewport
}
