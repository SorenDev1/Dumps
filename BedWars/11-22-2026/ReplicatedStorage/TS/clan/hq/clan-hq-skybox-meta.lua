-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ClanHqSkyboxType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "hq", "clan-hq-types").ClanHqSkyboxType
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local t1 = {
    [ClanHqSkyboxType.DEFAULT] = {
        title = "Clear Skies Skybox (Default)",
        iconId = images.ui.clans.clan_hq_default_icon
    },
    [ClanHqSkyboxType.VOID_SKYBOX] = {
        title = "Void Skybox",
        iconId = images.environments.skyboxes.back_texture
    }
}

return {
    getClanHqSkyboxMeta = function(p1) -- getClanHqSkyboxMeta | line: 15
        -- upvalues: t1 (copy)
        return t1[p1]
    end,
    ClanHqSkyboxMeta = t1
}
