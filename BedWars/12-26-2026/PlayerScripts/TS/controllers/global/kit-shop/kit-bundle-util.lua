-- https://lua.expert

local getOwnedBundleRewards = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "bundle", "bundle-ownership").getOwnedBundleRewards

return {
    ownsKitBundleRewards = function(p1, p2) -- ownsKitBundleRewards | line: 4
        -- upvalues: getOwnedBundleRewards (copy)
        local v1 = getOwnedBundleRewards(p1, p2.Bedwars.ownedKits, p2.Bedwars.ownedKitSkins, p2.Locker)

        if #v1 > 0 then
            return #v1 == #p1.rewards
        end

        return false
    end
}
