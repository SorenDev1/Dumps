-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioManager, AudioCategory = out.AudioManager, out.AudioCategory
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local SharedSyncEvents = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-sync-events").SharedSyncEvents
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "SparklerController"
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
    p1.Name = "SparklerController"
    p1.sparklers = {}
end

function self.KnitStart(p2) -- line: 32
    -- upvalues: RuntimeLib (copy), AudioManager (copy), AudioCategory (copy), KnitController (copy), ItemType (copy), SharedSyncEvents (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    SharedSyncEvents.HandItemRendered:connect(function(p3) -- line: 34
        -- upvalues: p2 (copy), AudioManager (copy), AudioCategory (copy), ItemType (copy), GameSound (copy)
        if not p3.tool or p3.itemType ~= ItemType.SPARKLER or p2.sparklers[p3.tool] ~= nil then
            return
        end

        p2.sparklers[p3.tool] = true

        local connection

        connection = p3.tool.Destroying:Connect(function() -- line: 43
            -- upvalues: p3 (copy), connection (ref), p2 (copy)
            p2.sparklers[p3.tool] = nil
            connection:Disconnect()
        end)

        local v3 = p2:updateBurnedParts(p3.tool)

        if not v3 or v3:FindFirstChildOfClass("AudioPlayer") then
            return nil
        end

        AudioManager:createAudioPlayer(GameSound.SPARKLER_LOOP, {
            rollOffMinDistance = 40,
            rollOffMaxDistance = 80,
            volume = 0.9,
            play = true,
            playbackSpeed = 1,
            looping = true,
            category = AudioCategory.EFFECTS,
            parent = v3
        })
    end)
    task.spawn(function() -- line: 66
        -- upvalues: p2 (copy), RuntimeLib (copy)
        while RuntimeLib.Promise.delay(1):await() do
            for v4 in p2.sparklers do
                p2:updateBurnedParts(v4)
            end
        end
    end)
end

function self.updateBurnedParts(_, p5) -- line: 78
    local Handle = p5:FindFirstChild("Handle")

    if Handle ~= nil then
        Handle = Handle:FindFirstChild("Inside")
    end

    local LifeTime = p5:GetAttribute("LifeTime")

    if LifeTime == nil then
        LifeTime = 0
    end

    local v5 = LifeTime / 100 * 14
    local Handle2 = p5:FindFirstChild("Handle")

    if Handle2 ~= nil then
        Handle2 = Handle2:FindFirstChild("EffectAttachment")
    end

    if not Handle then
        return nil
    end

    local n1 = 1
    local v6 = false

    while true do
        if v6 then
            n1 += 1
        else
            v6 = true
        end

        if not (n1 <= 14 - v5) then
            break
        end

        if Handle ~= nil then
            local v7 = Handle:FindFirstChild("P" .. tostring(n1))

            if v7 ~= nil then
                v7:Destroy()
            end
        end
    end

    local v8 = Handle:FindFirstChild("P" .. tostring(n1))

    if v8 then
        Handle2.WorldPosition = v8.Position

        local Descendants = Handle2:GetDescendants()

        local function v9(p6) -- line: 123
            if p6:IsA("ParticleEmitter") or p6:IsA("Trail") then
                p6.Enabled = true
            end
        end

        for v10, v11 in Descendants do
            local _ = v10 - 1

            if v11:IsA("ParticleEmitter") or v11:IsA("Trail") then
                v11.Enabled = true
            end
        end
    end

    return Handle2
end

KnitClient.CreateController(self.new())

return nil
