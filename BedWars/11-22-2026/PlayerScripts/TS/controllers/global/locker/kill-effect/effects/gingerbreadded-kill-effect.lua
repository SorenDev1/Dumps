-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, MathExtras, RandomUtil, AudioManager = out.AudioCategory, out.MathExtras, out.RandomUtil, out.AudioManager
local InOutExpo = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").InOutExpo
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Debris, ReplicatedStorage, TweenService, Workspace = services.Debris, services.ReplicatedStorage, services.TweenService, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local t1 = {
    GameSound.COOKIE_BITE_01,
    GameSound.COOKIE_BITE_02,
    GameSound.COOKIE_BITE_03
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 24
        return "GingerbreaddedKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 30
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 34
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, p2)
    KillEffect.setPlayDefaultKillEffect(p1, false)
end

function self.onKill(p3, _, p5, p6) -- line: 38
    -- upvalues: AudioCategory (copy), MathExtras (copy), RandomUtil (copy), AudioManager (copy), InOutExpo (copy), Maid (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), KillEffect (copy), t1 (copy)
    local v3 = Maid.new()
    local clone = ReplicatedStorage.Assets.Misc.GingerbreadKillEffect:Clone()

    clone:PivotTo(p6)
    clone.Parent = Workspace
    clone:ScaleTo(0.01)
    v3:GiveTask(clone)

    local Scale = p5:GetScale()
    local v4 = default(2, InOutExpo, function(p7) -- line: 47
        -- upvalues: p5 (copy), clone (copy), Scale (copy), MathExtras (copy)
        p5:ScaleTo(MathExtras:lerp(Scale, 0.01, p7))
        clone:ScaleTo(MathExtras:lerp(0.01, 1, p7))
    end)

    v3:GiveTask(function() -- line: 51
        -- upvalues: v4 (copy)
        return v4:Cancel()
    end)
    v3:GiveTask(task.delay(2, function() -- line: 54
        -- upvalues: p3 (copy), p5 (copy), v3 (copy), clone (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), KillEffect (copy), t1 (copy)
        KillEffect.hideCharacter(p3, p5)

        local Descendants = clone:GetDescendants()

        local function v5(p8) -- line: 57
            if p8:IsA("BasePart") then
                return true
            end

            p8:Destroy()

            return false
        end

        local t5 = {}
        local n1 = 0

        for v6, v7 in Descendants do
            local _ = v6 - 1
            local v8

            if v7:IsA("BasePart") then
                v8 = true
            else
                v8 = false
                v7:Destroy()
            end

            if v8 == true then
                n1 += 1
                t5[n1] = v7
            end
        end

        local function v9(p9, p10) -- line: 74
            return p9.Name < p10.Name
        end

        table.sort(t5, v9)
        v3:GiveTask(task.spawn(function() -- line: 79
            -- upvalues: t5 (copy), p3 (copy), clone (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), t1 (copy)
            for _, v10 in t5 do
                task.wait(math.random() + 0.5)
                p3:spawnCrumbs(math.random(8, 12), math.random() * 0.25 + 0.25, v10.Position, 2, 1)
                v10:Destroy()
                AudioManager:playAudio(RandomUtil.fromList(unpack(t1)), {
                    position = v10.Position,
                    category = AudioCategory.COSMETICS
                })
            end

            clone:Destroy()
        end))
    end))

    return v3
end

function self.spawnCrumbs(_, p12, p13, p14, p15, p16) -- line: 94
    -- upvalues: RandomUtil (copy), make (copy), Debris (copy), TweenService (copy), Workspace (copy)
    local t6 = {
        Color3.fromRGB(237, 189, 135),
        Color3.fromRGB(171, 140, 105),
        Color3.fromRGB(199, 135, 64)
    }
    local n2 = 0
    local v11 = false

    while true do
        if v11 then
            n2 += 1
        else
            v11 = true
        end

        if n2 < p12 then
            local t7 = {
                Anchored = false,
                Size = Vector3.new(p13, p13, p13)
            }

            t7.CFrame = CFrame.new(p14) * CFrame.Angles(math.random() * 2 * 3.141592653589793, math.random() * 2 * 3.141592653589793, math.random() * 2 * 3.141592653589793)
            t7.CanCollide = false
            t7.Color = RandomUtil.fromList(unpack(t6))
            t7.Parent = Workspace

            local v12 = make("Part", t7)

            v12:ApplyImpulse((Vector3.new((math.random() - 0.5) * p15, (math.random() - 0.5) * p15, (math.random() - 0.5) * p15)))
            TweenService:Create(v12, TweenInfo.new(p16, Enum.EasingStyle.Linear), {
                Transparency = 1
            }):Play()
            Debris:AddItem(v12, p16)
            continue
        end

        break
    end
end

return self
