-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService = services.Players, services.RunService
local WatchAttribute = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "attribute", "attribute-util").WatchAttribute
local PlayerLevelUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player-level", "player-level-util").PlayerLevelUtil
local Setting = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "settings", "settings-types").Setting
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 19
        return "GamePlayer"
    end
})

self.__index = self

function self.new(...) -- line: 24
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 28
    -- upvalues: RunService (copy)
    p1.player = p2

    if RunService:IsServer() then
        local CompletedSetup = p2:GetAttribute("CompletedSetup")

        if CompletedSetup == 0 or CompletedSetup ~= CompletedSetup or CompletedSetup == "" or not CompletedSetup then
            p2:SetAttribute("Spectator", false)
            p2:SetAttribute("CompletedSetup", true)
        end
    end
end

function self.getPlayer(p3) -- line: 39
    return p3.player
end

function self.getDisplayName(p4, p5) -- line: 42
    -- upvalues: KnitClient (copy), Players (copy), RunService (copy), Setting (copy)
    local v3 = RunService:IsClient()
    local v4 = if v3 then KnitClient.Controllers.SettingsController:getSettings() else nil
    local v5 = if p5 ~= nil then p5 elseif v4 == nil then v4 else v4[Setting.STREAMER_MODE]
    local DisguiseDisplayName = p4.player:GetAttribute("DisguiseDisplayName")
    local StreamerModeDisguise = p4.player:GetAttribute("StreamerModeDisguise")
    local v6 = v3 and v5 == false and (if StreamerModeDisguise == "" then StreamerModeDisguise else StreamerModeDisguise and KnitClient.Controllers.StreamerModeController:hasPermissionToSeeThrough())

    if v6 ~= "" and v6 then
        return p4.player.DisplayName
    end

    local v7 = if DisguiseDisplayName == "" or not DisguiseDisplayName then v5 else DisguiseDisplayName
    local v8, v9

    if v7 == "" then
        v9 = true
    elseif v7 then
        v8 = if DisguiseDisplayName ~= nil then DisguiseDisplayName else p4.player.DisplayName
        v9 = false
    else
        v9 = true
    end

    if v9 then
        return p4.player.DisplayName
    end

    if v3 then
        if Players.LocalPlayer == p4.player then
            local v10 = DisguiseDisplayName

            if DisguiseDisplayName == "" then
            elseif DisguiseDisplayName then
                if StreamerModeDisguise == "" then
                    StreamerModeDisguise = false
                end

                v10 = not StreamerModeDisguise
            end

            if v10 ~= "" and v10 then
                return DisguiseDisplayName
            end

            if v5 then
                return "Me"
            end
        else
            if DisguiseDisplayName ~= "" and DisguiseDisplayName then
                return DisguiseDisplayName
            end

            if v5 then
                return (KnitClient.Controllers.StreamerModeController:getDisplayName(p4.player))
            end
        end
    else
        if DisguiseDisplayName ~= "" and DisguiseDisplayName then
            return DisguiseDisplayName
        end

        if v5 then
            v8 = "Player"
        end
    end

    return v8
end

function self.getUsername(p6) -- line: 112
    -- upvalues: KnitClient (copy), Players (copy), RunService (copy), Setting (copy)
    local v11 = RunService:IsClient()
    local v12 = if v11 then KnitClient.Controllers.SettingsController:getSettings() else nil

    if v12 ~= nil then
        v12 = v12[Setting.STREAMER_MODE]
    end

    local DisguiseUsername = p6.player:GetAttribute("DisguiseUsername")
    local StreamerModeDisguise = p6.player:GetAttribute("StreamerModeDisguise")

    if v11 and v12 == false then
        local v13 = v12 == false and (if StreamerModeDisguise == "" then StreamerModeDisguise else StreamerModeDisguise and KnitClient.Controllers.StreamerModeController:hasPermissionToSeeThrough())

        if v13 ~= "" and v13 then
            return p6.player.Name
        end
    end

    local v14 = if DisguiseUsername == "" or not DisguiseUsername then v12 else DisguiseUsername
    local v15, v16

    if v14 == "" then
        v16 = true
    elseif v14 then
        v15 = if DisguiseUsername ~= nil then DisguiseUsername else p6.player.Name
        v16 = false
    else
        v16 = true
    end

    if v16 then
        return p6.player.Name
    end

    if v11 then
        if Players.LocalPlayer == p6.player then
            local v17 = DisguiseUsername

            if DisguiseUsername == "" then
            elseif DisguiseUsername then
                if StreamerModeDisguise == "" then
                    StreamerModeDisguise = false
                end

                v17 = not StreamerModeDisguise
            end

            if v17 ~= "" and v17 then
                return DisguiseUsername
            end

            if v12 then
                return "Me"
            end
        else
            if DisguiseUsername ~= "" and DisguiseUsername then
                return DisguiseUsername
            end

            if v12 then
                return (KnitClient.Controllers.StreamerModeController:getDisplayName(p6.player))
            end
        end
    else
        if DisguiseUsername ~= "" and DisguiseUsername then
            return DisguiseUsername
        end

        if v12 then
            v15 = "Player"
        end
    end

    return v15
end

function self.getClanTag(p7) -- line: 180
    -- upvalues: KnitClient (copy), RunService (copy), Setting (copy)
    if RunService:IsClient() then
        local v18 = KnitClient.Controllers.SettingsController:getSettings()

        if v18 ~= nil then
            v18 = v18[Setting.STREAMER_MODE]
        end

        if v18 then
            return ""
        end
    end

    local v19 = RunService:IsClient() and KnitClient.Controllers.PermissionController:hasPermission("anticheat_mod")

    if p7:isInStreamerMode() and not v19 then
        return ""
    end

    local ClanTag = p7.player:GetAttribute("ClanTag")

    if ClanTag == nil then
        ClanTag = ""
    end

    return ClanTag
end

function self.getLevel(p8) -- line: 203
    -- upvalues: KnitClient (copy), RunService (copy), PlayerLevelUtil (copy)
    local startingLevel = PlayerLevelUtil.levelSystem.startingLevel
    local PlayerLevel = p8.player:GetAttribute("PlayerLevel")

    if PlayerLevel == nil then
        PlayerLevel = startingLevel
    end

    local v20 = not not p8.player:GetAttribute("StreamerModeDisguise")
    local v21 = RunService:IsClient() and KnitClient.Controllers.StreamerModeController:hasPermissionToSeeThrough()

    if v20 and not v21 then
        return -1
    end

    if PlayerLevel ~= nil then
        startingLevel = PlayerLevel
    end

    return startingLevel
end

function self.isInGame(p9) -- line: 224
    return not p9:isSpectator()
end

function self.hasFinishedConnecting(p10) -- line: 227
    return p10.player:GetAttribute("PlayerConnected") == true
end

function self.isSpectator(p11) -- line: 230
    return p11.player:GetAttribute("Spectator") == true
end

function self.setSpectator(p12, p13) -- line: 233
    p12.player:SetAttribute("Spectator", p13)
end

function self.getTeamId(p14) -- line: 236
    return p14.player:GetAttribute("Team")
end

function self.watchTeamId(p15, p16) -- line: 239
    -- upvalues: WatchAttribute (copy)
    return WatchAttribute(p15.player, "Team", p16)
end

function self.setTeamId(p17, p18) -- line: 242
    p17.player:SetAttribute("Team", p18)
end

function self.isInStreamerMode(p19) -- line: 245
    return p19.player:GetAttribute("StreamerModeDisguise") == true
end

function self.isReady(p20) -- line: 248
    return p20.player:GetAttribute("PlayerConnected") == true
end

return {
    GamePlayer = self
}
