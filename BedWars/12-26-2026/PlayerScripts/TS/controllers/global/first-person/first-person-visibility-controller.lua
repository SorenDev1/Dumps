-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local WatchCharacter, WatchCollectionTag = out.WatchCharacter, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, HttpService, Players, Workspace = services.CollectionService, services.HttpService, services.Players, services.Workspace
local t = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "t", "lib", "ts").t
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "attribute-config")
local EffectTransparencyFP = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "typesafe-attributes").Attribute.new("EffectTransparencyFP", t.optional(t.NumberSequence))
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 25
        return "FirstPersonVisibilityController"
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
    p1.Name = "FirstPersonVisibilityController"
    p1.instanceMap = {}
    p1.thirdPersonDataSave = {}
end

function self.KnitStart(p2) -- line: 41
    -- upvalues: WatchCharacter (copy), WatchCollectionTag (copy), KnitClient (copy), Players (copy)
    WatchCharacter(function(p3, p4) -- line: 42
        -- upvalues: p2 (copy), Players (copy)
        if p3 == Players.LocalPlayer then
            p2:updateAll(p4)
            p4.DescendantAdded:Connect(function(p5) -- line: 45
                -- upvalues: p2 (copy)
                p2:update(p5)
            end)
        end
    end)
    KnitClient.Controllers.CameraPerspectiveController.PerspectiveChanged:Connect(function() -- line: 50
        -- upvalues: p2 (copy), Players (copy)
        p2:updateAll(Players.LocalPlayer.Character)
    end)
    WatchCollectionTag("FirstPersonHidden", function(p6) -- line: 54
        -- upvalues: p2 (copy)
        p2:update(p6)
    end)
end

function self.updateAll(p7, p8) -- line: 58
    -- upvalues: CollectionService (copy)
    if p8 then
        for _, descendant in p8:GetDescendants() do
            p7:update(descendant)
        end
    end

    for _, v5 in (CollectionService:GetTagged("FirstPersonHidden")) do
        local t4 = {}
        local v6 = #t4
        local Descendants = v5:GetDescendants()
        local v7 = #Descendants

        table.move(Descendants, 1, v7, v6 + 1, t4)
        t4[v6 + v7 + 1] = v5

        for _, v8 in t4 do
            p7:update(v8)
        end
    end
end

function self.update(p9, p10) -- line: 78
    -- upvalues: KnitClient (copy), v1 (copy), CollectionService (copy), Workspace (copy)
    if not p10:IsDescendantOf(Workspace) or p10:GetAttribute("FirstPersonVisible_UpdateDisabled") == true then
        return nil
    end

    local v9 = KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective()

    if p10:IsA("BasePart") and p10:GetAttribute("LocalTransparency") ~= nil then
        p10.LocalTransparencyModifier = p10:GetAttribute("LocalTransparency")
    end

    local FirstPersonVisible = p10:GetAttribute("FirstPersonVisible")
    local FirstPersonHidden = CollectionService:HasTag(p10, "FirstPersonHidden")

    if FirstPersonVisible == nil and not FirstPersonHidden then
        return nil
    end

    local v10 = p9:createVisiblityAttributesConfig(p10)
    local v11 = v1.values(v10.Values)

    local function v12(p11) -- line: 100
        return p11 ~= nil
    end

    local v13 = false

    for v14, v15 in v11 do
        local _ = v14 - 1

        if v15 ~= nil then
            v13 = true
            break
        end
    end

    if v13 then
        if v9 == 0 then
            p9:setFirstPersonAttributes(p10)
        else
            p9:applyThirdPersonSave(p10)
        end
    else
        if FirstPersonVisible == false then
            FirstPersonHidden = true
        end

        if p10:IsA("Beam") or p10:IsA("ParticleEmitter") or p10:IsA("Trail") or p10:IsA("BillboardGui") or p10:IsA("SurfaceGui") then
            if v9 == 0 and FirstPersonHidden then
                if p10:IsA("ParticleEmitter") then
                    p10:Clear()
                end

                p10.Enabled = false
            else
                p10.Enabled = true
            end
        end

        if p10:IsA("BasePart") or p10:IsA("MeshPart") then
            if v9 == 0 and FirstPersonHidden then
                p10.Transparency = 1
            else
                local InitialTransparency = p10:GetAttribute("InitialTransparency")

                if InitialTransparency ~= 0 and InitialTransparency == InitialTransparency and InitialTransparency ~= "" and InitialTransparency then
                    p10.Transparency = p10:GetAttribute("InitialTransparency")
                else
                    p10.Transparency = 0
                end
            end
        end
    end
end

function self.setFirstPersonAttributes(p12, p13) -- line: 147
    -- upvalues: v1 (copy)
    local t5 = {}
    local v16 = p12:createVisiblityAttributesConfig(p13)
    local v17 = v1.values(v16.Values)

    local function v18(p14) -- line: 152
        return p14 ~= nil
    end

    local v19 = false

    for v20, v21 in v17 do
        local _ = v20 - 1

        if v21 ~= nil then
            v19 = true
            break
        end
    end

    if not v19 then
        return nil
    end

    if p13:IsA("Beam") or p13:IsA("ParticleEmitter") or p13:IsA("Trail") then
        local EffectTransparencyFP = v16.Values.EffectTransparencyFP

        if EffectTransparencyFP then
            t5.EffectTransparencyFP = p13.Transparency
            p13.Transparency = EffectTransparencyFP
        end
    end

    local v22 = p12:getOrCreateInstanceId(p13)

    p12.thirdPersonDataSave[v22] = t5
end

function self.applyThirdPersonSave(p15, p16) -- line: 178
    local v23 = p15:getOrCreateInstanceId(p16)
    local v24 = p15.thirdPersonDataSave[v23]

    if (p16:IsA("Beam") or p16:IsA("ParticleEmitter") or p16:IsA("Trail")) and (if v24 == nil then v24 else v24.EffectTransparencyFP) then
        if v24 ~= nil then
            p16.Transparency = v24.EffectTransparencyFP
        else
            p16.Transparency = v24
        end
    end

    p15.thirdPersonDataSave[v23] = nil
end

function self.getOrCreateInstanceId(p17, p18) -- line: 196
    -- upvalues: HttpService (copy)
    local FirstPersonVisibleId = p18:GetAttribute("FirstPersonVisibleId")

    if FirstPersonVisibleId ~= nil then
        return FirstPersonVisibleId
    end

    local v25 = HttpService:GenerateGUID(false)

    p18:SetAttribute("FirstPersonVisibleId", v25)
    p17.instanceMap[v25] = p18
    p18.Destroying:Once(function() -- line: 207
        -- upvalues: p17 (copy), v25 (copy)
        p17.instanceMap[v25] = nil
        p17.thirdPersonDataSave[v25] = nil
    end)

    return v25
end

function self.createVisiblityAttributesConfig(_, p20) -- line: 213
    -- upvalues: v2 (copy), EffectTransparencyFP (copy)
    return v2.new(p20, { EffectTransparencyFP })
end

return {
    FirstPersonVisibilityController = KnitClient.CreateController(self.new())
}
