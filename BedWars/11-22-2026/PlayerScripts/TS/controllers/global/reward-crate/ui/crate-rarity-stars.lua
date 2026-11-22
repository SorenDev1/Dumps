-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local getCrateItemRarityMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-item", "crate-item-rarity-meta").getCrateItemRarityMeta

local function v1(p1, p2) -- line: 7
    -- upvalues: src (copy), BedwarsImageId (copy), getCrateItemRarityMeta (copy)
    local _ = p2.useState
    local v2 = getCrateItemRarityMeta(p1.Rarity)
    local t1 = {}
    local n1 = 0
    local v3 = false

    while true do
        if v3 then
            n1 += 1
        else
            v3 = true
        end

        if n1 < v2.stars then
            table.insert(t1, (src.createElement("ImageLabel", {
                SizeConstraint = "RelativeYY",
                BackgroundTransparency = 1,
                ZIndex = 11,
                Size = UDim2.fromScale(1, 1),
                Image = BedwarsImageId.STAR_SOLID
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                })
            })))
            continue
        end

        break
    end

    local t2 = {}
    local v5 = #t2

    for v6, v7 in t1 do
        t2[v5 + v6] = v7
    end

    return src.createFragment(t2)
end

return {
    CrateRarityStars = src2.new(src)(v1)
}
