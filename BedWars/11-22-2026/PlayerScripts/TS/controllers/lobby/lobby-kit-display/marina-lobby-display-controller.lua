-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, TweenService = services.CollectionService, services.TweenService
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local PrismaticMarinaColors = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "kit", "jellyfish", "jellyfish-kit-util").PrismaticMarinaColors
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 21
        return "MarinaLobbyDisplayController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 27
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 31
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "MarinaLobbyDisplayController"
end

function self.KnitStart(p2) -- line: 35
    -- upvalues: CollectionService (copy), KnitController (copy)
    KnitController.KnitStart(p2)

    for v3, v4 in (CollectionService:GetTagged("PrismaticMarinaModel")) do
        local _ = v3 - 1

        if v4:IsA("Model") then
            p2:applyRGBEffect(v4)
        end
    end

    CollectionService:GetInstanceAddedSignal("PrismaticMarinaModel"):Connect(function(p3) -- line: 46
        -- upvalues: p2 (copy)
        if p3:IsA("Model") then
            p2:applyRGBEffect(p3)
        end
    end)

    for v5, v6 in (CollectionService:GetTagged("JellyfishLobbyDisplay")) do
        local _ = v5 - 1

        if v6:IsA("Model") then
            p2:setUpAnimations(v6)
        end
    end

    CollectionService:GetInstanceAddedSignal("JellyfishLobbyDisplay"):Connect(function(p4) -- line: 60
        -- upvalues: p2 (copy)
        if p4:IsA("Model") then
            p2:setUpAnimations(p4)
        end
    end)

    for v7, v8 in (CollectionService:GetTagged("PrismaticBanner")) do
        local _ = v7 - 1

        if v8:IsA("MeshPart") then
            p2:setUpRGBBanner(v8)
        end
    end

    CollectionService:GetInstanceAddedSignal("PrismaticBanner"):Connect(function(p5) -- line: 74
        -- upvalues: p2 (copy)
        if p5:IsA("MeshPart") then
            p2:setUpRGBBanner(p5)
        end
    end)
end

function self.setUpRGBBanner(_, p7) -- line: 80
    -- upvalues: Maid (copy), TweenService (copy)
    local t4 = {
        Color3.fromRGB(206, 15, 0),
        Color3.fromRGB(206, 79, 0),
        Color3.fromRGB(48, 160, 0),
        Color3.fromRGB(0, 142, 169),
        Color3.fromRGB(0, 16, 242),
        Color3.fromRGB(181, 37, 112)
    }

    task.spawn(function() -- line: 82
        -- upvalues: p7 (copy), t4 (copy), Maid (copy), TweenService (copy)
        local v9 = Maid.new()
        local Color3Value = Instance.new("Color3Value")

        Color3Value.Value = t4[1]
        v9:GiveTask(Color3Value.Changed:Connect(function(p8) -- line: 86
            -- upvalues: p7 (copy)
            p7.Color = p8
        end))

        local n1 = 1

        while p7.Parent ~= nil do
            local v10 = TweenService:Create(Color3Value, TweenInfo.new(3), {
                Value = t4[n1 + 1]
            })

            v10:Play()
            v10.Completed:Wait()
            n1 += 1

            if #t4 <= n1 then
                n1 = 0
            end
        end

        v9:DoCleaning()
    end)
end

function self.setUpAnimations(_, p10) -- line: 104
    -- upvalues: AnimationType (copy), GameAnimationUtil (copy)
    local AnimationController = Instance.new("AnimationController")

    AnimationController.Parent = p10

    local Animator = Instance.new("Animator")

    Animator.Parent = AnimationController

    local track = Animator:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.JELLYFISH_IDLE))

    task.delay(math.random() * 2, function() -- line: 110
        -- upvalues: track (copy)
        track:Play(nil, nil, 1 - math.random() * 0.5)
    end)
end

function self.applyRGBEffect(_, p12) -- line: 114
    -- upvalues: default (copy), ColorUtil (copy), Maid (copy), TweenService (copy), PrismaticMarinaColors (copy)
    local v11 = p12:WaitForChild("3DClothing", 3)

    if not v11 then
        default.Warn("[MarinaLobbyDisplayController] Timed out waiting for " .. p12:GetFullName() .. ".3DClothing")

        return nil
    end

    local v12 = v11:WaitForChild("Head", 3)

    if not v12 then
        default.Warn("[MarinaLobbyDisplayController] Timed out waiting for " .. v11:GetFullName() .. ".Head")

        return nil
    end

    local v13 = v12:WaitForChild("Prismatic_InnerHat", 3)

    if not v13 then
        default.Warn("[MarinaLobbyDisplayController] Timed out waiting for " .. v12:GetFullName() .. ".Prismatic_InnerHat")

        return nil
    end

    local v14 = v12:WaitForChild("Prismatic_Tentacles", 3)

    if not v14 then
        default.Warn("[MarinaLobbyDisplayController] Timed out waiting for " .. v12:GetFullName() .. ".Prismatic_Tentacles")

        return nil
    end

    local v15 = v11:WaitForChild("LowerTorso", 3)

    if not v15 then
        default.Warn("[MarinaLobbyDisplayController] Timed out waiting for " .. v11:GetFullName() .. ".LowerTorso")

        return nil
    end

    local v16 = v15:WaitForChild("Prismatic_Skirt", 3)

    if v16 then
        local t5 = {
            v13,
            v14,
            v16
        }
        local Children = v14:GetChildren()

        local function v17(p13) -- line: 147
            return p13:IsA("Decal")
        end

        local t6 = {}
        local n2 = 0

        for v18, v19 in Children do
            local _ = v18 - 1

            if v19:IsA("Decal") == true then
                n2 += 1
                t6[n2] = v19
            end
        end

        task.spawn(function() -- line: 161
            -- upvalues: p12 (copy), t5 (copy), t6 (copy), ColorUtil (copy), Maid (copy), TweenService (copy), PrismaticMarinaColors (copy)
            local v20 = Maid.new()
            local Color3Value = Instance.new("Color3Value")

            Color3Value.Value = PrismaticMarinaColors[1]
            v20:GiveTask(Color3Value.Changed:Connect(function(p14) -- line: 165
                -- upvalues: t5 (copy), t6 (copy), ColorUtil (copy)
                for v21, v22 in t5 do
                    local _ = v21 - 1

                    v22.Color = p14
                end

                for v23, v24 in t6 do
                    local _ = v23 - 1

                    v24.Color3 = ColorUtil.darken(p14, 0.3)
                end
            end))

            local n3 = 1

            while p12.Parent ~= nil do
                local v25 = TweenService:Create(Color3Value, TweenInfo.new(2), {
                    Value = PrismaticMarinaColors[n3 + 1]
                })

                v25:Play()
                v25.Completed:Wait()
                n3 += 1

                if #PrismaticMarinaColors <= n3 then
                    n3 = 0
                end
            end

            v20:DoCleaning()
        end)

        return
    end

    default.Warn("[MarinaLobbyDisplayController] Timed out waiting for " .. v15:GetFullName() .. ".Prismatic_Skirt")

    return nil
end

KnitClient.CreateController(self.new())

return nil
