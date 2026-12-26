-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, AudioManager = out.ColorUtil, out.DeviceUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local InOutQuad, Linear = v1.InOutQuad, v1.Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 27
        return "TuckInKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 33
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 37
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, p2)
    KillEffect.setPlayDefaultKillEffect(p1, false)
end

function self.onKill(p3, p4, p5, p6) -- line: 41
    -- upvalues: RuntimeLib (copy), ColorUtil (copy), DeviceUtil (copy), AudioManager (copy), KnitClient (copy), InOutQuad (copy), Linear (copy), Maid (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), GameSound (copy), PlaceUtil (copy), KillEffect (copy)
    local v4 = Maid.new()

    p5.Archivable = true

    local clone = p5:Clone()

    clone.HumanoidRootPart.Anchored = true
    clone.Parent = Workspace
    v4:GiveTask(clone)

    local _DamageHighlight_ = clone:FindFirstChild("_DamageHighlight_")

    if _DamageHighlight_ then
        _DamageHighlight_:Destroy()
    end

    KillEffect.hideCharacter(p3, p5)

    local clone2 = ReplicatedStorage.Assets.Misc.TuckInBed:Clone()
    local v5 = p6.Position + Vector3.new(0, -3, -6)

    clone2:PivotTo(CFrame.new(v5))

    local v6

    if not PlaceUtil.isGameServer() or DeviceUtil.isHoarceKat() then
        v6 = Color3.fromRGB(255, 255, 255)
    else
        v6 = KnitClient.Controllers.TeamController:getPlayerTeam(p4)

        if v6 ~= nil then
            v6 = v6.color
        end
    end

    if v6 then
        clone2.Pivot.Blanket.Color = ColorUtil.brighten(v6, 0.2)
        clone2.Pivot.Mattress.Color = v6
    end

    clone2.Parent = Workspace
    v4:GiveTask(clone2)

    local v8 = AudioManager:playAudioPlayer(GameSound.TUCK_IN_KILL_EFFECT_MUSIC, {
        position = clone2:GetPivot().Position,
        parent = clone2:FindFirstChildOfClass("BasePart")
    })

    v8:Stop()
    v4:GiveTask(function() -- line: 86
        -- upvalues: v8 (copy)
        v8:Stop()
        v8:Destroy()
    end)

    local v9 = RuntimeLib.Promise.new(function() -- line: 90
        -- upvalues: v4 (copy), clone (copy), clone2 (copy), v5 (copy), v8 (copy), InOutQuad (copy), Linear (copy), default (copy)
        local Pivot = clone:GetPivot()
        local v10 = v5 + Vector3.new(0, 6.5, 0)
        local v11 = CFrame.new(v10) * CFrame.Angles(0, 3.141592653589793, 0)
        local v12 = default(1, InOutQuad, function(p7) -- line: 99
            -- upvalues: Pivot (copy), v11 (copy), clone (copy)
            clone:PivotTo((Pivot:Lerp(v11, p7)))
        end, 0, 1)

        v4:GiveTask(function() -- line: 103
            -- upvalues: v12 (copy)
            v12:Cancel()
        end)
        v12:Play():Wait()
        v8:Play()

        local v14 = v5 + Vector3.new(0, 2.6, -0.2)
        local v15 = CFrame.new(v14) * CFrame.Angles(-158.65042900628455, 3.141592653589793, 0)
        local v16 = default(1, InOutQuad, function(p8) -- line: 116
            -- upvalues: v11 (copy), v15 (copy), clone (copy)
            clone:PivotTo((v11:Lerp(v15, p8)))
        end, 0, 1)

        v4:GiveTask(function() -- line: 120
            -- upvalues: v16 (copy)
            v16:Cancel()
        end)
        v16:Play():Wait()

        local Blanket = clone2.Pivot.Blanket
        local Size, BlanketPosition = Blanket.Size, Blanket.Position
        local v18 = clone2:GetPivot().Position + Vector3.new(0, 2.727, 1.387)
        local v19 = default(1, InOutQuad, function(p9) -- line: 132
            -- upvalues: Blanket (copy), Size (copy), BlanketPosition (copy), v18 (copy)
            local v20 = Size:Lerp(Vector3.new(5.577, 1.522, 5.491), p9)
            local v21 = BlanketPosition:Lerp(v18, p9)

            Blanket.Size = v20
            Blanket.Position = v21
        end, 0, 1)

        v4:GiveTask(function() -- line: 138
            -- upvalues: v19 (copy)
            v19:Cancel()
        end)
        v19:Play():Wait()

        if v8 then
            task.spawn(function() -- line: 145
                -- upvalues: v8 (copy), Linear (copy), default (copy)
                default(3, Linear, function(p10) -- line: 146
                    -- upvalues: v8 (copy)
                    if not v8 then
                        return nil
                    end

                    v8.Volume = 1 - p10
                end, 0, 1):Play():Wait()
                v8:Stop()
                v8:Destroy()
            end)
        end

        task.wait(3)
        v4:DoCleaning()
    end)

    v4:GiveTask(function() -- line: 160
        -- upvalues: v9 (copy)
        return v9:cancel()
    end)

    return v4
end

return self
