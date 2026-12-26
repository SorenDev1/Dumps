-- https://lua.expert

local getUserDisplayName

local function renderAuditLogDescription(p1, p2) -- line: 3
    -- upvalues: getUserDisplayName (ref)
    local data = p2.data

    if data.createClan then
        return "Clan created with name: \"" .. (data.createClan.name .. "\", description: \"" .. data.createClan.description .. "\",") .. " and tag \"" .. data.createClan.tag .. "\"."
    end

    if data.infoChange then
        local infoChange = data.infoChange
        local t1 = {}
        local name = infoChange.name

        if name ~= "" and name then
            table.insert(t1, "updated name to: \"" .. infoChange.name .. "\"")
        end

        local tag = infoChange.tag

        if tag ~= "" and tag then
            table.insert(t1, "updated tag to: \"" .. infoChange.tag .. "\"")
        end

        local description = infoChange.description

        if description ~= "" and description then
            table.insert(t1, "updated description to: \"" .. infoChange.description .. "\"")
        end

        local announcement = infoChange.announcement

        if announcement ~= "" and announcement then
            table.insert(t1, "updated announcement to: \"" .. infoChange.announcement .. "\"")
        end

        local v5 = table.concat(t1, ", ")

        return string.upper((string.sub(v5, 0, 1))) .. string.sub(v5, 2) .. "."
    end

    if data.joinClan then
        return getUserDisplayName(p1, data.joinClan.acceptedByUserId) .. " joined clan."
    end

    if data.leaveClan then
        if data.leaveClan.userIdLeft == p2.performedByUserId then
            return getUserDisplayName(p1, data.leaveClan.userIdLeft) .. " left the clan."
        end

        return getUserDisplayName(p1, data.leaveClan.userIdLeft) .. " was kicked from the clan."
    end

    if data.shopPurchase then
        return "Shop item " .. data.shopPurchase.itemId .. " purchased."
    end

    if data.upgradePurchase then
        return "Upgrade " .. data.upgradePurchase.upgradeId .. " purchased."
    end

    if data.leadershipTransfer then
        return "Leadership transferred to " .. getUserDisplayName(p1, data.leadershipTransfer.newLeaderUserId) .. "."
    end

    if data.rankChange then
        return getUserDisplayName(p1, data.rankChange.targetUserId) .. (" rank changed from " .. tostring(data.rankChange.oldRank)) .. " to " .. tostring(data.rankChange.newRank)
    end

    if data.sendInvite then
        return "Invite sent to " .. getUserDisplayName(p1, data.sendInvite.toPlayer) .. "."
    end

    if not data.cancelInvite then
        return ""
    end

    if data.cancelInvite.toPlayer == p2.performedByUserId then
        return "Invite declined by " .. getUserDisplayName(p1, p2.performedByUserId)
    end

    return "Canceled invite sent to " .. getUserDisplayName(p1, data.cancelInvite.toPlayer) .. "."
end

function getUserDisplayName(p3, p4) -- line: 60
    local myClan = p3.Clans.myClan

    if myClan ~= nil then
        myClan = myClan.members[tostring(p4)] ~= nil
    end

    if myClan then
        return p3.Clans.myClan.members[tostring(p4)].offlinePlayer.displayName
    end

    return (tostring(p4))
end

local function getAuditActionDisplay(p5) -- line: 77
    if p5 == "CreateClan" then
        return "Create Clan"
    end

    if p5 == "JoinClan" then
        return "Join Clan"
    end

    if p5 == "LeaveClan" then
        return "Leave Clan"
    end

    if p5 == "ShopPurchase" then
        return "Shop Purchase"
    end

    if p5 == "UpgradePurchase" then
        return "Upgrade Purchase"
    end

    if p5 == "InfoChange" then
        return "Info Change"
    end

    if p5 == "LeadershipTransfer" then
        return "Leadership Transfer"
    end

    if p5 == "RankChange" then
        return "Rank Change"
    end

    if p5 == "MarkDeleteClan" then
        return "Mark Delete Clan"
    end

    if p5 == "CancelMarkDeleteClan" then
        return "Cancel Mark Delete Clan"
    end

    if p5 == "SendInvite" then
        return "Send Invite"
    end

    if p5 == "CancelInvite" then
        return "Cancel Invite"
    end

    if p5 == "None" then
        return "Invalid Action"
    end
end

return {
    renderAuditLogDescription = renderAuditLogDescription,
    getUserDisplayName = getUserDisplayName,
    getAuditActionDisplay = getAuditActionDisplay
}
