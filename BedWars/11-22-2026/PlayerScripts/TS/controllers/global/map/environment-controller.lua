-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local GroupModifierBehavior, ModifierGroup = out.GroupModifierBehavior, out.ModifierGroup
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Lighting, Workspace = services.Lighting, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 20
        return "EnvironmentController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 26
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 30
    -- upvalues: GroupModifierBehavior (copy), ModifierGroup (copy), Maid (copy), make (copy), Lighting (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "EnvironmentController"
    p1.environmentMaid = Maid.new()
    p1.colorCorrectionModifier = ModifierGroup.new(Lighting:FindFirstChildOfClass("ColorCorrectionEffect") or make("ColorCorrectionEffect", {
        Parent = Lighting
    }), {
        baseProperties = {
            Contrast = 0.05,
            Saturation = 0,
            TintColor = Color3.fromRGB(255, 255, 255)
        },
        behavior = GroupModifierBehavior.Merge
    })
end

function self.KnitStart(p2) -- line: 45
    -- upvalues: KnitController (copy)
    KnitController.KnitStart(p2)
end

function self.setupEnvironment(p3, p4, p5) -- line: 48
    -- upvalues: KnitClient2 (copy), v1 (copy), make (copy), Lighting (copy), Workspace (copy)
    local v4 = if p5 == nil then 10 else p5

    p3.currentEnvironment = p4
    p3.environmentMaid:DoCleaning()

    if p4.Terrain then
        for _, v5 in v1.entries(p4.Terrain) do
            local v6 = v5[1]
            local v7 = v5[2]

            if v6 == "MaterialColors" then
                for _, v8 in v1.entries(p4.Terrain.MaterialColors) do
                    local v9 = v8[1]
                    local v10 = v8[2]

                    Workspace.Terrain:SetMaterialColor(v9, v10)
                end
            else
                Workspace.Terrain[v6] = v7
            end
        end
    end

    if p4.Clouds then
        local Children = Workspace.Terrain:GetChildren()
        local v11 = #Children - 1
        local v12 = false

        while true do
            if v12 then
                v11 -= 1
            else
                v12 = true
            end

            if not (v11 >= 0) then
                break
            end

            local v13 = Children[v11 + 1]

            if v13:IsA("Clouds") then
                v13:Destroy()
            end
        end

        local environmentMaid = p3.environmentMaid
        local t4 = {}

        for v14, v15 in p4.Clouds do
            t4[v14] = v15
        end

        t4.Parent = Workspace.Terrain
        environmentMaid:GiveTask(make("Clouds", t4))
    end

    if p4.BlurEffect then
        local environmentMaid = p3.environmentMaid
        local t5 = {}

        for v16, v17 in p4.BlurEffect do
            t5[v16] = v17
        end

        t5.Parent = Lighting
        environmentMaid:GiveTask(make("BlurEffect", t5))
    end

    if p4.BloomEffect then
        local environmentMaid = p3.environmentMaid
        local t6 = {}

        for v18, v19 in p4.BloomEffect do
            t6[v18] = v19
        end

        t6.Parent = Lighting
        environmentMaid:GiveTask(make("BloomEffect", t6))
    end

    if p4.DepthOfFieldEffect then
        local environmentMaid = p3.environmentMaid
        local t7 = {}

        for v20, v21 in p4.DepthOfFieldEffect do
            t7[v20] = v21
        end

        t7.Parent = Lighting
        environmentMaid:GiveTask(make("DepthOfFieldEffect", t7))
    end

    if p4.ColorCorrectionEffect then
        local environmentMaid, colorCorrectionModifier = p3.environmentMaid, p3.colorCorrectionModifier
        local t8 = {}

        for v22, v23 in p4.ColorCorrectionEffect do
            t8[v22] = v23
        end

        environmentMaid:GiveTask(colorCorrectionModifier:addModifier(v4, t8))
    end

    if p4.SunRaysEffect then
        local environmentMaid = p3.environmentMaid
        local sunRayModifier = KnitClient2.Controllers.LightingController.sunRayModifier
        local t9 = {}

        for v24, v25 in p4.SunRaysEffect do
            t9[v24] = v25
        end

        environmentMaid:GiveTask(sunRayModifier:addModifier(v4, t9))
    end

    if p4.Sky then
        local environmentMaid = p3.environmentMaid
        local skyModifier = KnitClient2.Controllers.LightingController.skyModifier
        local t10 = {}

        for v26, v27 in p4.Sky do
            t10[v26] = v27
        end

        environmentMaid:GiveTask(skyModifier:addModifier(v4, t10))
    end

    if p4.Lighting then
        local environmentMaid = p3.environmentMaid
        local lightingModifier = KnitClient2.Controllers.LightingController.lightingModifier
        local t11 = {}

        for v28, v29 in p4.Lighting do
            t11[v28] = v29
        end

        environmentMaid:GiveTask(lightingModifier:addModifier(v4, t11))
    end

    if p4.Atmosphere then
        local environmentMaid = p3.environmentMaid
        local v30 = KnitClient2.Controllers.LightingController:getAtmosphereModifier()
        local t12 = {}

        for v31, v32 in p4.Atmosphere do
            t12[v31] = v32
        end

        environmentMaid:GiveTask(v30:addModifier(v4, t12))
    end
end

function self.cleanupEnvironment(p6) -- line: 175
    p6.environmentMaid:DoCleaning()
end

function self.enableLighting(p7, p8, p9) -- line: 178
    -- upvalues: KnitClient2 (copy)
    local v33 = if p9 == nil then 10 else p9

    if p8.Lighting then
        local environmentMaid = p7.environmentMaid
        local lightingModifier = KnitClient2.Controllers.LightingController.lightingModifier
        local t13 = {}

        for v34, v35 in p8.Lighting do
            t13[v34] = v35
        end

        environmentMaid:GiveTask(lightingModifier:addModifier(v33, t13))
    end
end

function self.getCurrentEnvironment(p10) -- line: 193
    return p10.currentEnvironment
end

KnitClient.CreateController(self.new())

return nil
