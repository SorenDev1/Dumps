-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Reflect = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Reflect
local t = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "t", "lib", "ts").t
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, ComponentUtil = out.ColorUtil, out.ComponentUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local out2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "components", "out")
local BaseComponent, Component = out2.BaseComponent, out2.Component
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-group-meta")
local QueueGroupMeta, getQueueGroupMeta = v1.QueueGroupMeta, v1.getQueueGroupMeta
local QueueGroupType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-group-type").QueueGroupType
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local PlayerLevelUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player-level", "player-level-util").PlayerLevelUtil
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local NpcSpawnComponent = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "components", "npc-spawn-component").NpcSpawnComponent
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 27
        return "QueueComponent"
    end,
    __index = BaseComponent
})

self.__index = self

function self.new(...) -- line: 33
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 37
    -- upvalues: BaseComponent (copy)
    BaseComponent.constructor(p1, ...)
end

function self.onStart(p2) -- line: 40
    -- upvalues: RunService (copy)
    if not p2.instance:IsA("BasePart") then
        error("Any instance with BedwarsQueue tag must be a BasePart")
    end

    if RunService:IsClient() then
        p2:setupClient(p2.instance)
    elseif RunService:IsServer() then
        p2:setupServer(p2.instance)
    end
end

function self.setupClient(_, p4) -- line: 50
    -- upvalues: ColorUtil (copy), ComponentUtil (copy), KnitClient (copy), QueueGroupMeta (copy), getQueueMeta (copy), QueueType (copy), PlayerLevelUtil (copy), Theme (copy), PlaceUtil (copy), NpcSpawnComponent (copy)
    local QueueSelectionMenu = p4:GetAttribute("QueueSelectionMenu")
    local npcDisplay, npcDisplay2

    if QueueSelectionMenu ~= 0 and QueueSelectionMenu == QueueSelectionMenu and QueueSelectionMenu ~= "" and QueueSelectionMenu then
        local v4 = QueueGroupMeta[p4.Name]

        if not v4 then
            return nil
        end

        npcDisplay = v4.npcDisplay

        if npcDisplay ~= nil then
            npcDisplay = npcDisplay.title
        end

        if npcDisplay == nil then
            npcDisplay = v4.title
        end

        npcDisplay2 = v4.npcDisplay

        if npcDisplay2 ~= nil then
            npcDisplay2 = npcDisplay2.subtitle
        end

        if npcDisplay2 == nil then
            npcDisplay2 = ""
        end
    else
        local v5 = getQueueMeta(p4.Name)

        if PlaceUtil.isStaging() and p4.Name == QueueType.BEDWARS_TO4 then
            p4.Name = QueueType.BEDWARS_TEST
            v5 = getQueueMeta(p4.Name)
        end

        if not v5 then
            error("\"" .. p4.Name .. "\" is not a valid queue type (" .. p4:GetFullName() .. ")")
        end

        local v6 = v5.disabled ~= nil and v5.disabled

        npcDisplay2 = v5.disabledMessage

        if npcDisplay2 == "" or not npcDisplay2 then
            npcDisplay2 = "QUEUE DISABLED"
        end

        local v7 = KnitClient.Controllers.PlayerLevelController:isBeginner()
        local v8 = v5.beginnerQueue ~= true and not not v7

        npcDisplay = v5.title

        if not v6 then
            npcDisplay2 = "Teams of " .. tostring(v5.queueSize.max)
        end

        local eventText = v5.eventText

        if eventText ~= "" and eventText then
            npcDisplay2 = v5.eventText
        end

        if v8 then
            npcDisplay2 = "<font color=\"" .. ColorUtil.richTextColor(Theme.mcRed) .. "\">LOCKED (LVL " .. tostring(PlayerLevelUtil.BEGINNER_LEVEL) .. " REQUIRED)</font>"
        end
    end

    local v10 = ComponentUtil:getComponent(p4, NpcSpawnComponent)

    if v10 ~= nil then
        v10:setNametag(npcDisplay, npcDisplay2)
    end
end

function self.setupServer(_, p6) -- line: 114
    -- upvalues: ComponentUtil (copy), getQueueGroupMeta (copy), QueueGroupType (copy), getQueueMeta (copy), NpcSpawnComponent (copy)
    local v11 = getQueueMeta(p6.Name)

    if not v11 then
        if QueueGroupType[p6.Name] == nil then
            return nil
        end

        v11 = getQueueMeta(getQueueGroupMeta(p6.Name).queues[1])
    end

    local t4 = {}
    local npcConfig = v11.npcConfig

    if type(npcConfig) == "table" then
        for v12, v13 in npcConfig do
            t4[v12] = v13
        end
    end

    ComponentUtil:addComponent(p6, NpcSpawnComponent, t4)
end

Reflect.defineMetadata(self, "identifier", "shared/components/queue-component@QueueComponent")
Reflect.defineMetadata(self, "flamework:implements", { "$:flamework@OnStart" })
Reflect.decorate(self, "$c:init@Component", Component, {
    {
        tag = "BedwarsQueue",
        attributes = {},
        instanceGuard = t.instanceIsA("BasePart")
    }
})

return {
    default = self
}
