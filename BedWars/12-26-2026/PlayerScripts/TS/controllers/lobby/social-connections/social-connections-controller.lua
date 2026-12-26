-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager, ImageId, preloadImages = out.AudioCategory, out.AudioManager, out.ImageId, out.preloadImages
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, PolicyService = services.Players, services.PolicyService
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 21
        return "SocialConnectionsController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 27
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 31
    -- upvalues: KnitController (copy), default (copy)
    KnitController.constructor(p1)
    p1.Name = "SocialConnectionsController"
    p1.remotes = default.Client:GetNamespace("SocialConnections")
    p1.policyDiscordAllowed = false
    p1.completed = false
end

function self.KnitStart(p2) -- line: 38
    -- upvalues: RuntimeLib (copy), ImageId (copy), preloadImages (copy), Players (copy), PolicyService (copy), KnitController (copy)
    KnitController.KnitStart(p2)
    RuntimeLib.Promise.defer(function() -- line: 41
        -- upvalues: p2 (copy), Players (copy), PolicyService (copy)
        p2.policyDiscordAllowed = table.find(PolicyService:GetPolicyInfoForPlayerAsync(Players.LocalPlayer).AllowedExternalLinkReferences, "Discord") ~= nil
    end)
    p2.remotes:WaitFor("GetSocialConnections"):andThen(function(p3) -- line: 45
        -- upvalues: p2 (copy)
        local v4 = p3:CallServer()

        if v4 then
            p2:updateSocialConnectionsReducer(v4)
        end
    end)
    p2.remotes:WaitFor("SocialConnectionsUpdate"):andThen(function(p4) -- line: 53
        -- upvalues: p2 (copy)
        p4:Connect(function(p5) -- line: 54
            -- upvalues: p2 (copy)
            p2:updateSocialConnectionsReducer(p5)
        end)
    end)
    preloadImages({
        ImageId.CHECK_CIRCLE_SOLID,
        ImageId.UNLOCK_SOLID
    })
end

self.getJoinedGroupStatus = RuntimeLib.async(function(p6) -- line: 61
    -- upvalues: RuntimeLib (copy)
    local VerifyJoinedGroup = p6.remotes:WaitFor("VerifyJoinedGroup")

    local function v6(p7) -- line: 63
        -- upvalues: p6 (copy)
        local v7 = p7:CallServer()

        if v7 == nil then
            return false
        end

        p6:updateJoinedGroupStore(v7)

        return v7
    end

    return RuntimeLib.await(VerifyJoinedGroup:andThen(v6))
end)

function self.updateSocialConnectionsReducer(_, p9) -- line: 73
    -- upvalues: ClientStore (copy)
    ClientStore:dispatch({
        type = "SocialConnectionsSetAll",
        supportTasks = p9.supportTasks,
        connections = p9.connections
    })
end

function self.updateJoinedGroupStore(p10, p11) -- line: 80
    -- upvalues: AudioManager (copy), ClientStore (copy), GameSound (copy)
    if ClientStore:getState().SocialConnections.supportTasks.joinedGroup ~= p11 then
        return nil
    end

    if p11 == true then
        AudioManager:playAudio(GameSound.INFO_NOTIFICATION)
    end

    ClientStore:dispatch({
        type = "SetSomeSupportTasks",
        supportTasks = {
            joinedGroup = p11
        }
    })

    if p10:isSocialConnectionsCompleted() then
        p10:giveCompletedReward()
    end
end

function self.updateDiscordStore(p12, p13) -- line: 97
    -- upvalues: ClientStore (copy)
    ClientStore:dispatch({
        type = "SetSomeConnections",
        connections = {
            discord = {
                verificationCode = p13.verificationCode,
                validated = p13.validated,
                legacyDiscordVerification = p13.legacyDiscordVerification
            }
        }
    })

    if p12:isSocialConnectionsCompleted() then
        p12:giveCompletedReward()
    end
end

function self.isSocialConnectionsCompleted(_, p15) -- line: 112
    -- upvalues: v1 (copy), ClientStore (copy)
    local supportTasks, connections

    if p15 then
        supportTasks = p15.supportTasks
        connections = p15.connections
    else
        local SocialConnections = ClientStore:getState().SocialConnections

        supportTasks = SocialConnections.supportTasks
        connections = SocialConnections.connections
    end

    local v8 = v1.values(supportTasks)

    local function v9(p16) -- line: 124
        return p16 == true
    end

    local v10 = true

    for v11, v12 in v8 do
        local _ = v11 - 1

        if v12 ~= true then
            v10 = false
            break
        end
    end

    local v13 = v1.values(connections)

    local function v14(p17) -- line: 138
        return p17.validated == true
    end

    local v15 = true

    for v16, v17 in v13 do
        local _ = v16 - 1

        if v17.validated ~= true then
            v15 = false
            break
        end
    end

    return v10 and v15
end

function self.giveCompletedReward(p18) -- line: 153
    -- upvalues: AudioCategory (copy), AudioManager (copy), GameSound (copy)
    AudioManager:playAudio(GameSound.BEDWARS_UPGRADE_SUCCESS, {
        category = AudioCategory.UI
    })
    p18.completed = true
end

KnitClient.CreateController(self.new())

return nil
