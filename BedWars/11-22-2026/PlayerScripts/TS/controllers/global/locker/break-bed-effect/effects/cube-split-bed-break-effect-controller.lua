-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, ColorUtil, AudioManager = out.AudioCategory, out.ColorUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, RunService, TweenService, Workspace = services.ReplicatedStorage, services.RunService, services.TweenService, services.Workspace
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "string-utils")
local TeamColorHex = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "team", "team-color-hex").TeamColorHex
local BedBreakEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "bed-break-effect", "bed-break-effect-type").BedBreakEffectType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local BreakBedEffectController = RuntimeLib.import(script, script.Parent.Parent, "break-bed-effect-controller").BreakBedEffectController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 26
        return "CubeSplitBreakEffectController"
    end,
    __index = BreakBedEffectController
})

self.__index = self

function self.new(...) -- line: 32
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 36
    -- upvalues: BedBreakEffectType (copy), BreakBedEffectController (copy)
    BreakBedEffectController.constructor(p1, BedBreakEffectType.CUBE_SPLIT)
    p1.Name = "CubeSplitBedBreakEffectController"
end

function self.KnitStart(p2) -- line: 40
    -- upvalues: BreakBedEffectController (copy)
    BreakBedEffectController.KnitStart(p2)
end

function self.onBedBreak(p3, _, p5, p6, p7) -- line: 43
    task.spawn(function() -- line: 44
        -- upvalues: p3 (copy), p5 (copy), p6 (copy), p7 (copy)
        p3:createEffect(p5, p6, p7)
    end)
end

function self.createEffect(p8, p9, p10, p11) -- line: 48
    -- upvalues: AudioCategory (copy), ColorUtil (copy), AudioManager (copy), KnitClient2 (copy), ReplicatedStorage (copy), RunService (copy), TweenService (copy), Workspace (copy), v1 (copy), TeamColorHex (copy), GameSound (copy), PlaceUtil (copy)
    local clone = ReplicatedStorage.Assets.Misc.SlicedBed:Clone()

    p8.maid:GiveTask(clone)
    p8.maid:GiveTask(task.spawn(function() -- line: 53
        -- upvalues: p10 (copy), clone (copy), ColorUtil (copy), KnitClient2 (copy), v1 (copy), TeamColorHex (copy), PlaceUtil (copy)
        local v4

        if PlaceUtil.isLobbyServer() then
            v4 = ColorUtil.hexColor(TeamColorHex.red)
        else
            v4 = KnitClient2.Controllers.TeamController:getTeamById(p10)

            if v4 ~= nil then
                v4 = v4.color
            end
        end

        if not v4 then
            return nil
        end

        local Children = clone.Pivot.Align:GetChildren()

        local function v5(p12) -- line: 69
            -- upvalues: v4 (ref), ColorUtil (copy), v1 (copy)
            if not p12:IsA("MeshPart") then
                return nil
            end

            if v1.includes(string.lower(p12.Name), "blanket") then
                p12.Color = ColorUtil.brighten(v4, 0.2)

                return nil
            end

            if v1.includes(string.lower(p12.Name), "mattress") then
                p12.Color = v4
            end
        end

        for v6, v7 in Children do
            v5(v7, v6 - 1, Children)
        end
    end))
    clone.Parent = Workspace
    clone:PivotTo(p9)
    p8.maid:GiveTask(task.spawn(function() -- line: 87
        -- upvalues: p10 (copy), clone (copy), ColorUtil (copy), KnitClient2 (copy), v1 (copy)
        local v8 = KnitClient2.Controllers.TeamController:getTeamById(p10)

        if v8 ~= nil then
            v8 = v8.color
        end

        if not v8 then
            return nil
        end

        local Children = clone.Pivot.Align:GetChildren()

        local function v9(p13) -- line: 97
            -- upvalues: v8 (ref), ColorUtil (copy), v1 (copy)
            if not p13:IsA("MeshPart") then
                return nil
            end

            if v1.includes(string.lower(p13.Name), "blanket") then
                p13.Color = ColorUtil.brighten(v8, 0.2)

                return nil
            end

            if v1.includes(string.lower(p13.Name), "mattress") then
                p13.Color = v8
            end
        end

        for v10, v11 in Children do
            v9(v11, v10 - 1, Children)
        end
    end))

    local t4 = {}

    for v12, descendant in (clone:GetDescendants()) do
        local _ = v12 - 1

        if descendant:IsA("ParticleEmitter") then
            table.insert(t4, descendant)
        end
    end

    p8.maid:GiveTask(task.spawn(function() -- line: 126
        -- upvalues: t4 (copy)
        local function v13(p14) -- line: 127
            p14.Enabled = true
            task.wait(0.1)
        end

        for v14, v15 in t4 do
            local _ = v14 - 1

            v15.Enabled = true
            task.wait(0.1)
        end
    end))
    p8.maid:GiveTask(task.delay(0.6, function() -- line: 136
        -- upvalues: p9 (copy), AudioManager (copy), RunService (copy), GameSound (copy)
        local n1 = 1
        local connection = RunService.Heartbeat:Connect(function(p15) -- line: 138
            -- upvalues: n1 (ref), p9 (copy), AudioManager (copy), GameSound (copy)
            n1 += p15

            if not (n1 >= 0.1) then
                return
            end

            local v16 = math.random() + math.random(2, 3)

            AudioManager:playAudio(GameSound.KILL_EFFECT_SLASH, {
                position = p9.Position,
                playbackSpeedMultiplier = v16
            })
            n1 = 0
        end)

        task.delay(0.9, function() -- line: 149
            -- upvalues: connection (copy)
            connection:Disconnect()
        end)
    end))
    p8.maid:GiveTask(task.delay(1.5, function() -- line: 154
        -- upvalues: p8 (copy), p9 (copy), p11 (copy), clone (copy), t4 (copy), AudioCategory (copy), AudioManager (copy), TweenService (copy), GameSound (copy)
        local function v17(p16) -- line: 155
            p16.Enabled = false

            return p16.Enabled
        end

        for v18, v19 in t4 do
            local _ = v18 - 1

            v19.Enabled = false

            local _ = v19.Enabled
        end

        for v20, child in (clone.Pivot.Align:GetChildren()) do
            local _ = v20 - 1

            if child:IsA("MeshPart") then
                child.Anchored = false
                child.CanCollide = true

                local Unit = (child.Position - p11).Unit

                Vector3.new(Unit.X, 0, Unit.Z)
            end
        end

        p8.maid:GiveTask(AudioManager:playAudio(GameSound.SPLIT_BED_BREAK_FALL_APART, {
            playbackSpeedMultiplier = 0.5,
            position = p9.Position,
            category = AudioCategory.COSMETICS
        }))
        p8.maid:GiveTask(task.delay(2.5, function() -- line: 189
            -- upvalues: clone (copy), TweenService (copy)
            local Children = clone.Pivot.Align:GetChildren()

            local function v21(p17) -- line: 191
                -- upvalues: TweenService (copy)
                if not p17:IsA("MeshPart") then
                    return nil
                end

                TweenService:Create(p17, TweenInfo.new(1), {
                    Size = Vector3.new(0, 0, 0),
                    Transparency = 1
                }):Play()
            end

            for v22, v23 in Children do
                v21(v23, v22 - 1, Children)
            end
        end))
    end))
end

KnitClient.CreateController(self.new())

return nil
