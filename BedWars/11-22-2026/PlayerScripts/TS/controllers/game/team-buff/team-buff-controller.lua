-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, AudioManager = out.ColorUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, RunService = services.CollectionService, services.Players, services.ReplicatedStorage, services.RunService
local Workspace = services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local teamBuffMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "snake-shrine-buff", "team-buff-meta").teamBuffMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 26
        return "TeamBuffController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 32
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 36
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "TeamBuffController"
end

function self.KnitStart(p2) -- line: 40
    -- upvalues: Flamework (copy), ColorUtil (copy), AudioManager (copy), KnitClient (copy), Players (copy), ClientSyncEvents (copy), KnitController (copy), EntityUtil (copy), teamBuffMeta (copy), BedwarsImageId (copy), default (copy), GameSound (copy), Theme (copy)
    KnitController.KnitStart(p2)
    default.Client:Get("TeamBuffApplied"):Connect(function(p3) -- line: 42
        -- upvalues: p2 (copy), Flamework (copy), ColorUtil (copy), AudioManager (copy), KnitClient (copy), Players (copy), ClientSyncEvents (copy), EntityUtil (copy), teamBuffMeta (copy), BedwarsImageId (copy), GameSound (copy), Theme (copy)
        ClientSyncEvents.TeamBuffApplied:fire(p3.teamId, p3.teamBuff)

        local v3 = KnitClient.Controllers.TeamController:getPlayerTeam(Players.LocalPlayer)
        local v4 = teamBuffMeta[p3.teamBuff]

        if not v3 or v3.id ~= p3.teamId then
            return
        end

        local v5 = if p3.user then "<font color=\"" .. ColorUtil.richTextColor(Theme.mcAqua) .. "\"><b>" .. p3.user.DisplayName .. "</b></font> prayed to the Snake Shrine for <font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(137, 246, 146)) .. "\"><b>" .. v4.displayName .. "</b></font>!" else ""
        local description = v4.description
        local v6, t4, image

        if description ~= "" and description then
            v6 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController")
            t4 = {}
            image = v4.image

            if image == nil then
                image = BedwarsImageId.SNAKE_ICON
            end

            t4.image = image
            t4.message = v5
            v6:sendInfoNotification(t4)
        end

        local v7 = EntityUtil:getLocalPlayerEntity()

        if v4.applyVisualEffect and v7 then
            p2:playBlessEffect(v7)
            AudioManager:playAudio(GameSound.SNAKE_BUFF)
        end
    end)
end

function self.playBlessEffect(_, p5) -- line: 72
    -- upvalues: CollectionService (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy)
    local clone = ReplicatedStorage.Assets.Effects.SnakeBless:Clone()

    CollectionService:AddTag(clone, "FirstPersonHidden")
    clone:PivotTo(p5:getInstance():GetPrimaryPartCFrame())
    task.delay(0.2, function() -- line: 77
        -- upvalues: p5 (copy), clone (copy), RunService (copy), Workspace (copy)
        clone.Parent = Workspace

        local Descendants = clone:GetDescendants()

        local function v8(p6) -- line: 80
            if p6:IsA("Beam") then
                p6.Enabled = true
            end
        end

        for v9, v10 in Descendants do
            local _ = v9 - 1

            if v10:IsA("Beam") then
                v10.Enabled = true
            end
        end

        local v11 = tick() + 1
        local connection

        connection = RunService.Heartbeat:Connect(function() -- line: 90
            -- upvalues: v11 (copy), connection (ref), p5 (copy), clone (copy)
            if tick() > v11 then
                clone:Destroy()
                connection:Disconnect()
            end

            if tick() < v11 then
                clone:PivotTo(p5:getInstance():GetPrimaryPartCFrame())
            end
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
