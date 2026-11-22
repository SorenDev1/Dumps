-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local starterHostPanelSettings = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "host-panel", "host-panel-settings.dto").starterHostPanelSettings
local t1 = {}

for v2, v3 in starterHostPanelSettings do
    t1[v2] = v3
end

t1.mapSaves = nil
t1.mapSaveData = nil
t1.hostPanelAuditLog = {}
t1.serverName = ""
t1.serverThumbnail = ""

return {
    CustomMatchReducer = function(p1, p2) -- CustomMatchReducer | line: 15
        -- upvalues: v1 (copy), t1 (copy)
        local v4 = if p1 == nil then t1 else p1

        if p2.type == "CustomMatchSetHostPanelAuditLog" then
            if p2.updateType == "set" then
                v4.hostPanelAuditLog = p2.hostPanelAuditLog
            else
                local t2 = {}
                local v5 = #t2
                local hostPanelAuditLog = v4.hostPanelAuditLog
                local v6 = #hostPanelAuditLog

                table.move(hostPanelAuditLog, 1, v6, v5 + 1, t2)

                local v7 = v5 + v6
                local hostPanelAuditLog2 = p2.hostPanelAuditLog

                table.move(hostPanelAuditLog2, 1, #hostPanelAuditLog2, v7 + 1, t2)
                v4.hostPanelAuditLog = t2
            end
        elseif p2.type == "CustomMatchSetMapSaves" then
            v4.mapSaves = p2.mapSaves
        elseif p2.type == "CustomMatchUpdateKit" then
            v4.disabledKits[p2.kit] = p2.value
        elseif p2.type == "CustomMatchUpdateAllKits" then
            v4.disabledKits = p2.disabledKits
        else
            if p2.type == "CustomMatchSetSettings" then
                local t3 = {}

                for v8, v9 in v4 do
                    t3[v8] = v9
                end

                for v10, v11 in p2.settings do
                    t3[v10] = v11
                end

                return t3
            end

            if p2.type == "CustomMatchUpdateSome" then
                local v12 = v1.deepCopy(v4)

                for _, v13 in v1.keys(p2.settings) do
                    v12[v13] = p2.settings[v13]
                end

                return v12
            end

            if p2.type == "CustomMatchUpdateItem" then
                v4.disabledItems[p2.item] = p2.value
            elseif p2.type == "CustomMatchUpdateAllItems" then
                v4.disabledItems = p2.disabledItems
            elseif p2.type == "CustomMatchUpdateGlobalOreGen" then
                v4.globalGenerators[p2.itemType] = p2.speedMultiplier
            elseif p2.type == "CustomMatchUpdateTeamOreGen" then
                v4.teamGenerators[p2.teamId] = p2.speedMultiplier
            elseif p2.type == "CustomMatchUpdateGeneralToggle" then
                v4.generalToggles[p2.toggle] = p2.value
            elseif p2.type == "CustomMatchSetMapSaveInfo" then
                v4.mapSaveData = p2.mapSaveData
            elseif p2.type == "CustomMatchUpdateDropdown" then
                v4.dropdowns[p2.dropdown] = p2.value
            end
        end

        return v4
    end
}
