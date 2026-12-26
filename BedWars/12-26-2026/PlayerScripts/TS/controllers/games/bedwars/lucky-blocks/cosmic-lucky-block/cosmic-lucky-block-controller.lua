-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local GameQueryUtil, AudioManager = out.GameQueryUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local ScreenShakeUtil = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "global", "screen-shake", "screen-shake-util").ScreenShakeUtil
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 23
        return "CosmicLuckyBlockController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 29
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 33
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "CosmicLuckyBlockController"
end

function self.KnitStart(p2) -- line: 37
    -- upvalues: AudioManager (copy), Linear (copy), Maid (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), KnitController (copy), ItemType (copy), default2 (copy), GameSound (copy), EffectUtil (copy)
    KnitController.KnitStart(p2)
    default2.Client:Get("CosmicLuckyBlockSpawn"):Connect(function(p3) -- line: 39
        -- upvalues: p2 (copy), AudioManager (copy), Linear (copy), Maid (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), ItemType (copy), GameSound (copy), EffectUtil (copy)
        local v3 = Maid.new()
        local v4 = Random.new(p3.randomSeed)
        local v5 = v4:NextNumber() * 3.141592653589793 * 2
        local v6 = if v4:NextNumber() < 0.5 then 1 else 2
        local t4 = {
            p3.position + CFrame.Angles(0, v5, 0) * CFrame.Angles(-1.1344640137963142, 0, 0) * Vector3.new(0, 0, 180),
            p3.position
        }
        local v7 = false
        local n1 = 0

        while true do
            if v7 then
                n1 += 1
            else
                v7 = true
            end

            if n1 < 5 then
                table.insert(t4, 1, t4[1] + CFrame.Angles(0, v5 + math.pow(-1, n1 + v6) * 0.7853981633974483, 0) * CFrame.Angles(math.rad(n1 * 3 + -20), 0, 0) * Vector3.new(0, 0, 120))
                continue
            end

            break
        end

        local v13 = p3.arriveTime - Workspace:GetServerTimeNow()
        local n2 = 0
        local n3 = 0
        local v14 = false

        while true do
            if v14 then
                n3 += 1
            else
                v14 = true
            end

            if n3 < #t4 - 1 then
                n2 += (t4[n3 + 1] - t4[n3 + 1 + 1]).Magnitude
                continue
            end

            break
        end

        local v15 = ReplicatedStorage.Assets.Blocks:FindFirstChild(ItemType.COSMIC_LUCKY_BLOCK)

        if v15 ~= nil then
            v15 = v15:Clone()
        end

        local Root = v15:FindFirstChild("Root")

        if Root ~= nil then
            local EntryEffects = Root:FindFirstChild("EntryEffects")

            if EntryEffects ~= nil then
                local Descendants = EntryEffects:GetDescendants()

                local function v16(p4) -- line: 100
                    if p4:IsA("ParticleEmitter") then
                        p4.Enabled = true
                    end

                    if p4:IsA("Trail") then
                        p4.Enabled = true
                    end
                end

                for v17, v18 in Descendants do
                    local _ = v17 - 1

                    if v18:IsA("ParticleEmitter") then
                        v18.Enabled = true
                    end

                    if v18:IsA("Trail") then
                        v18.Enabled = true
                    end
                end
            end
        end

        v15.Parent = Workspace

        local elapsed = os.clock()
        local _ = {
            GameSound.COSMIC_LUCKY_BLOCK_BOUNCE_1,
            GameSound.COSMIC_LUCKY_BLOCK_BOUNCE_2,
            GameSound.COSMIC_LUCKY_BLOCK_BOUNCE_3
        }
        local v19 = AudioManager:playAudio(GameSound.COSMIC_LUCKY_BLOCK_FLY_LOOP, {
            rollOffMaxDistance = 1200,
            rollOffMinDistance = 150,
            looped = true,
            parent = v15.PrimaryPart
        })
        local n4 = 0
        local v20 = false

        while true do
            if v20 then
                n4 += 1
            else
                v20 = true
            end

            if not (n4 < #t4 - 1) then
                break
            end

            local v21 = t4[n4 + 1]
            local v22 = t4[n4 + 1 + 1]
            local v23 = (v21 - v22).Magnitude / n2 * v13
            local Unit = (v22 - v21).Unit
            local v24 = nil
            local v25 = v15

            v24 = default(v23, Linear, function(p5) -- line: 140
                -- upvalues: elapsed (copy), v21 (copy), v22 (copy), Unit (copy), v24 (ref), v25 (copy)
                local v26 = math.pow(p5, 0.6666666666666666)
                local PrimaryPart = v25.PrimaryPart

                if PrimaryPart ~= nil then
                    PrimaryPart = PrimaryPart.Parent
                end

                if not PrimaryPart then
                    v24:Cancel()

                    return nil
                end

                local _ = os.clock() - elapsed
                local v30 = CFrame.new(Vector3.new(0, 0, 0), Unit) * Vector3.new(math.sin(v26 * 3.141592653589793 * 2 * 2) * 5, 0, 0)

                v25:PivotTo(CFrame.new(v21):Lerp(CFrame.new(v22) + v30, v26))
            end)
            v24:Wait()

            local Root = v15:FindFirstChild("Root")

            if Root ~= nil then
                Root = Root:FindFirstChild("EntryEffects")

                if Root ~= nil then
                    Root = Root:FindFirstChild("Blast")
                end
            end

            if Root then
                EffectUtil:playEffects({
                    Root
                }, nil)
            end

            local v31 = #t4 - 2
            local COSMIC_LUCKY_BLOCK_BOUNCE_1 = GameSound.COSMIC_LUCKY_BLOCK_BOUNCE_1

            if v31 / 2 < n4 then
                COSMIC_LUCKY_BLOCK_BOUNCE_1 = GameSound.COSMIC_LUCKY_BLOCK_BOUNCE_2
            end

            if n4 == #t4 - 2 then
                COSMIC_LUCKY_BLOCK_BOUNCE_1 = GameSound.COSMIC_LUCKY_BLOCK_BOUNCE_3
            end

            local v32 = if COSMIC_LUCKY_BLOCK_BOUNCE_1 == GameSound.COSMIC_LUCKY_BLOCK_BOUNCE_3 then 1 else n4 / (v31 - 1) * 0.2 + 0.9

            AudioManager:playAudio(COSMIC_LUCKY_BLOCK_BOUNCE_1, {
                rollOffMaxDistance = 1200,
                rollOffMinDistance = 150,
                position = v15:GetPrimaryPartCFrame().Position,
                playbackSpeedMultiplier = v32
            })
            p2:attemptScreenShake(v22, Unit)
        end

        v3:DoCleaning()

        for _, descendant in v15:GetDescendants() do
            if descendant:IsA("Decal") then
                descendant.Transparency = 1
            end

            if descendant:IsA("BasePart") then
                descendant.Transparency = 1
                descendant.CanCollide = false
                descendant.CanQuery = false
            end

            if descendant:IsA("ParticleEmitter") then
                descendant.Enabled = false
            end

            if descendant:IsA("PointLight") then
                descendant.Enabled = false
            end

            if descendant:IsA("Trail") then
                descendant.Enabled = false
            end
        end

        if v19 then
            AudioManager:tweenAudioVolume(v19, 0, 1)
        end

        task.delay(15, function() -- line: 212
            -- upvalues: v15 (ref)
            v15:Destroy()
        end)
    end)
end

function self.attemptScreenShake(_, p7, p8) -- line: 217
    -- upvalues: GameQueryUtil (copy), Workspace (copy), ScreenShakeUtil (copy)
    local CurrentCamera = Workspace.CurrentCamera

    if not CurrentCamera then
        return nil
    end

    local v33, v34 = CurrentCamera:WorldToScreenPoint(p7)

    if not v34 then
        return nil
    end

    local X, Y = v33.X, v33.Y
    local _math = math
    local v35 = (p7 - CurrentCamera.CFrame.Position).Magnitude - 9
    local v36 = CurrentCamera:ScreenPointToRay(X, Y, (_math.max(v35, 0)))
    local v37 = GameQueryUtil:raycast(v36.Origin, v36.Direction)

    if v37 ~= nil then
        v37 = v37.Instance
    end

    if v37 then
        return nil
    end

    local _math2 = math
    local v38 = 1 - (p7 - CurrentCamera.CFrame.Position).Magnitude / 500
    local v39 = _math2.clamp(v38, 0, 1)

    ScreenShakeUtil.shake(p7, p8, {
        magnitude = v39 * 0.3 + 0.05,
        duration = v39 * 0.15 + 0.05
    })
end

KnitClient.CreateController(self.new())

return nil
