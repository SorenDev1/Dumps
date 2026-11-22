-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, MathExtras, StatusModifier = out.DeviceUtil, out.MathExtras, out.StatusModifier
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, TweenService, Workspace = services.Players, services.TweenService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 19
        return "FovController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 25
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 29
    -- upvalues: MathExtras (copy), StatusModifier (copy), KnitController (copy), ClientStore (copy)
    KnitController.constructor(p1)
    p1.Name = "FovController"
    p1.fovMultiplier = 1
    p1.fov = 80
    p1.activeFOVTween = nil
    p1.fovOverrides = {}
    p1.fovModifier = StatusModifier.new(function(p2) -- line: 36
        -- upvalues: p1 (copy), MathExtras (copy), ClientStore (copy)
        local n1 = 0

        for _, v3 in p2 do
            local modifierMax = v3.modifierMax

            if modifierMax ~= 0 and modifierMax == modifierMax then
                modifierMax = modifierMax and v3.modifierMax <= p1:getFOV() / p1:getBaseFOV()
            end

            if (modifierMax == 0 or modifierMax ~= modifierMax or not modifierMax) and v3.fovMultiplier ~= nil then
                n1 += MathExtras:getPercentFromMultiplier(v3.fovMultiplier)
            end
        end

        p1.fovMultiplier = MathExtras:getMultiplierFromPercent(n1)
        p1:setFOV(ClientStore:getState().Settings.fov)
    end)
end

function self.KnitStart(p3) -- line: 54
    -- upvalues: KnitClient (copy), Players (copy), KnitController (copy), ClientStore (copy)
    KnitController.KnitStart(p3)
    Players.LocalPlayer.CharacterAdded:Connect(function() -- line: 56
        -- upvalues: p3 (copy)
        p3.fovModifier:clear()
    end)
    KnitClient.Controllers.CameraPerspectiveController.PerspectiveChanged:Connect(function(_) -- line: 60
        -- upvalues: p3 (copy), ClientStore (copy)
        p3:setFOV(ClientStore:getState().Settings.fov)
    end)
    ClientStore.changed:connect(function(p5, p6) -- line: 64
        -- upvalues: p3 (copy)
        if p5.Settings.fov ~= p6.Settings.fov then
            p3:setFOV(p5.Settings.fov)
        end
    end)
end

function self.addModifier(p7, p8) -- line: 70
    return p7.fovModifier:addModifier(p8)
end

function self.getFOVStatusModifier(p9) -- line: 73
    return p9.fovModifier
end

function self.getFOV(p10) -- line: 76
    return p10.fov
end

function self.getBaseFOV(_) -- line: 79
    -- upvalues: DeviceUtil (copy), KnitClient (copy), ClientStore (copy)
    local v4 = KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective()

    if DeviceUtil.isMobileControls() then
    end

    if v4 == 0 then
        return ClientStore:getState().Settings.fov
    end

    return ClientStore:getState().Settings.fov - 10
end

function self.setFOV(p12, p13) -- line: 95
    -- upvalues: DeviceUtil (copy), KnitClient (copy), Workspace (copy)
    local v5 = KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective()
    local v6 = if DeviceUtil.isMobileControls() then if v5 == 0 then p13 else p13 - 10 elseif v5 == 0 then p13 + 0 else p13 - 10

    Workspace.CurrentCamera.FieldOfView = v6 * p12.fovMultiplier
    p12.fov = v6 * p12.fovMultiplier
end

function self.playUIOpenFOVTween(p14) -- line: 111
    -- upvalues: TweenService (copy), Workspace (copy)
    local v7 = TweenService:Create(Workspace.CurrentCamera, TweenInfo.new(0.22, Enum.EasingStyle.Cubic), {
        FieldOfView = p14:getBaseFOV() + 10
    })

    p14.activeFOVTween = v7

    if next(p14.fovOverrides) == nil then
        v7:Play()

        local connection
        local connection2 = v7.Completed:Once(function() -- line: 122
            -- upvalues: p14 (copy), connection (ref)
            p14.activeFOVTween = nil
            connection:Disconnect()
        end)

        connection = v7.Destroying:Once(function() -- line: 126
            -- upvalues: p14 (copy), connection2 (copy)
            p14.activeFOVTween = nil
            connection2:Disconnect()
        end)
    end

    return v7
end

function self.playUICloseFOVTween(p15) -- line: 132
    -- upvalues: TweenService (copy), Workspace (copy)
    local v8 = TweenService:Create(Workspace.CurrentCamera, TweenInfo.new(0.22, Enum.EasingStyle.Cubic), {
        FieldOfView = p15:getBaseFOV()
    })

    p15.activeFOVTween = v8

    if next(p15.fovOverrides) == nil then
        v8:Play()

        local connection
        local connection2 = v8.Completed:Once(function() -- line: 143
            -- upvalues: p15 (copy), connection (ref)
            p15.activeFOVTween = nil
            connection:Disconnect()
        end)

        connection = v8.Destroying:Once(function() -- line: 147
            -- upvalues: p15 (copy), connection2 (copy)
            p15.activeFOVTween = nil
            connection2:Disconnect()
        end)
    end

    return v8
end

function self.setFOVOverride(p16, p17, p18, p19) -- line: 153
    p16.fovOverrides[p17] = {
        fov = p18,
        priority = p19
    }
end

function self.removeFOVOverride(p20, p21) -- line: 162
    p20.fovOverrides[p21] = nil
end

function self.disableActiveTween(p22) -- line: 167
    local activeFOVTween = p22.activeFOVTween

    if activeFOVTween ~= nil then
        activeFOVTween:Destroy()
    end
end

KnitClient.CreateController(self.new())

return nil
