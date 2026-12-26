-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local t = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "t", "lib", "ts").t
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local SettingMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "settings", "settings-meta").SettingMeta
local SettingServerType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "settings", "settings-types").SettingServerType
local t1 = {}

function t1.canChangeInCurrentServer(p1) -- line: 32
    -- upvalues: PlaceUtil (copy), SettingServerType (copy)
    if p1 == nil then
        return true
    end

    local function v2(p2) -- line: 37
        -- upvalues: PlaceUtil (copy), SettingServerType (copy)
        if p2 == SettingServerType.LOBBY then
            return PlaceUtil.isLobbyServer()
        end

        if p2 == SettingServerType.GAME then
            return PlaceUtil.isGameServer()
        end
    end

    for v3, v4 in p1 do
        if v2(v4, v3 - 1, p1) then
            return true
        end
    end

    return false
end

function t1.getServerRestrictionDescription(p3) -- line: 59
    -- upvalues: SettingServerType (copy)
    local function v5(p4) -- line: 61
        -- upvalues: SettingServerType (copy)
        if p4 == SettingServerType.LOBBY then
            return "the lobby"
        end

        if p4 == SettingServerType.GAME then
            return "game servers"
        end
    end

    local v7 = table.create(#p3)

    for v8, v9 in p3 do
        local _ = v8 - 1

        if v9 == SettingServerType.LOBBY then
            v7[v8] = "the lobby"
        elseif v9 == SettingServerType.GAME then
            v7[v8] = "game servers"
        else
            v7[v8] = nil
        end
    end

    if #v7 == 0 then
        return "This setting cannot be changed on any server."
    end

    if #v7 == 1 then
        return "This setting can only be changed in " .. v7[1] .. "."
    end

    return "This setting can only be changed in " .. v7[1] .. " or " .. v7[2] .. "."
end

function t1.normalizeSliderValue(p5, p6, p7, p8) -- line: 87
    local v11 = p6 + math.round((math.clamp(p5, p6, p7) - p6) / p8) * p8
    local v12 = string.split(tostring(p8), ".")[2]

    if v12 ~= nil then
        v12 = #v12
    end

    if v12 == nil then
        v12 = 0
    end

    local v13 = 10 ^ v12

    return math.round(math.clamp(v11, p6, p7) * v13) / v13
end

function t1.getBoolean(p9) -- line: 109
    -- upvalues: t (copy)
    local v15 = if t.string(p9) then string.lower(p9) else p9
    local v16 = v15 == true

    if v16 or v15 == "true" then
        v16 = true
    end

    if v16 or v15 == 1 then
        v16 = true
    end

    if v16 or v15 == "1" then
        v16 = true
    end

    if v16 or v15 == "on" then
        v16 = true
    end

    if v16 or v15 == "yes" then
        return true
    end

    local v17 = v15 == false or v16

    if v17 or v15 == "false" then
        v17 = true
    end

    if v17 or v15 == 0 then
        v17 = true
    end

    if v17 or v15 == "0" then
        v17 = true
    end

    if v17 or v15 == "off" then
        v17 = true
    end

    return if v17 or v15 == "no" then false else nil
end

return {
    makeStarterSettings = function(_) -- line: 9
        -- upvalues: v1 (copy), SettingMeta (copy)
        local function modifySetting(p11, p12, p13) -- line: 10
            p11[p12] = p13
        end

        local v18 = v1.entries(SettingMeta)

        local function v19(p14, p15) -- line: 14
            p14[p15[1]] = p15[2].defaultValue

            return p14
        end

        local t2 = {}

        for i = 1, #v18 do
            local v20 = v18[i]
            local _ = i - 1

            t2[v20[1]] = v20[2].defaultValue
        end

        return t2
    end,
    SettingsUtil = t1
}
