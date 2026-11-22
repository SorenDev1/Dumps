-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local SkullCountDisplay = RuntimeLib.import(script, script.Parent, "ui", "skull-count-ui").SkullCountDisplay
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "SkullDropWeeklyEventController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 23
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 27
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "SkullDropWeeklyEventController"
    p1.settingUpTree = false
    p1.skullCount = 0
end

function self.KnitStart(p2) -- line: 33
    -- upvalues: AudioManager (copy), KnitController (copy), default (copy), GameSound (copy), PlaceUtil (copy)
    KnitController.KnitStart(p2)

    local elapsed = os.clock()
    local n1 = 0
    local t4 = {
        GameSound.SKULL_DROP_SKULL_DEPOSIT_01,
        GameSound.SKULL_DROP_SKULL_DEPOSIT_02,
        GameSound.SKULL_DROP_SKULL_DEPOSIT_03,
        GameSound.SKULL_DROP_SKULL_DEPOSIT_04
    }

    default.Client:Get("SkullCollectEffect"):Connect(function(_) -- line: 38
        -- upvalues: p2 (copy), elapsed (ref), n1 (ref), t4 (copy), AudioManager (copy), PlaceUtil (copy)
        local v3 = os.clock() - elapsed

        if PlaceUtil.isGameServer() then
            p2.skullCount += 1

            if p2.skullCountTree then
                p2:updateStacksUI()
            else
                p2:mountStacksUI()
            end
        end

        if v3 < 2 then
            n1 += 1
        else
            n1 = 0
        end

        elapsed = os.clock()
        AudioManager:playAudio(t4[math.min(3, n1) + 1], {
            volumeMultiplier = 2,
            playbackSpeedMultiplier = math.clamp(n1 / 10, 0, 1) * 0.15 + 0.95
        })
    end)
end

function self.updateStacksUI(p4) -- line: 60
    -- upvalues: src (copy), Players (copy), BedwarsImageId (copy), SkullCountDisplay (copy)
    if p4.skullCountTree then
        local skullCount = p4.skullCount
        local GRIM_REAPER_KIT_SHOULDER_BUDDY_UGC_RENDER = BedwarsImageId.GRIM_REAPER_KIT_SHOULDER_BUDDY_UGC_RENDER
        local _ = Players.LocalPlayer.Character
        local skullCountTree = p4.skullCountTree

        if skullCount == nil then
            skullCount = 0
        end

        local t6 = {
            count = skullCount,
            icon = GRIM_REAPER_KIT_SHOULDER_BUDDY_UGC_RENDER
        }

        src.update(skullCountTree, src.createElement(SkullCountDisplay, t6))
    end
end

function self.mountStacksUI(p5) -- line: 77
    -- upvalues: KnitClient (copy), src (copy), BedwarsImageId (copy), SkullCountDisplay (copy)
    if p5.settingUpTree then
        return nil
    end

    p5.settingUpTree = true

    local GRIM_REAPER_KIT_SHOULDER_BUDDY_UGC_RENDER = BedwarsImageId.GRIM_REAPER_KIT_SHOULDER_BUDDY_UGC_RENDER
    local skullCount = p5.skullCount
    local StatusInfoListController = KnitClient.Controllers.StatusInfoListController

    if skullCount == nil then
        skullCount = 0
    end

    local t7 = {
        count = skullCount,
        icon = GRIM_REAPER_KIT_SHOULDER_BUDDY_UGC_RENDER
    }

    p5.skullCountTree = StatusInfoListController:waitForSetupAddElement(src.createElement(SkullCountDisplay, t7))
end

KnitClient.CreateController(self.new())

return nil
