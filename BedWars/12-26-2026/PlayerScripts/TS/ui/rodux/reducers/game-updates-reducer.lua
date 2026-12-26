-- https://lua.expert

local t1 = {
    latestRelease = nil,
    updates = {}
}

return {
    GameUpdatesReducer = function(p1, p2) -- GameUpdatesReducer | line: 6
        -- upvalues: t1 (copy)
        local v1 = if p1 == nil then t1 else p1
        local t2 = {}

        for v2, v3 in v1 do
            t2[v2] = v3
        end

        local _type = p2.type

        if _type == "GameUpdatesSetAll" then
            t2.updates = p2.updates
            t2.latestRelease = p2.latestRelease
            t2.latestReleaseBG = p2.latestReleaseBG
        elseif _type == "AddUIAlerts" then
            local t3 = {}
            local uiAlerts = v1.uiAlerts

            if type(uiAlerts) == "table" then
                for v4, v5 in uiAlerts do
                    t3[v4] = v5
                end
            end

            local uiAlerts2 = p2.uiAlerts

            if type(uiAlerts2) == "table" then
                for v6, v7 in uiAlerts2 do
                    t3[v6] = v7
                end
            end

            t2.uiAlerts = t3
        elseif _type == "ConfirmUIAlert" then
            local uiAlerts = t2.uiAlerts

            if uiAlerts ~= nil then
                uiAlerts = uiAlerts[p2.uiAlert]
            end

            if uiAlerts then
                local amount = p2.amount

                if amount ~= 0 and amount == amount and amount then
                    uiAlerts.alerts = math.max(uiAlerts.alerts - p2.amount, 0)

                    return t2
                end

                uiAlerts.alerts = 0

                return t2
            end
        end

        return t2
    end
}
