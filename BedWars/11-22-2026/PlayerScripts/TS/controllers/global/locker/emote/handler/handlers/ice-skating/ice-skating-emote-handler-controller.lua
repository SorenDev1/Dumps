-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local RandomUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").RandomUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, Workspace = services.Players, services.ReplicatedStorage, services.RunService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local AccessoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "accessory-util").AccessoryUtil
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local EmoteHandler = RuntimeLib.import(script, script.Parent.Parent.Parent, "emote-handler").EmoteHandler
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 24
        return "IceSkatingEmoteHandlerController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 30
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 34
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "IceSkatingEmoteHandlerController"
end

function self.KnitStart(p2) -- line: 38
    -- upvalues: default (copy), RandomUtil (copy), KnitClient (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), EmoteType (copy), GameSound (copy), AccessoryUtil (copy), WeldUtil (copy), EmoteHandler (copy)
    KnitController.KnitStart(p2)

    local EmoteHandlerController = KnitClient.Controllers.EmoteHandlerController
    local ICE_SKATING = EmoteType.ICE_SKATING
    local self = setmetatable({}, {
        __tostring = function() -- __tostring | line: 46
            return "Anonymous"
        end,
        __index = EmoteHandler
    })

    self.__index = self

    function self.new(...) -- line: 52
        -- upvalues: self (copy)
        local self2 = setmetatable({}, self)

        return self2:constructor(...) or self2
    end

    function self.constructor(p3, ...) -- line: 56
        -- upvalues: EmoteHandler (copy)
        EmoteHandler.constructor(p3, ...)
    end

    function self.onEnable(p4, p5, p6, _, p8) -- line: 59
        -- upvalues: default (copy), RandomUtil (copy), KnitClient (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), GameSound (copy), AccessoryUtil (copy), WeldUtil (copy)
        if not p6.PrimaryPart then
            return nil
        end

        local Archivable = p6.Archivable

        p6.Archivable = true
        p8:GiveTask(function() -- line: 66
            -- upvalues: p6 (copy), Archivable (copy)
            p6.Archivable = Archivable
        end)

        local clone = p6:Clone()

        clone.Parent = Workspace
        p8:GiveTask(clone)

        if clone.PrimaryPart then
            local Descendants = clone:GetDescendants()

            local function v5(p9) -- line: 76
                if not p9:IsA("BasePart") then
                    return
                end

                p9.CanCollide = false
                p9.CanQuery = false
                p9.CanTouch = false
            end

            for v6, v7 in Descendants do
                local _ = v6 - 1

                if v7:IsA("BasePart") then
                    v7.CanCollide = false
                    v7.CanQuery = false
                    v7.CanTouch = false
                end
            end

            local t7 = {
                transparency = 1
            }

            KnitClient.Controllers.CharacterTransparencyController:getTransparencyModifier(p6):addModifier(t7)

            local function v8(p10, p11) -- line: 91
                -- upvalues: EntityUtil (copy)
                local v9 = EntityUtil:getEntity(p10)

                if not v9 or not p11 then
                    if v9 ~= nil then
                        v9:showNametag()
                    end
                else
                    v9:hideNametag()
                end
            end

            local PlayerByUserId = Players:GetPlayerByUserId(p5)

            if PlayerByUserId then
                local v10 = EntityUtil:getEntity(PlayerByUserId)

                if v10 then
                    v10:hideNametag()
                elseif v10 ~= nil then
                    v10:showNametag()
                end

                p8:GiveTask(function() -- line: 105
                    -- upvalues: PlayerByUserId (copy), EntityUtil (copy)
                    local v11 = EntityUtil:getEntity(PlayerByUserId)

                    if v11 ~= nil then
                        v11:showNametag()
                    end
                end)
            end

            p8:GiveTask(function() -- line: 109
                -- upvalues: p6 (copy), t7 (copy), KnitClient (copy)
                KnitClient.Controllers.CharacterTransparencyController:getTransparencyModifier(p6):removeModifier(t7)
            end)
            clone.PrimaryPart.Anchored = true

            local Position = p6:GetPivot().Position

            clone:PivotTo(CFrame.new(Position + Vector3.new(0, 0.5, 0)))

            local v12 = clone:WaitForChild("Humanoid", 5)

            if v12 then
                local v13 = v12:WaitForChild("Animator", 5)

                if v13 then
                    local track = v13:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.SKATING_MEDIUIM))

                    track:Play()
                    p8:GiveTask(p4:playAudio(GameSound.ICE_SKATING_FOOTSTEP_LOOP, p5, {
                        volumeMultiplier = 0.1,
                        position = p6:GetPivot().Position
                    }))
                    p8:GiveTask(track:GetMarkerReachedSignal("step"):Connect(function() -- line: 134
                        -- upvalues: p4 (copy), p5 (copy), clone (copy), RandomUtil (copy), GameSound (copy)
                        p4:playAudio(RandomUtil.fromList(GameSound.ICE_SKATING_FOOTSTEP_1, GameSound.ICE_SKATING_FOOTSTEP_2, GameSound.ICE_SKATING_FOOTSTEP_3, GameSound.ICE_SKATING_FOOTSTEP_4, GameSound.ICE_SKATING_FOOTSTEP_5, GameSound.ICE_SKATING_FOOTSTEP_6), p5, {
                            volumeMultiplier = 0.2,
                            position = clone:GetPivot().Position
                        })
                    end))
                    p8:GiveTask(function() -- line: 140
                        -- upvalues: track (copy)
                        track:Stop()
                        track:Destroy()
                    end)

                    local Pivot = clone:GetPivot()
                    local n1 = 0

                    p8:GiveTask((RunService.Heartbeat:Connect(function(p12) -- line: 146
                        -- upvalues: clone (copy), Pivot (copy), n1 (ref)
                        if not clone.PrimaryPart then
                            return nil
                        end

                        n1 += p12
                        clone:PivotTo((Pivot + Vector3.new(math.sin(n1 * 3), 0, (math.cos(n1 * 3))) * 5) * CFrame.Angles(0, math.rad(n1 * 2.0943951023931953 * 82.5 - 90), 0))
                    end)))

                    for v23, child in (ReplicatedStorage.Assets.Misc.IceSkates:GetChildren()) do
                        local _ = v23 - 1

                        if child:IsA("Accessory") then
                            local clone2 = child:Clone()

                            AccessoryUtil:addAccessory(clone, clone2)
                            p8:GiveTask(clone2)
                        end
                    end

                    WeldUtil:weldCharacterAccessories(clone)

                    return
                end

                default.Warn("[IceSkatingEmoteHandlerController] Missing Animator for user " .. tostring(p5))
            else
                default.Warn("[IceSkatingEmoteHandlerController] Missing Humanoid for user " .. tostring(p5))
            end
        end

        return nil
    end

    function self.onDisable(_, _, _, _) -- line: 171
    end

    EmoteHandlerController:registerHandler(ICE_SKATING, self)
end

KnitClient.CreateController(self.new())

return nil
