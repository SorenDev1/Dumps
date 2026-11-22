-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, TweenService = services.Players, services.ReplicatedStorage, services.RunService, services.TweenService
local Workspace = services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local BannerConnection = ReplicatedStorage.Assets.Effects.BannerConnection
local v1 = TweenInfo.new(0.33, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut, 1e999, true)
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 25
        return "LifeStealController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 31
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 35
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "LifeStealController"
    p1.playerBeamMap = {}
    p1.hitTimeMap = {}
end

function self.KnitStart(p2) -- line: 41
    -- upvalues: KnitController (copy), default2 (copy)
    KnitController.KnitStart(p2)
    p2:beamCleanupTicker()
    default2.Client:OnEvent("LifeStealHit", function(p3, p4, p5, p6) -- line: 44
        -- upvalues: p2 (copy)
        p2:playRegenEffect(p3, p4, {
            extraBeams = if p6 == nil then p6 else p6.beamColors
        })
        p2:playRegenSound(p3, p5, if p6 == nil then p6 else p6.volumeMultiplier)
    end)
end

function self.playRegenEffect(p7, p8, p9, p10) -- line: 66
    -- upvalues: default (copy), TweenService (copy), Workspace (copy), BannerConnection (copy), v1 (copy)
    if not p7:isLocal(p8) and not p7:isLocal(p9) and not (if p10 == nil then p10 else p10.skipLocalCheck) then
        return
    end

    local v5 = p8:WaitForChild("UpperTorso", 1)

    if not v5 then
        default.Warn("LifeStealController: \"UpperTorso\" did not appear under " .. p8:GetFullName())

        return nil
    end

    local v6 = v5:WaitForChild("BodyFrontAttachment", 1)

    if not v6 then
        default.Warn("LifeStealController: \"BodyFrontAttachment\" did not appear under " .. v5:GetFullName())

        return nil
    end

    local v7 = p9:WaitForChild("UpperTorso", 1)

    if not v7 then
        default.Warn("LifeStealController: \"UpperTorso\" did not appear under " .. p9:GetFullName())

        return nil
    end

    local v8 = v7:WaitForChild("BodyFrontAttachment", 1)

    if not v8 then
        default.Warn("LifeStealController: \"BodyFrontAttachment\" did not appear under " .. v7:GetFullName())

        return nil
    end

    local v9 = if p10 == nil then p10 else p10.mainBeamColor

    if v9 == nil then
        v9 = Color3.new(0, 90, 0)
    end

    local v10 = ColorSequence.new(v9)
    local v11 = if p10 == nil then p10 else p10.secondaryBeamColor

    if v11 == nil then
        v11 = Color3.new(0, 0, 0)
    end

    local t5 = {
        {
            v10,
            ColorSequence.new(v11)
        }
    }
    local v12 = if p10 == nil then p10 else p10.extraBeams
    local t6 = t5

    if v12 then
        t6 = {}

        local v13 = #t6
        local v14 = #t5

        table.move(t5, 1, v14, v13 + 1, t6)

        local v15 = v13 + v14
        local extraBeams = p10.extraBeams

        table.move(extraBeams, 1, #extraBeams, v15 + 1, t6)
    end

    local v16 = p7.playerBeamMap[p8]
    local v17

    if v16 ~= nil then
        for v18, v19 in v16 do
            local _ = v18 - 1

            if v19.target == p9 == true then
                v17 = v19
                break
            end

            v17 = nil
        end
    else
        v17 = v16
    end

    if not v17 then
        local function v20(p11) -- line: 151
            -- upvalues: p7 (copy), p8 (copy), p9 (copy), v6 (copy), v8 (copy), v16 (copy), TweenService (copy), BannerConnection (copy), v1 (copy)
            local clone = BannerConnection.Beam1:Clone()
            local clone2 = BannerConnection.Beam2:Clone()

            clone.Color = p11[1]
            clone.Attachment0 = v6
            clone.Attachment1 = v8
            clone.Parent = p8
            clone2.Color = p11[2]
            clone2.Attachment0 = v6
            clone2.Attachment1 = v8
            clone2.Parent = p8
            TweenService:Create(clone, v1, {
                CurveSize0 = -1.25,
                CurveSize1 = 1.25,
                Width0 = 1.4,
                Width1 = 1.4
            }):Play()
            TweenService:Create(clone2, v1, {
                CurveSize0 = 1.25,
                CurveSize1 = -1.25,
                Width0 = 1.2,
                Width1 = 1.2
            }):Play()

            if v16 then
                table.insert(v16, {
                    target = p9,
                    front = clone,
                    back = clone2
                })
            else
                p7.playerBeamMap[p8] = {
                    {
                        target = p9,
                        front = clone,
                        back = clone2
                    }
                }
            end
        end

        for v21, v22 in t6 do
            v20(v22, v21 - 1, t6)
        end
    end

    local v23 = p7.hitTimeMap[p8]

    if v23 then
        v23[p9] = Workspace:GetServerTimeNow()
    else
        local ServerTimeNow = Workspace:GetServerTimeNow()
        local t8 = {}

        t8[p9] = ServerTimeNow
        p7.hitTimeMap[p8] = t8
    end
end

function self.beamCleanupTicker(p12) -- line: 218
    -- upvalues: RunService (copy), Workspace (copy)
    RunService.Heartbeat:Connect(function() -- line: 219
        -- upvalues: p12 (copy), Workspace (copy)
        local hitTimeMap = p12.hitTimeMap

        local function v24(p13, p14) -- line: 221
            -- upvalues: p12 (copy), Workspace (copy)
            local function v25(p15, p16) -- line: 223
                -- upvalues: p14 (copy), p12 (copy), Workspace (copy)
                if not (Workspace:GetServerTimeNow() - p15 >= 1) then
                    return
                end

                local v26 = p12.playerBeamMap[p14]
                local v27

                if v26 ~= nil then
                    v27 = {}

                    local n1 = 0

                    for v28, v29 in v26 do
                        local _ = v28 - 1

                        if v29.target == p16 == true then
                            n1 += 1
                            v27[n1] = v29
                        end
                    end
                else
                    v27 = v26
                end

                if v26 ~= nil then
                    local t9 = {}
                    local n2 = 0

                    for v30, v31 in v26 do
                        local _ = v30 - 1

                        if v31.target ~= p16 == true then
                            n2 += 1
                            t9[n2] = v31
                        end
                    end

                    v26 = t9
                end

                if v26 then
                    p12.playerBeamMap[p14] = v26
                end

                if v27 ~= nil then
                    local function v32(p17) -- line: 272
                        p17.front:Destroy()
                        p17.front.Parent = nil
                        p17.back:Destroy()
                        p17.back.Parent = nil
                    end

                    for v33, v34 in v27 do
                        local _ = v33 - 1

                        v34.front:Destroy()
                        v34.front.Parent = nil
                        v34.back:Destroy()
                        v34.back.Parent = nil
                    end
                end

                local v35 = p12.hitTimeMap[p14]

                if v35 ~= nil then
                    v35[p16] = nil
                end
            end

            for v36, v37 in p13 do
                v25(v37, v36, p13)
            end
        end

        for v38, v39 in hitTimeMap do
            v24(v39, v38, hitTimeMap)
        end
    end)
end

function self.playRegenSound(p18, p19, p20, p21) -- line: 300
    -- upvalues: AudioManager (copy), GameSound (copy)
    local v40 = if p20 then GameSound.LIFE_STEAL_OVERHEAL else GameSound.LIFE_STEAL_HEAL
    local PrimaryPart

    if not p18:isLocal(p19) then
        PrimaryPart = p19.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.Position
        end
    end

    AudioManager:playAudio(v40, {
        position = PrimaryPart,
        volumeMultiplier = if p21 == nil then 1 else p21
    })
end

function self.isLocal(_, p23) -- line: 324
    -- upvalues: Players (copy)
    return p23 == Players.LocalPlayer.Character
end

KnitClient.CreateController(self.new())

return nil
