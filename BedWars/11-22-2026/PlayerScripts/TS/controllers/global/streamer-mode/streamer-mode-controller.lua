-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, RunService = services.CollectionService, services.Players, services.RunService
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "custom-match", "custom-match-role")
local CustomMatchRole, CustomMatchRoleAttribute = v1.CustomMatchRole, v1.CustomMatchRoleAttribute
local PlayerEntity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entities", "player-entity").PlayerEntity
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local getBedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").getBedwarsKitMeta
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local Setting = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "settings", "settings-types").Setting
local getPrimaryActiveKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "kit-util").getPrimaryActiveKit
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local NametagController = RuntimeLib.import(script, script.Parent.Parent, "nametag", "nametag-controller").NametagController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 28
        return "StreamerModeController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 34
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 38
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "StreamerModeController"
    p1.isActive = false
end

function self.KnitStart(p2) -- line: 43
    -- upvalues: KnitClient2 (copy), ClientSyncEvents (copy), KnitController (copy), Setting (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.SettingChanged:connect(function(p3) -- line: 45
        -- upvalues: p2 (copy), KnitClient2 (copy), Setting (copy)
        if p3.setting ~= Setting.STREAMER_MODE then
            return nil
        end

        local v4 = KnitClient2.Controllers.SettingsController:getSettings()

        if v4 ~= nil then
            v4 = v4[Setting.STREAMER_MODE]
        end

        if v4 then
            p2:activate()
        else
            p2:deactivate()
        end
    end)
    KnitClient2.Controllers.SettingsController:waitForSettingsAsync():andThen(function(p4) -- line: 62
        -- upvalues: p2 (copy), Setting (copy)
        if p4[Setting.STREAMER_MODE] then
            p2:activate()
        end
    end)
end

function self.inStreamerMode(_) -- line: 70
    -- upvalues: KnitClient (copy), Setting (copy)
    local v5 = KnitClient.Controllers.SettingsController:getSetting(Setting.STREAMER_MODE)

    if v5 == nil then
        v5 = false
    end

    return v5
end

function self.getDisplayName(_, p7) -- line: 77
    -- upvalues: KnitClient2 (copy), ClientStore (copy), getBedwarsKitMeta (copy), MatchState (copy), getPrimaryActiveKit (copy), PlaceUtil (copy)
    local name = getBedwarsKitMeta((getPrimaryActiveKit(p7))).name

    if not PlaceUtil.isGameServer() then
        return name
    end

    local v7 = if KnitClient2.Controllers.MatchController:getMatchState() == MatchState.PRE then "Player" else name
    local v8 = KnitClient2.Controllers.TeamController:getPlayerTeam(p7)

    if v8 ~= nil then
        v8 = v8.id
    end

    if v8 == nil then
        v8 = ""
    end

    local v9 = v7 .. "-" .. v8
    local startTime = ClientStore:getState().Game.startTime
    local v10 = Random.new(startTime + p7.UserId)

    return v9 .. tostring(v10:NextInteger(0, 9)) .. tostring(v10:NextInteger(0, 9))
end

function self.hasPermissionToSeeThrough(_) -- line: 104
    -- upvalues: KnitClient2 (copy), Players (copy), RunService (copy), CustomMatchRole (copy), CustomMatchRoleAttribute (copy)
    if RunService:IsStudio() then
        return false
    end

    local anticheat_mod = KnitClient2.Controllers.PermissionController:hasPermission("anticheat_mod")
    local v11 = Players.LocalPlayer:GetAttribute(CustomMatchRoleAttribute) == CustomMatchRole.COHOST or Players.LocalPlayer:GetAttribute(CustomMatchRoleAttribute) == CustomMatchRole.HOST

    return anticheat_mod or v11
end

function self.activate(p9) -- line: 113
    p9:updateNametags(true)
    p9.isActive = true
end

function self.deactivate(p10) -- line: 117
    p10:updateNametags(false)
    p10.isActive = false
end

function self.updateNametags(_, _) -- line: 121
    -- upvalues: RuntimeLib (copy), CollectionService (copy), PlayerEntity (copy), EntityUtil (copy), NametagController (copy)
    local entity = CollectionService:GetTagged("entity")

    local function v12(p13) -- line: 123
        -- upvalues: RuntimeLib (copy), PlayerEntity (copy), EntityUtil (copy), NametagController (copy)
        local v13 = EntityUtil:getEntity(p13)

        if not RuntimeLib.instanceof(v13, PlayerEntity) then
            return nil
        end

        local v14 = v13:getPlayer()
        local DisguiseDisplayName = v14:GetAttribute("DisguiseDisplayName")

        if DisguiseDisplayName == "" or not DisguiseDisplayName then
            v13:setNametag((NametagController:getNewNametagTextForPlayer(v14)))
        end
    end

    for v15, v16 in entity do
        v12(v16, v15 - 1, entity)
    end
end

KnitClient.CreateController(self.new())

return nil
