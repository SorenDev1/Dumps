-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, RandomUtil, AudioManager = out.ColorUtil, out.RandomUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local RunService, Workspace = services.RunService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local FireworkType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "firework", "firework-effect-type").FireworkType
local TitleMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "title", "title-meta").TitleMeta
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local RewardUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward", "reward-utils").RewardUtils
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local PartEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "part-effect-util").PartEffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 24
        return "RewardController"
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
    p1.Name = "RewardController"
end

function self.KnitStart(p2) -- line: 38
    -- upvalues: KnitController (copy), default (copy)
    KnitController.KnitStart(p2)
    default.Client:Get("DisplayReward"):Connect(function(p3) -- line: 40
        -- upvalues: p2 (copy)
        p2:spawnRewards(p3.rewards, p3.displayConfig)
    end)
    default.Client:Get("DisplayRewardOpening"):Connect(function(p4) -- line: 43
        -- upvalues: p2 (copy)
        p2:startCaseOpening(p4.case, p4.rewards, p4.displayConfig, p4.owner)
    end)
end

function self.startCaseOpening(p5, p6, p7, p8, p9) -- line: 47
    -- upvalues: Maid (copy), make (copy), Workspace (copy), PartEffectUtil (copy)
    local clone = p6:Clone()
    local PrimaryPart = clone.PrimaryPart

    if not PrimaryPart then
        return nil
    end

    local v3 = Maid.new()

    v3:GiveTask(clone)

    local v4 = make("Part", {
        Name = "Hitbox",
        Size = Vector3.new(8, 8, 8),
        Transparency = 1,
        CFrame = PrimaryPart:GetPivot(),
        Parent = clone,
        Children = { PrimaryPart }
    })

    make("WeldConstraint", {
        Parent = v4,
        Part0 = v4,
        Part1 = PrimaryPart
    })
    clone.PrimaryPart = v4

    local v5 = make("Attachment", {
        Parent = v4
    })

    make("AlignOrientation", {
        RigidityEnabled = true,
        Mode = Enum.OrientationAlignmentMode.OneAttachment,
        Attachment0 = v5,
        CFrame = CFrame.new(),
        Parent = v4
    })

    local Descendants = clone:GetDescendants()

    local function v6(p10) -- line: 86
        if not p10:IsA("BasePart") then
            return
        end

        p10.CollisionGroup = "RewardCase"
        p10.Anchored = false
        p10.CanCollide = true
    end

    for v7, v8 in Descendants do
        local _ = v7 - 1

        if v8:IsA("BasePart") then
            v8.CollisionGroup = "RewardCase"
            v8.Anchored = false
            v8.CanCollide = true
        end
    end

    clone.Parent = Workspace
    clone:PivotTo(CFrame.new(p8.location))
    p5:launchPart(v4)
    task.delay(0.6, function() -- line: 100
        -- upvalues: clone (copy), PrimaryPart (copy), v3 (copy), PartEffectUtil (copy)
        local Descendants = clone:GetDescendants()

        local function v9(p11) -- line: 102
            if p11:IsA("BasePart") then
                p11.Anchored = true
            end
        end

        for v10, v11 in Descendants do
            local _ = v10 - 1

            if v11:IsA("BasePart") then
                v11.Anchored = true
            end
        end

        if PrimaryPart then
            v3:GiveTask(PartEffectUtil.applyMotionEffects(PrimaryPart, {
                rotate = true,
                bob = true
            }))
        end
    end)

    local displayRewardsDelaySec = p8.displayRewardsDelaySec

    if displayRewardsDelaySec == nil then
        displayRewardsDelaySec = 1.15
    end

    local v12 = 0.75 + displayRewardsDelaySec + 0.35

    task.delay(v12, function() -- line: 125
        -- upvalues: p5 (copy), p7 (copy), p9 (copy), v3 (copy), v4 (copy)
        task.delay(0.35, function() -- line: 138
            -- upvalues: p5 (copy), p7 (copy), p9 (copy), v3 (copy), v4 (copy)
            p5:spawnRewards(p7, {
                aliveSec = 6,
                location = v4:GetPivot().Position
            }, p9)
            task.delay(6, function() -- line: 144
                -- upvalues: v3 (copy)
                v3:DoCleaning()
            end)
        end)
    end)
end

function self.spawnRewards(p12, p13, p14, p15) -- line: 150
    -- upvalues: RandomUtil (copy), AudioManager (copy), KnitClient (copy), RunService (copy), Workspace (copy), FireworkType (copy), TitleMeta (copy), RewardUtils (copy), GameSound (copy)
    local t5 = {}

    local function v13(p16) -- line: 153
        -- upvalues: p12 (copy), t5 (copy), TitleMeta (copy), RewardUtils (copy)
        local v14 = RewardUtils.getRewardName(p16)
        local v15 = RewardUtils.getRewardImageId(p16)
        local t6

        if v15 ~= nil then
            t6 = {
                image = v15
            }
        else
            t6 = {}
            t6.text = {
                value = if p16.title == nil then v14 else TitleMeta[p16.title].text,
                color = if p16.title == nil then nil else TitleMeta[p16.title].color
            }
        end

        table.insert(t5, (p12:createRewardDisplay(t6, v14 .. " " .. tostring(RewardUtils.getRewardType(p16)))))
    end

    for v17, v18 in p13 do
        v13(v18, v17 - 1, p13)
    end

    local n1 = 0
    local n2 = 0

    local function v19(p17) -- line: 172
        -- upvalues: p12 (copy), p14 (copy), p15 (copy), t5 (copy), n1 (ref), n2 (ref), RandomUtil (copy), AudioManager (copy), KnitClient (copy), RunService (copy), Workspace (copy), FireworkType (copy), GameSound (copy)
        p17.Parent = Workspace
        p17.Position = p14.location

        local velocity = p14.velocity

        if not velocity then
            velocity = Vector3.new(math.cos(n1) * 33, 40, math.sin(n1) * 33)
        end

        if p14.direction then
            local _ = velocity * p14.direction
        end

        local v24 = p12:launchPart(p17, velocity, function(p18) -- line: 181
            -- upvalues: p17 (copy), p14 (copy), p15 (copy), n2 (ref), RandomUtil (copy), AudioManager (copy), KnitClient (copy), RunService (copy), FireworkType (copy), GameSound (copy)
            local v25 = AudioManager:playAudio(GameSound.NEW_EMERALD_PICKUP, {
                playbackSpeedMultiplier = 1.1 - n2 * 0.1,
                position = p17.Position
            })

            p18:GiveTask(function() -- line: 186
                -- upvalues: v25 (copy)
                local v26 = v25

                if v25 ~= nil then
                    v26 = v25:Destroy()
                end

                return v26
            end)

            local FireworkController = KnitClient.Controllers.FireworkController
            local location, fireworkType = p14.location, p14.fireworkType

            if fireworkType == nil then
                fireworkType = FireworkType.NEW_YEARS
            end

            FireworkController:playFireworkEffect(location, fireworkType)

            local v27 = AudioManager:playAudio(RandomUtil.fromList(GameSound.FIREWORK_EXPLODE_1, GameSound.FIREWORK_EXPLODE_2, GameSound.FIREWORK_EXPLODE_3), {
                playbackSpeedMultiplier = 1.1 - n2 * 0.1,
                position = p17.Position
            })

            p18:GiveTask(function() -- line: 204
                -- upvalues: v27 (copy)
                local v28 = v27

                if v27 ~= nil then
                    v28 = v27:Destroy()
                end

                return v28
            end)

            local v29 = AudioManager:playAudio(GameSound.EMERALD_GENERATOR_AURA, {
                rollOffMaxDistance = 120,
                rollOffMinDistance = 30,
                volumeMultiplier = 1.4,
                parent = p17
            })

            p18:GiveTask(function() -- line: 217
                -- upvalues: v29 (copy)
                local v30 = v29

                if v29 ~= nil then
                    v30 = v29:Destroy()
                end

                return v30
            end)

            local aliveSec = p14.aliveSec

            if aliveSec == 0 or aliveSec ~= aliveSec or not aliveSec then
                return
            end

            task.delay(p14.aliveSec - 1, function() -- line: 229
                -- upvalues: p18 (copy), p17 (copy), p15 (copy), RunService (copy)
                local v31 = p15

                if p15 ~= nil then
                    v31 = p15.Character
                end

                if not v31 then
                    return
                end

                local n3 = 0
                local UpperTorso = v31:FindFirstChild("UpperTorso")

                if UpperTorso == nil then
                    return nil
                end

                local v34 = Vector3.new(math.random(-2, 2), math.random(3, 4), math.random(-2, 2))

                p18:GiveTask(RunService.Heartbeat:Connect(function(p19) -- line: 246
                    -- upvalues: n3 (ref), UpperTorso (copy), v34 (copy), p17 (copy)
                    if UpperTorso.Parent == nil or p17 == nil then
                        return nil
                    end

                    n3 += p19

                    local v36 = math.clamp(n3 / 0.95, 0, 1)
                    local v37 = p17.Position:Lerp(UpperTorso.Position, (math.sqrt(v36)))
                    local v39 = math.sin(v36 * 3.141592653589793)
                    local v40 = v37 + v34 * Vector3.new(v39, v39, v39)
                    local v41 = CFrame.Angles(6.283185307179586 * (n3 % 2), 6.283185307179586 * (n3 % 3), 6.283185307179586 * (n3 % 1.5))

                    p17:PivotTo(CFrame.new(v40) * v41)
                end))
            end)
        end)

        if p14.aliveSec ~= nil then
            task.delay(p14.aliveSec, function() -- line: 273
                -- upvalues: p17 (copy), v24 (copy)
                v24:DoCleaning()
                p17:Destroy()
            end)
        end

        local v43 = n1

        n1 = v43 + 6.283185307179586 / #t5
        n2 += 1
        task.wait(0.2)
    end

    for v44, v45 in t5 do
        v19(v45, v44 - 1, t5)
    end

    return t5
end

function self.createRewardDisplay(_, p21, p22) -- line: 287
    -- upvalues: ColorUtil (copy), make (copy)
    local v46 = make("Part", {
        Name = "RewardPart",
        Transparency = 1,
        CollisionGroup = "RewardDisplay",
        CanQuery = true,
        CanCollide = true
    })
    local v47 = make("BillboardGui", {
        StudsOffset = Vector3.new(0, 6, 0),
        Brightness = 1.5,
        ResetOnSpawn = false,
        Size = UDim2.new(4, 20, 4, 20),
        Parent = v46,
        Children = {
            make("TextLabel", {
                Name = "Name",
                TextSize = 14,
                RichText = true,
                TextScaled = true,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ZIndex = 10,
                Text = "<b>" .. p22 .. "</b>",
                Size = UDim2.fromScale(1, 0.25),
                TextColor3 = ColorUtil.WHITE,
                TextXAlignment = Enum.TextXAlignment.Center,
                TextYAlignment = Enum.TextYAlignment.Top,
                Font = Enum.Font.Arial,
                Parent = v46
            })
        }
    })
    local image = p21.image

    if image ~= "" and image then
        make("ImageLabel", {
            Name = "RewardImage",
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 0.75),
            AnchorPoint = Vector2.new(0.5, 1),
            Position = UDim2.fromScale(0.5, 1),
            SizeConstraint = Enum.SizeConstraint.RelativeXY,
            Image = p21.image,
            Children = {
                make("UIAspectRatioConstraint", {
                    DominantAxis = Enum.DominantAxis.Width,
                    AspectType = Enum.AspectType.FitWithinMaxSize
                })
            },
            Parent = v47
        })

        return v46
    end

    if p21.text then
        make("TextLabel", {
            Name = "RewardText",
            TextScaled = true,
            RichText = true,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Text = p21.text.value,
            Size = UDim2.fromScale(2.5, 0.3),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            TextColor3 = p21.text.color or ColorUtil.WHITE,
            TextXAlignment = Enum.TextXAlignment.Center,
            TextYAlignment = Enum.TextYAlignment.Center,
            Font = Enum.Font.LuckiestGuy,
            Parent = v47
        })
    end

    return v46
end

function self.launchPart(_, p24, p25, p26) -- line: 355
    -- upvalues: Maid (copy)
    local v48 = Maid.new()

    p24.AssemblyLinearVelocity = p25 or Vector3.new(24, 40, 24)

    if p26 ~= nil then
        p26(v48)
    end

    return v48
end

KnitClient.CreateController(self.new())

return nil
