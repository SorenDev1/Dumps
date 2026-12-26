-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ReplicatedStorage = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").ReplicatedStorage
local ClanPodiumBannerType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "lobby", "clan-podium-banner-types").ClanPodiumBannerType
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local t1 = {
    [ClanPodiumBannerType.DEFAULT] = {
        title = "Goldcrest Banner (Default)",
        iconId = images.ui.clans.clan_podium_default_icon,
        model = ReplicatedStorage.Assets.Misc.ClanPodiumBanners.Goldcrest
    },
    [ClanPodiumBannerType.ARCANE] = {
        title = "Arcane Banner",
        iconId = images.ui.clans.podium_banners.arcane_icon_id,
        model = ReplicatedStorage.Assets.Misc.ClanPodiumBanners.Arcane
    },
    [ClanPodiumBannerType.BLOODFANG] = {
        title = "Bloodfang Banner",
        iconId = images.ui.clans.podium_banners.bloodfang_icon_id,
        model = ReplicatedStorage.Assets.Misc.ClanPodiumBanners.Bloodfang
    },
    [ClanPodiumBannerType.VERDANTGUARD] = {
        title = "Verdantguard Banner",
        iconId = images.ui.clans.podium_banners.verdantguard_icon_id,
        model = ReplicatedStorage.Assets.Misc.ClanPodiumBanners.Verdantguard
    },
    [ClanPodiumBannerType.ROYALCROWN] = {
        title = "Royalcrown Banner",
        iconId = images.ui.clans.podium_banners.royalcrown_icon_id,
        model = ReplicatedStorage.Assets.Misc.ClanPodiumBanners.Royalcrown
    }
}

return {
    getClanPodiumBannerMeta = function(p1) -- getClanPodiumBannerMeta | line: 33
        -- upvalues: t1 (copy)
        return t1[p1]
    end,
    ClanPodiumBannerMeta = t1
}
