-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local ReplicatedStorage = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").ReplicatedStorage
local t2 = {
    PIRATE_HAT = ReplicatedStorage.Assets.Misc.PirateHat,
    ANNIVERSARY_HAT_ONE = ReplicatedStorage.Assets.Misc.ThirdAnniversary.ThirdAnniversaryHatOne,
    ANNIVERSARY_HAT_TWO = ReplicatedStorage.Assets.Misc.ThirdAnniversary.ThirdAnniversaryHatTwo,
    ANNIVERSARY_HAT_THREE = ReplicatedStorage.Assets.Misc.ThirdAnniversary.ThirdAnniversaryHatThree,
    GOLD_CROWN = ReplicatedStorage.Assets.Misc.GoldCrownWearable,
    FROSTY_HAT = ReplicatedStorage.Assets.Misc.FrostyHat,
    AERY_CROWN = ReplicatedStorage.Assets.Misc.AeryCrown,
    MAGE_HAT = ReplicatedStorage.Assets.Misc.MageHatWearable,
    LIFE_RING_HAT = ReplicatedStorage.Assets.Misc.LifeRingHat,
    LASSY_HAT = ReplicatedStorage.Assets.Misc.LassyHat,
    FARMER_HAT = ReplicatedStorage.Assets.Misc.FarmerHat,
    SHOPKEEPER_HAT = ReplicatedStorage.Assets.Misc.ShopkeeperHat,
    DOUG_HAT = ReplicatedStorage.Assets.Misc.DougHat,
    MAILMAN_HAT = ReplicatedStorage.Assets.Misc.MailManHat
}
local t1 = {}

function t1.getRandomPartyHat() -- line: 24
    -- upvalues: v1 (copy), t2 (copy)
    local v2 = v1.keys(t2)

    return t2[v2[math.random(0, #v2 - 1) + 1]]
end

return {
    PartyHatLauncherConfig = t1
}
