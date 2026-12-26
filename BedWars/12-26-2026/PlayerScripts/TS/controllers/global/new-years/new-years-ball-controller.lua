-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local RandomUtil, AudioManager = out.RandomUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Lighting, ReplicatedStorage, RunService = services.CollectionService, services.Lighting, services.ReplicatedStorage, services.RunService
local Workspace = services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BalanceFile = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "balance-file").BalanceFile
local FireworkType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "firework", "firework-effect-type").FireworkType
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "new-years-ball", "new-years-ball-pattern-meta")
local NEW_YEARS_BALL_COLOR_SET, newYearsPatternMeta = v2.NEW_YEARS_BALL_COLOR_SET, v2.newYearsPatternMeta
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 37
        return "NewYearsBallController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 43
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 47
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "NewYearsBallController"
    p1.active = false
end

function self.KnitStart(p2) -- line: 52
    -- upvalues: AudioManager (copy), KnitClient (copy), Maid (copy), CollectionService (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), KnitController (copy), BalanceFile (copy), FireworkType (copy), default2 (copy), GameSound (copy), PlaceUtil (copy)
    KnitController.KnitStart(p2)
    default2.Client:OnEvent("DropNewYearsBall", function(p3) -- line: 54
        -- upvalues: p2 (copy), AudioManager (copy), KnitClient (copy), Maid (copy), CollectionService (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), BalanceFile (copy), FireworkType (copy), GameSound (copy), PlaceUtil (copy)
        KnitClient.Controllers.PreloadController:runPreload({
            sounds = { GameSound.BALL_DROP_COMPLETE }
        })

        local v5 = Maid.new()

        if p2.active then
            return nil
        end

        p2.active = true
        v5:GiveTask(function() -- line: 63
            -- upvalues: p2 (copy)
            p2.active = false
        end)

        if PlaceUtil.isLobbyServer() then
            local function v6(p4) -- line: 67
                -- upvalues: CollectionService (copy)
                local LobbyBoard = CollectionService:GetTagged("LobbyBoard")

                local function v7(p5) -- line: 69
                    -- upvalues: p4 (copy)
                    for v8, descendant in (p5:GetDescendants()) do
                        local _ = v8 - 1

                        if descendant:IsA("SurfaceGui") then
                            descendant.Enabled = p4
                        end
                    end
                end

                for v9, v10 in LobbyBoard do
                    v7(v10, v9 - 1, LobbyBoard)
                end

                local NewYearCountdownBoard = CollectionService:GetTagged("NewYearCountdownBoard")

                local function v11(p6) -- line: 84
                    -- upvalues: p4 (copy)
                    for v12, descendant in (p6:GetDescendants()) do
                        local _ = v12 - 1

                        if descendant:IsA("SurfaceGui") then
                            descendant.Enabled = p4
                        end
                    end
                end

                for v13, v14 in NewYearCountdownBoard do
                    v11(v14, v13 - 1, NewYearCountdownBoard)
                end

                local VIPRankPurchase = CollectionService:GetTagged("VIPRankPurchase")

                local function v15(p7) -- line: 99
                    -- upvalues: p4 (copy)
                    for v16, descendant in (p7:GetDescendants()) do
                        local _ = v16 - 1

                        if descendant:IsA("SurfaceGui") then
                            descendant.Enabled = p4
                        end
                    end
                end

                for v17, v18 in VIPRankPurchase do
                    v15(v18, v17 - 1, VIPRankPurchase)
                end
            end

            v6(false)
            v5:GiveTask(function() -- line: 116
                -- upvalues: v6 (copy)
                v6(true)
            end)
        end

        local v19 = CollectionService:GetTagged("NewYearsBall")[1] or ReplicatedStorage.Assets.Effects.NewYearsBall:Clone()

        v19.Parent = Workspace

        local Children = v19.Lights:GetChildren()

        local function v20(p8) -- line: 124
            p8.Brightness = 3
        end

        for v21, v22 in Children do
            local _ = v21 - 1

            v22.Brightness = 3
        end

        v5:GiveTask(v19)

        local v23 = CFrame.new(p3.startPosition)
        local v24 = CFrame.new(p3.finalPosition)

        v19:PivotTo(v23)

        local v25 = AudioManager:playAudio(GameSound.NYE_COUNTDOWN)

        task.delay(BalanceFile.NEW_YEARS_BALL_DROP_TIME, function() -- line: 135
            -- upvalues: p3 (copy), v25 (copy), AudioManager (copy), KnitClient (copy), FireworkType (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.BALL_DROP_COMPLETE, {
                fadeInTime = 1,
                volumeMultiplier = 0.45
            })

            if v25 ~= nil then
                v25:Destroy()
            end

            KnitClient.Controllers.FireworkController:playFireworkEffect(p3.finalPosition, FireworkType.NEW_YEARS, {
                sizeMultiplier = 3,
                volumeMultiplier = 1.25
            })

            local n1 = 0

            task.spawn(function() -- line: 149
                -- upvalues: n1 (ref), p3 (copy), KnitClient (copy), FireworkType (copy)
                while n1 < 90.9090909090909 do
                    task.wait(0.22)

                    local v28 = p3.finalPosition + Vector3.new(math.random(-400, 400), math.random(100, 200), math.random(-400, 400))
                    local v29 = math.random(2, 12)

                    KnitClient.Controllers.FireworkController:playFireworkEffect(v28, FireworkType.NEW_YEARS, {
                        volumeMultiplier = 3,
                        sizeMultiplier = v29
                    })
                    n1 += 1
                end
            end)
        end)
        p2:changeLighting(v5)

        local Children2 = v19.Lights:GetChildren()

        local function v30(p9) -- line: 167
            return p9:IsA("SurfaceLight")
        end

        local t4 = {}
        local n2 = 0

        for v31, v32 in Children2 do
            local _ = v31 - 1

            if v32:IsA("SurfaceLight") == true then
                n2 += 1
                t4[n2] = v32
            end
        end

        local Children3 = v19.Triangles:GetChildren()

        local function v33(p10) -- line: 182
            return p10:IsA("BasePart")
        end

        local t5 = {}
        local n3 = 0

        for v34, v35 in Children3 do
            local _ = v34 - 1

            if v35:IsA("BasePart") == true then
                n3 += 1
                t5[n3] = v35
            end
        end

        p2:createPanelPatternGroups(t5, v5)

        local n4 = 0
        local n5 = 0

        v5:GiveTask(RunService.Heartbeat:Connect(function(p11) -- line: 200
            -- upvalues: v5 (copy), v19 (copy), v23 (copy), v24 (copy), t4 (copy), t5 (copy), n4 (ref), n5 (ref), p2 (copy), BalanceFile (copy)
            if v19.Parent == nil then
                v5:DoCleaning()

                return nil
            end

            n4 += p11

            local v36 = n4 / BalanceFile.NEW_YEARS_BALL_DROP_TIME

            if v36 >= 1 then
                v5:DoCleaning()

                return nil
            end

            n5 += p11

            if n5 > 0.5 then
                n5 = 0
                p2:changeBallPattern(t4, t5)
            end

            local v38 = v23:Lerp(v24, v36)
            local _ = v38 * CFrame.Angles(0, math.rad(6.283185307179586 * n4 * 4), 0)

            v19:PivotTo(v38)
        end))
    end)
end

function self.createPanelPatternGroups(_, p13, p14) -- line: 224
    -- upvalues: newYearsPatternMeta (copy)
    for _, v40 in newYearsPatternMeta do
        local t6 = {}
        local n6 = 1
        local v41 = false

        while true do
            local v42 = n6

            if v41 then
                n6 += 1
                v42 = n6
            else
                v41 = true
            end

            if n6 < v40.colors + 1 then
                local t7 = {}
                local n7 = 0

                for v43, v44 in p13 do
                    local _ = v43 - 1
                    local v45 = v40.symbol .. tostring(v42)

                    if string.match(v44.Name, v45) == v45 == true then
                        n7 += 1
                        t7[n7] = v44
                    end
                end

                table.insert(t6, t7)
                n6 = v42
                continue
            end

            break
        end

        v40.groups = t6
        p14:GiveTask(function() -- line: 261
            -- upvalues: v40 (copy)
            v40.groups = nil
        end)
    end
end

function self.changeBallPattern(_, _, _) -- line: 266
    -- upvalues: RandomUtil (copy), NEW_YEARS_BALL_COLOR_SET (copy), newYearsPatternMeta (copy)
    local v46 = RandomUtil.fromList(unpack(newYearsPatternMeta))
    local colors = v46.colors

    if v46.groups == nil then
        return nil
    end

    local v47 = RandomUtil.randomArraySelectN(NEW_YEARS_BALL_COLOR_SET, colors)
    local n8 = 0

    for _, v48 in v46.groups do
        for _, v49 in v48 do
            v49.Color = v47[n8 + 1]
        end

        n8 += 1

        if n8 == colors then
            break
        end
    end
end

function self.randomizeLightColors(_, p19, p20) -- line: 285
    -- upvalues: RandomUtil (copy)
    for _, v50 in p19 do
        v50.Color = RandomUtil.fromList(unpack(p20))
    end
end

function self.changeLighting(_, p22) -- line: 290
    -- upvalues: KnitClient (copy), v1 (copy), Linear (copy), Lighting (copy), default (copy), images (copy)
    local atmosphereModifier = KnitClient.Controllers.LightingController.atmosphereModifier

    if atmosphereModifier ~= nil then
        atmosphereModifier = atmosphereModifier:addModifier(20, {
            Density = 0.3,
            Offset = 0.3,
            Glare = 1,
            Haze = 0.75,
            Color = Color3.fromRGB(141, 141, 199),
            Decay = Color3.fromRGB(76, 82, 136)
        })
    end

    if atmosphereModifier then
        local atmosphereModifier2 = atmosphereModifier

        p22:GiveTask(function() -- line: 304
            -- upvalues: atmosphereModifier2 (copy)
            task.delay(20, function() -- line: 305
                -- upvalues: atmosphereModifier2 (copy)
                atmosphereModifier2:Destroy()
            end)
        end)
    end

    local t8 = {
        Ambient = Lighting.Ambient,
        Brightness = Lighting.Brightness,
        ColorShift_Bottom = Lighting.ColorShift_Bottom,
        ColorShift_Top = Lighting.ColorShift_Top,
        EnvironmentDiffuseScale = Lighting.EnvironmentDiffuseScale,
        EnvironmentSpecularScale = Lighting.EnvironmentSpecularScale,
        OutdoorAmbient = Lighting.OutdoorAmbient,
        ShadowSoftness = Lighting.ShadowSoftness,
        ExposureCompensation = Lighting.ExposureCompensation,
        ClockTime = Lighting.ClockTime
    }
    local t9 = {
        Brightness = 25,
        EnvironmentDiffuseScale = 0,
        EnvironmentSpecularScale = 1,
        ShadowSoftness = 0.3,
        ExposureCompensation = 0,
        ClockTime = 0,
        Ambient = Color3.fromRGB(61, 61, 79),
        ColorShift_Bottom = Color3.fromRGB(255, 255, 255),
        ColorShift_Top = Color3.fromRGB(184, 69, 255),
        OutdoorAmbient = Color3.fromRGB(107, 110, 115)
    }
    local v51 = KnitClient.Controllers.LightingController.lightingModifier:addModifier(20, t9)

    p22:GiveTask(function() -- line: 335
        -- upvalues: t8 (copy), t9 (copy), v51 (copy), v1 (copy), Linear (copy), default (copy)
        task.delay(20, function() -- line: 336
            -- upvalues: t8 (copy), t9 (copy), v51 (copy), v1 (copy), Linear (copy), default (copy)
            default(1, Linear, function(p23) -- line: 337
                -- upvalues: t8 (copy), t9 (copy), v51 (copy), v1 (copy)
                local v52 = v1.deepCopy(t9)

                for _, v53 in v1.entries(v52) do
                    local v54 = v53[1]
                    local v55 = v53[2]

                    if type(v55) == "number" then
                        v52[v54] = v55 * (1 - p23) + p23 * t8[v54]
                    end

                    if typeof(v55) == "Color3" then
                        v52[v54] = v55:Lerp(t8[v54], p23)
                    end
                end

                v51:setProperties(v52)
            end)
            task.delay(1, function() -- line: 351
                -- upvalues: v51 (copy)
                v51:Destroy()
            end)
        end)
    end)

    local v56 = KnitClient.Controllers.LightingController.skyModifier:addModifier(20, {
        CelestialBodiesShown = false,
        SkyboxBk = images.environments.skyboxes.skybox_bk_3,
        SkyboxDn = images.environments.skyboxes.skybox_dn_3,
        SkyboxFt = images.environments.skyboxes.skybox_ft_2,
        SkyboxLf = images.environments.skyboxes.skybox_lf_2,
        SkyboxRt = images.environments.skyboxes.skybox_rt_2,
        SkyboxUp = images.environments.skyboxes.skybox_up_4
    })

    p22:GiveTask(function() -- line: 365
        -- upvalues: v56 (copy)
        task.delay(20, function() -- line: 366
            -- upvalues: v56 (copy)
            v56:Destroy()
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
