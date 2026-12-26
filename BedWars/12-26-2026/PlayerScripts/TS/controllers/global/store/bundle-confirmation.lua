-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "bundle", "bundle-meta")
local BundleMeta, isBundleAvailable = v1.BundleMeta, v1.isBundleAvailable
local getOwnedBundleRewards = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "bundle", "bundle-ownership").getOwnedBundleRewards
local RewardUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward", "reward-utils").RewardUtils
local showBundleWarning, confirmBundlePurchase

local function confirmBundlePurchase2(p1, p2) -- line: 13
    -- upvalues: Players (copy), ClientStore (copy), BundleMeta (copy), isBundleAvailable (copy), getOwnedBundleRewards (copy), RewardUtils (copy), showBundleWarning (ref), confirmBundlePurchase (ref)
    local v2 = BundleMeta[p1]
    local v3 = isBundleAvailable(v2)

    if v3 then
        local Attribute = Players.LocalPlayer:GetAttribute("Purchased" .. p1)

        if Attribute == 0 then
            Attribute = false
        elseif Attribute ~= Attribute or Attribute == "" then
            Attribute = false
        end

        v3 = not Attribute
    end

    if not v3 then
        return nil
    end

    local v4 = ClientStore:getState()
    local Bedwars, Locker = v4.Bedwars, v4.Locker
    local v5 = getOwnedBundleRewards(v2, Bedwars.ownedKits, Bedwars.ownedKitSkins, Locker)

    if #v5 == 0 then
        return p2()
    end

    if #v5 == #v2.rewards then
        return nil
    end

    local v6

    if #v5 <= 3 then
        local function v7(p3) -- line: 38
            -- upvalues: RewardUtils (copy)
            return RewardUtils.getRewardName(p3)
        end

        local v9 = table.create(#v5)

        for v10, v11 in v5 do
            local _ = v10 - 1

            v9[v10] = RewardUtils.getRewardName(v11)
        end

        v6 = table.concat(v9, ", ")
    end

    local showBundleWarning2 = showBundleWarning

    showBundleWarning2(#v5, #v2.rewards, function() -- line: 52
        -- upvalues: p1 (copy), p2 (copy), v2 (copy), v5 (copy), Players (copy), ClientStore (copy), isBundleAvailable (copy), getOwnedBundleRewards (copy), confirmBundlePurchase (ref)
        local v12 = isBundleAvailable(v2)

        if v12 then
            local Attribute = Players.LocalPlayer:GetAttribute("Purchased" .. p1)

            if Attribute == 0 then
                Attribute = false
            elseif Attribute ~= Attribute or Attribute == "" then
                Attribute = false
            end

            v12 = not Attribute
        end

        if v12 then
            local v13 = ClientStore:getState()

            if #getOwnedBundleRewards(v2, v13.Bedwars.ownedKits, v13.Bedwars.ownedKitSkins, v13.Locker) == #v5 then
                p2()

                return
            end

            task.defer(function() -- line: 59
                -- upvalues: p1 (copy), p2 (copy), confirmBundlePurchase (ref)
                return confirmBundlePurchase(p1, p2)
            end)
        end

        return nil
    end, nil, v6)
end

confirmBundlePurchase = confirmBundlePurchase2

function showBundleWarning(p4, p5, p6, p7, p8) -- line: 67
    -- upvalues: Flamework (copy), BedwarsAppIds (copy)
    local v14 = p5 - p4
    local v15 = if p7 == "" or not p7 then "You already own" else "<b>" .. p7 .. "</b> already owns"
    local v16 = if p8 == nil then tostring(p4) .. " of the " .. tostring(p5) .. " rewards" else p8

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.CONFIRMATION_MODAL, {
        Title = "Already Owned Rewards",
        Body = v15 .. (" <b>" .. v16 .. "</b>.\n\n") .. ((p7 == "" or not p7) and "You" or "They") .. " will only receive the remaining <b>" .. tostring(v14) .. " " .. (v14 == 1 and "reward" or "rewards") .. "</b>. The bundle price stays the same.",
        TextBodyProps = {
            TextWrapped = true
        },
        PrimaryBtnProps = {
            Text = (p7 == "" or not p7) and "CONTINUE" or "GIFT ANYWAY"
        },
        SecondaryBtnProps = {
            Text = "CANCEL"
        },
        OnPrimaryBtnClick = p6
    })
end

return {
    confirmBundlePurchase = confirmBundlePurchase2,
    showBundleWarning = showBundleWarning
}
