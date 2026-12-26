-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService = services.Players, services.RunService
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local AchievementsMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "achievement", "achievement-meta").AchievementsMeta
local AchievementRankMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "achievement", "achievement-rank").AchievementRankMeta
local AchievementUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "achievement", "achievement-util").AchievementUtil
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local AchievementNotification = RuntimeLib.import(script, script.Parent, "ui", "achievement-notification").AchievementNotification
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 27
        return "AchievementController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 33
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 37
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "AchievementController"
    p1.lastNotifTime = 0
    p1.notifDelay = 3.5
end

function self.KnitStart(p2) -- line: 43
    -- upvalues: Flamework (copy), KnitClient2 (copy), v1 (copy), Players (copy), RunService (copy), KnitController (copy), ClientStore (copy), BedwarsAppIds (copy), AchievementsMeta (copy), AchievementRankMeta (copy), default2 (copy), GameSound (copy)
    KnitController.KnitStart(p2)

    local PreloadController = KnitClient2.Controllers.PreloadController
    local t4 = {
        sounds = {
            GameSound.ACHIEVEMENT_UNLOCK_COMMON,
            GameSound.ACHIEVEMENT_UNLOCK_RARE,
            GameSound.ACHIEVEMENT_UNLOCK_EPIC,
            GameSound.ACHIEVEMENT_UNLOCK_LEGENDARY
        }
    }
    local t5 = {}
    local v4 = #t5
    local v5 = v1.values(AchievementsMeta)

    local function v6(p3) -- line: 53
        local icon = p3.icon

        if icon ~= nil then
            icon = icon.image
        end

        return icon
    end

    local t6 = {}
    local n1 = 0

    for v7, v8 in v5 do
        local _ = v7 - 1
        local icon = v8.icon

        if icon ~= nil then
            icon = icon.image
        end

        if icon ~= nil then
            n1 += 1
            t6[n1] = icon
        end
    end

    local v9 = #t6

    table.move(t6, 1, v9, v4 + 1, t5)

    local v10 = v4 + v9
    local v11 = v1.values(AchievementRankMeta)

    local function v12(p4) -- line: 75
        return p4.background
    end

    local t7 = {}
    local n2 = 0

    for v13, v14 in v11 do
        local _ = v13 - 1
        local background = v14.background

        if background ~= nil then
            n2 += 1
            t7[n2] = background
        end
    end

    local v15 = #t7

    table.move(t7, 1, v15, v10 + 1, t5)

    local v16 = v10 + v15
    local v17 = v1.values(AchievementRankMeta)

    local function v18(p5) -- line: 93
        return p5.frame
    end

    local t8 = {}
    local n3 = 0

    for v19, v20 in v17 do
        local _ = v19 - 1
        local frame = v20.frame

        if frame ~= nil then
            n3 += 1
            t8[n3] = frame
        end
    end

    table.move(t8, 1, #t8, v16 + 1, t5)
    t4.imageIds = t5
    PreloadController:runPreload(t4)
    default2.Client:Get("AchievementsUpdate"):Connect(function(p6) -- line: 111
        -- upvalues: Players (copy), ClientStore (copy), default2 (copy)
        ClientStore:dispatch({
            type = "LobbySetAchievements",
            achievements = p6.achievements
        })
        default2.Client:Get("RequestProfileData"):CallServerAsync(Players.LocalPlayer):andThen(function(p7) -- line: 117
            -- upvalues: ClientStore (copy)
            if p7 then
                ClientStore:dispatch({
                    type = "LobbySetProfileData",
                    profileData = p7
                })
            end
        end)
    end)
    default2.Client:Get("AchievementUnlocked"):Connect(function(p8) -- line: 127
        -- upvalues: p2 (copy), RunService (copy)
        if tick() - p2.lastNotifTime >= p2.notifDelay then
            p2:playUnlockNotification(p8.id)
            p2.lastNotifTime = tick()
        else
            local connection

            connection = RunService.Heartbeat:Connect(function() -- line: 134
                -- upvalues: p8 (copy), connection (ref), p2 (copy)
                if not (tick() - p2.lastNotifTime >= p2.notifDelay) then
                    return
                end

                p2:playUnlockNotification(p8.id)
                p2.lastNotifTime = tick()
                connection:Disconnect()
            end)
        end
    end)
    default2.Client:Get("OpenAchievementApp"):Connect(function() -- line: 144
        -- upvalues: Flamework (copy), BedwarsAppIds (copy)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.ACHIEVEMENTS, {})
    end)
end

function self.playUnlockNotification(p9, p10) -- line: 148
    -- upvalues: default (copy), AudioManager (copy), src2 (copy), Players (copy), AchievementRankMeta (copy), AchievementUtil (copy), GameSound (copy), AchievementNotification (copy)
    local ACHIEVEMENT_UNLOCK_COMMON = GameSound.ACHIEVEMENT_UNLOCK_COMMON
    local v21 = AchievementUtil.getMeta(p10)

    if v21.rank then
        ACHIEVEMENT_UNLOCK_COMMON = AchievementRankMeta[v21.rank].sound
    end

    AudioManager:playAudio(ACHIEVEMENT_UNLOCK_COMMON)

    local v22 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

    if not v22 then
        default.Warn("[AchievementController] PlayerGui was not available after 5 seconds.")

        return nil
    end

    local v23 = src2.mount(src2.createElement(AchievementNotification, {
        Id = p10
    }), v22)

    task.delay(p9.notifDelay, function() -- line: 163
        -- upvalues: v23 (copy), src2 (copy)
        src2.unmount(v23)
    end)
end

KnitClient.CreateController(self.new())

return nil
