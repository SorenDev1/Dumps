-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local WatchPlayerCharacter = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchPlayerCharacter
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, RunService, Workspace = services.CollectionService, services.Players, services.RunService, services.Workspace
local signal = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "signal")
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local v2 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "screen-space")
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local Setting = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "settings", "settings-types").Setting
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local VignetteApp = RuntimeLib.import(script, script.Parent, "vignette-app").VignetteApp
local VignetteMeta = RuntimeLib.import(script, script.Parent, "vignette-meta").VignetteMeta
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 32
        return "VignetteController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 38
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 42
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "VignetteController"
    p1.activeVignetteMaid = {}
    p1.enableOnScreenEffects = true
    p1.maid = Maid.new()
end

function self.KnitStart(p2) -- line: 49
    -- upvalues: default (copy), WatchPlayerCharacter (copy), v1 (copy), Players (copy), Workspace (copy), ClientSyncEvents (copy), KnitController (copy), ClientStore (copy), EntityUtil (copy), default2 (copy), Setting (copy), VignetteMeta (copy)
    KnitController.KnitStart(p2)
    p2.maid:GiveTask(ClientSyncEvents.SettingChanged:connect(function(p3) -- line: 51
        -- upvalues: p2 (copy), ClientStore (copy), Setting (copy)
        if p3.setting == Setting.ENABLE_ON_SCREEN_EFFECTS then
            p2.enableOnScreenEffects = ClientStore:getState().Settings.enable_on_screen_effects

            if not p2.enableOnScreenEffects then
                p2:destroyAllVignettes()
            end
        end
    end))
    p2.enableOnScreenEffects = ClientStore:getState().Settings.enable_on_screen_effects
    p2.maid:GiveTask(Players.LocalPlayer.CharacterRemoving:Connect(function() -- line: 60
        -- upvalues: p2 (copy)
        p2:destroyAllVignettes()
    end))
    p2.maid:GiveTask(WatchPlayerCharacter(Players.LocalPlayer, function(p4, p5) -- line: 63
        -- upvalues: p2 (copy), default (copy), Players (copy), Workspace (copy)
        local v5 = p4:WaitForChild("Humanoid", 5)

        if not (if v5 == nil then v5 else v5:IsA("Humanoid")) then
            if Players.LocalPlayer.Character == p4 and p4:IsDescendantOf(Workspace) then
                default.Warn("[VignetteController] Local character Humanoid was not available after 5 seconds.")
            end

            return nil
        end

        p5:GiveTask(v5.Died:Connect(function() -- line: 76
            -- upvalues: p2 (copy)
            p2:destroyAllVignettes()
        end))
    end))
    p2.maid:GiveTask(ClientSyncEvents.StatusEffectAdded:connect(function(p6) -- line: 80
        -- upvalues: p2 (copy), v1 (copy), Players (copy), EntityUtil (copy), VignetteMeta (copy)
        local v6 = EntityUtil:getPlayerFromEntityInstance(p6.entityInstance)

        if not v6 or v6 ~= Players.LocalPlayer then
            return nil
        end

        local v7

        for v8, v9 in (v1.entries(VignetteMeta)) do
            local _ = v8 - 1
            local _ = v9[1]
            local statusEffectType = v9[2].statusEffectType

            if statusEffectType ~= nil then
                local statusEffect = p6.statusEffect

                statusEffectType = table.find(statusEffectType, statusEffect) ~= nil
            end

            if statusEffectType == true then
                v7 = v9
                break
            end

            v7 = nil
        end

        if v7 ~= nil then
            v7 = v7[1]
        end

        if not v7 then
            return nil
        end

        p2:createVignette(v7)
    end))
    p2.maid:GiveTask(ClientSyncEvents.StatusEffectRemoved:connect(function(p7) -- line: 118
        -- upvalues: p2 (copy), v1 (copy), Players (copy), EntityUtil (copy), VignetteMeta (copy)
        local v10 = EntityUtil:getPlayerFromEntityInstance(p7.entityInstance)

        if not v10 or v10 ~= Players.LocalPlayer then
            return nil
        end

        local v11

        for v12, v13 in (v1.entries(VignetteMeta)) do
            local _ = v12 - 1
            local _ = v13[1]
            local statusEffectType = v13[2].statusEffectType

            if statusEffectType ~= nil then
                local statusEffect = p7.statusEffect

                statusEffectType = table.find(statusEffectType, statusEffect) ~= nil
            end

            if statusEffectType == true then
                v11 = v13
                break
            end

            v11 = nil
        end

        if v11 ~= nil then
            v11 = v11[1]
        end

        if not v11 then
            return nil
        end

        p2:destroyVignette(v11)
    end))
    p2.maid:GiveTask(function() -- line: 156
        -- upvalues: p2 (copy)
        p2:destroyAllVignettes()
    end)
    p2.maid:GiveTask(default2.Client:Get("CreateVignette"):Connect(function(p8) -- line: 159
        -- upvalues: p2 (copy)
        local vignetteType = p8.vignetteType

        if not vignetteType then
            return nil
        end

        p2:createVignette(vignetteType)
    end))
    p2.maid:GiveTask(default2.Client:Get("DestroyVignette"):Connect(function(p9) -- line: 166
        -- upvalues: p2 (copy)
        local vignetteType = p9.vignetteType

        if not vignetteType then
            return nil
        end

        p2:destroyVignette(vignetteType)
    end))
end

function self.createVignette(p10, p11, p12) -- line: 174
    -- upvalues: KnitClient (copy), Maid (copy), VignetteMeta (copy)
    if not p10.enableOnScreenEffects then
        return nil
    end

    local v14 = VignetteMeta[p11]

    if not v14 or p10.activeVignetteMaid[p11] ~= nil then
        return nil
    end

    local v15 = Maid.new()

    if v14.particle then
        local t4 = {}
        local emitters = v14.particle.emitters

        local function v16(p13) -- line: 191
            -- upvalues: t4 (copy)
            if p13:IsA("ParticleEmitter") then
                table.insert(t4, p13)
            elseif p13:IsA("Folder") then
                for v17, child in (p13:GetChildren()) do
                    local _ = v17 - 1

                    if child:IsA("ParticleEmitter") then
                        table.insert(t4, child)
                    end
                end
            end
        end

        for v18, v19 in emitters do
            v16(v19, v18 - 1, emitters)
        end

        v15:GiveTask(KnitClient.Controllers.VignetteController:createParticlesVignette({
            particleEmitters = t4,
            offset = v14.particle.offset,
            fadeOutDuration = v14.particle.fadeOutDuration,
            fadeInDuration = v14.particle.fadeInDuration,
            shouldShow = v14.particle.shouldShow,
            transparencyMultiplier = if p12 == nil then p12 else p12.transparencyMultiplier,
            config = {
                Rate = if p12 == nil then p12 else p12.maxRate
            }
        }))
    end

    if v14.vignette then
        local VignetteController = KnitClient.Controllers.VignetteController
        local t7 = {}

        for v20, v21 in v14.vignette do
            t7[v20] = v21
        end

        t7.fadeOutDuration = v14.vignette.fadeOutDuration
        t7.fadeInDuration = v14.vignette.fadeInDuration
        v15:GiveTask(VignetteController:createRadialVignette(t7))
    end

    p10.activeVignetteMaid[p11] = v15
end

function self.destroyVignette(p14, p15) -- line: 254
    local v22 = p14.activeVignetteMaid[p15]

    if v22 ~= nil then
        v22:Destroy()
    end

    p14.activeVignetteMaid[p15] = nil
end

function self.destroyAllVignettes(p16) -- line: 265
    local activeVignetteMaid = p16.activeVignetteMaid

    local function v23(p17) -- line: 267
        p17:Destroy()
    end

    for _, v24 in activeVignetteMaid do
        v24:Destroy()
    end

    table.clear(p16.activeVignetteMaid)
end

function self.createRadialVignette(_, p19) -- line: 275
    -- upvalues: default (copy), Maid (copy), src2 (copy), Players (copy), signal (copy), VignetteApp (copy)
    local v25 = Maid.new()
    local v26 = signal.new()

    v25:GiveTask(v26)

    local v27 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

    if v27 then
        local t8 = {}

        for v28, v29 in p19 do
            t8[v28] = v29
        end

        t8.signalDestroy = v26

        local v30 = src2.mount(src2.createElement(VignetteApp, t8), v27)

        v25:GiveTask(function() -- line: 291
            -- upvalues: v30 (copy), src2 (copy)
            src2.unmount(v30)
        end)

        local v31 = Maid.new()

        v31:GiveTask(function() -- line: 295
            -- upvalues: p19 (copy), v25 (copy), v26 (copy)
            if not v25 then
                return nil
            end

            v26:Fire()

            local fadeOutDuration = p19.fadeOutDuration

            if fadeOutDuration ~= 0 and fadeOutDuration == fadeOutDuration then
                fadeOutDuration = fadeOutDuration and p19.fadeOutDuration > 0
            end

            if fadeOutDuration ~= 0 and fadeOutDuration == fadeOutDuration and fadeOutDuration then
                task.delay(p19.fadeOutDuration, function() -- line: 305
                    -- upvalues: v25 (copy)
                    v25:Destroy()
                end)
            else
                v25:Destroy()
            end
        end)

        return v31
    end

    default.Warn("[VignetteController] PlayerGui was not available after 5 seconds.")

    return v25
end

function self.createParticlesVignette(p20, p21) -- line: 314
    -- upvalues: KnitClient2 (copy), Maid (copy), RunService (copy), Workspace (copy), v2 (copy), EffectUtil (copy)
    local v32 = p20:createVignettePart()

    p20:initializeParticles(v32, p21.particleEmitters, Enum.NormalId.Left, p21.config, p21.fadeInDuration, p21.disableCloning)
    v32.Parent = Workspace.CurrentCamera

    local v33 = p20:createVignettePart()

    p20:initializeParticles(v33, p21.particleEmitters, Enum.NormalId.Right, p21.config, p21.fadeInDuration, p21.disableCloning)
    v33.Parent = Workspace.CurrentCamera

    local v34 = p20:createVignettePart()

    p20:initializeParticles(v34, p21.particleEmitters, Enum.NormalId.Bottom, p21.config, p21.fadeInDuration, p21.disableCloning)
    v34.Parent = Workspace.CurrentCamera

    local v35 = p20:createVignettePart()

    p20:initializeParticles(v35, p21.particleEmitters, Enum.NormalId.Top, p21.config, p21.fadeInDuration, p21.disableCloning)
    v35.Parent = Workspace.CurrentCamera

    local v36 = Maid.new()
    local n1 = 0
    local n2 = 0

    if p21.transparencyMultiplier and (p21.fadeInDuration == nil or not (p21.fadeInDuration > 0)) then
        local v37 = p21.transparencyMultiplier()

        n2 = v37
        EffectUtil:setEffectTransparencyStrength({
            v32,
            v33,
            v34,
            v35
        }, v37)
    end

    v36:GiveTask(RunService.RenderStepped:Connect(function(p22) -- line: 336
        -- upvalues: p21 (copy), v32 (copy), v33 (copy), v34 (copy), v35 (copy), n1 (ref), n2 (ref), KnitClient2 (copy), Workspace (copy), v2 (copy), EffectUtil (copy)
        if p21.shouldShow and p21.shouldShow() == false then
            v32.CFrame = CFrame.new(1e999, 0, 0)
            v33.CFrame = CFrame.new(1e999, 0, 0)
            v34.CFrame = CFrame.new(1e999, 0, 0)
            v35.CFrame = CFrame.new(1e999, 0, 0)

            return nil
        end

        n1 += p22

        if p21.transparencyMultiplier and n1 > 0.3 then
            n1 = 0

            local v38 = p21.transparencyMultiplier()

            if v38 ~= n2 then
                n2 = v38
                EffectUtil:setEffectTransparencyStrength({
                    v32,
                    v33,
                    v34,
                    v35
                }, v38)
            end
        end

        local v40 = Vector3.new(1, v2.ScreenHeightToWorldHeight(v2.ViewSizeY(), -4, KnitClient2.Controllers.FovController:getBaseFOV()) * 1.2, 1)
        local v42 = Vector3.new(v2.ScreenWidthToWorldWidth(v2.ViewSizeX(), -4, KnitClient2.Controllers.FovController:getBaseFOV()) * 1.2, 1, 1)
        local _CFrame = Workspace.CurrentCamera.CFrame
        local v43 = v2.ScreenWidthToWorldWidth(-v2.ViewSizeX() / 2, -4)
        local offset = p21.offset

        if offset == nil then
            offset = 0
        end

        v32.CFrame = _CFrame * CFrame.new(v43, 0, -4.5 - offset)

        local _CFrame2 = Workspace.CurrentCamera.CFrame
        local v45 = v2.ScreenWidthToWorldWidth(v2.ViewSizeX() / 2, -4)
        local offset2 = p21.offset

        if offset2 == nil then
            offset2 = 0
        end

        v33.CFrame = _CFrame2 * CFrame.new(v45, 0, -4.5 - offset2)

        local _CFrame3 = Workspace.CurrentCamera.CFrame
        local v47 = v2.ScreenHeightToWorldHeight(-v2.ViewSizeY() / 2, -4)
        local offset3 = p21.offset

        if offset3 == nil then
            offset3 = 0
        end

        v34.CFrame = _CFrame3 * CFrame.new(0, v47, -4.5 - offset3)

        local _CFrame4 = Workspace.CurrentCamera.CFrame
        local v49 = v2.ScreenHeightToWorldHeight(v2.ViewSizeY() / 2, -4)
        local offset4 = p21.offset

        if offset4 == nil then
            offset4 = 0
        end

        v35.CFrame = _CFrame4 * CFrame.new(0, v49, -4.5 - offset4)
        v32.Size = v40
        v33.Size = v40
        v34.Size = v42
        v35.Size = v42
    end))
    v36:GiveTask(v32)
    v36:GiveTask(v33)
    v36:GiveTask(v34)
    v36:GiveTask(v35)

    local t9 = {
        v32,
        v33,
        v34,
        v35
    }
    local v51 = Maid.new()

    v51:GiveTask(function() -- line: 403
        -- upvalues: p21 (copy), v36 (copy), t9 (copy), EffectUtil (copy)
        local fadeOutDuration = p21.fadeOutDuration

        if fadeOutDuration ~= 0 and fadeOutDuration == fadeOutDuration then
            fadeOutDuration = fadeOutDuration and p21.fadeOutDuration > 0
        end

        if fadeOutDuration == 0 or fadeOutDuration ~= fadeOutDuration or not fadeOutDuration then
            v36:Destroy()

            return
        end

        for v52, v53 in t9 do
            local _ = v52 - 1

            EffectUtil:toggleEffects(v53, false, p21.fadeOutDuration)
        end

        task.delay(p21.fadeOutDuration, function() -- line: 415
            -- upvalues: v36 (copy)
            v36:Destroy()
        end)
    end)

    return v51
end

function self.createVignettePart(_) -- line: 424
    -- upvalues: make (copy), Workspace (copy)
    return make("Part", {
        Size = Vector3.new(1, 1, 1),
        CanCollide = false,
        Transparency = 1,
        Anchored = true,
        Parent = Workspace.CurrentCamera
    })
end

function self.initializeParticles(_, p25, p26, p27, p28, p29, p30) -- line: 433
    -- upvalues: v1 (copy), CollectionService (copy), EffectUtil (copy)
    for _, v54 in p26 do
        local v55 = if p30 then v54 else v54:Clone()

        v55.LockedToPart = true
        v55.ZOffset = 3

        if p28 then
            v1.assign(v55, p28)
        end

        v55.EmissionDirection = p27

        if v55:HasTag("visualizer_hidden_in_first") then
            CollectionService:RemoveTag(v55, "visualizer_hidden_in_first")
        end

        local FirstPersonHidden = v55:GetAttribute("FirstPersonHidden")

        if FirstPersonHidden ~= 0 and FirstPersonHidden == FirstPersonHidden and FirstPersonHidden ~= "" and FirstPersonHidden then
            v55:SetAttribute("FirstPersonHidden", nil)
        end

        v55.Parent = p25
    end

    local v56 = if p29 == 0 then p29 elseif p29 == p29 then p29 and p29 > 0 else p29

    if v56 ~= 0 and v56 == v56 and v56 then
        EffectUtil:toggleEffects(p25, true, p29)
    end
end

KnitClient.CreateController(self.new())

return nil
