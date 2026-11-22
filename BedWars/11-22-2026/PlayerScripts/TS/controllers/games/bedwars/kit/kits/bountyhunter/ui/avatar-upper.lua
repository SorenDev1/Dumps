-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local v2 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "bw-player-render")
local BWPlayerRender, PlayerRenderFallbackMode = v2.BWPlayerRender, v2.PlayerRenderFallbackMode
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local KitUpperViewport = RuntimeLib.import(script, script.Parent, "kit-upper-viewport").KitUpperViewport
local AvatarUpper = src.Component:extend("AvatarUpper")

function AvatarUpper.init(_) -- line: 13
end

function AvatarUpper.render(p2) -- line: 15
    -- upvalues: v1 (copy), src (copy), BWPlayerRender (copy), PlayerRenderFallbackMode (copy), images (copy), KitUpperViewport (copy)
    local v3 = v1.copy(p2.props)

    v3.store = nil
    v3.player = nil
    v3[src.Children] = nil

    if p2.props.player:IsA("Model") then
        local t1 = {
            ScaleType = "Fit",
            Image = images.ui.kit_selection.placeholders.kit_default_avatar
        }

        for v4, v5 in v3 do
            t1[v4] = v5
        end

        local t2 = {}
        local v6 = #t2
        local v7 = p2.props[src.Children]

        if v7 then
            for v8, v9 in v7 do
                if type(v8) == "number" then
                    t2[v6 + v8] = v9
                else
                    t2[v8] = v9
                end
            end
        end

        return src.createElement("ImageLabel", t1, t2)
    end

    if p2.props.store.Bedwars.othersUsingKitSkin[p2.props.player.UserId] then
        local t3 = {
            kit = p2.props.store.Bedwars.kits[p2.props.player.UserId]
        }

        for v10, v11 in v3 do
            t3[v10] = v11
        end

        local t4 = {}
        local v12 = #t4
        local v13 = p2.props[src.Children]

        if v13 then
            for v14, v15 in v13 do
                if type(v14) == "number" then
                    t4[v12 + v14] = v15
                else
                    t4[v14] = v15
                end
            end
        end

        return src.createElement(KitUpperViewport, t3, t4)
    end

    local t5 = {
        ScaleType = "Crop",
        PlayerUserId = p2.props.player.UserId,
        PlayerThumbnail = {
            Type = Enum.ThumbnailType.HeadShot,
            Size = Enum.ThumbnailSize.Size352x352
        },
        FallbackMode = PlayerRenderFallbackMode.KIT
    }

    for v16, v17 in v3 do
        t5[v16] = v17
    end

    local t6 = {}
    local v18 = #t6
    local v19 = p2.props[src.Children]

    if v19 then
        for v20, v21 in v19 do
            if type(v20) == "number" then
                t6[v18 + v20] = v21
            else
                t6[v20] = v21
            end
        end
    end

    return src.createElement(BWPlayerRender, t5, t6)
end

return {
    AvatarUpper = AvatarUpper
}
