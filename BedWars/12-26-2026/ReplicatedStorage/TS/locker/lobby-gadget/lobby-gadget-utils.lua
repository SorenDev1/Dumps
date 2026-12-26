-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local LobbyGadgetMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "lobby-gadget", "lobby-gadget-meta").LobbyGadgetMeta

return {
    isLobbyPet = function(p1) -- line: 5
        -- upvalues: LobbyGadgetMeta (copy)
        local v1 = LobbyGadgetMeta[p1]

        if v1 ~= nil then
            v1 = v1.pet
        end

        return v1 ~= nil
    end,
    getLobbyGadgetImage = function(p2) -- line: 12
        -- upvalues: getItemMeta (copy), LobbyGadgetMeta (copy)
        local v2 = LobbyGadgetMeta[p2]
        local image = v2.image

        if image ~= "" and image then
            return v2.image
        end

        if v2.items then
            return getItemMeta(v2.items[1].itemType).image
        end
    end
}
