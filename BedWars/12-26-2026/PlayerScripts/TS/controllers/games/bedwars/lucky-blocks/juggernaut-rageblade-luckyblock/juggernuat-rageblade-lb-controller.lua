-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local DeviceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").DeviceUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 19
        return "JuggernuatRagebladeLuckyBlockController"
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
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "JuggernuatRagebladeLbController"
    p1.swordMap = {}
end

function self.KnitStart(p2) -- line: 34
    -- upvalues: Flamework (copy), DeviceUtil (copy), KnitClient2 (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), KnitController (copy), EntityUtil (copy), default (copy)
    KnitController.KnitStart(p2)
    default.Client:Get("SpawnLuckyBlockJuggnautSword"):Connect(function(p3) -- line: 36
        -- upvalues: p2 (copy), Flamework (copy), DeviceUtil (copy), KnitClient2 (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), EntityUtil (copy)
        local clone = ReplicatedStorage.Assets.Effects.JuggernautRageBlade:Clone()

        clone.Parent = Workspace

        local Descendants = clone:GetDescendants()

        local function v3(p4) -- line: 41
            if p4:IsA("AudioPlayer") then
                p4:Play()
            end
        end

        for v4, v5 in Descendants do
            local _ = v4 - 1

            if v5:IsA("AudioPlayer") then
                v5:Play()
            end
        end

        if not clone then
            return
        end

        local PrimaryPart = clone.PrimaryPart

        if not PrimaryPart then
            return nil
        end

        p2.swordMap[p3.secret] = clone
        clone:SetAttribute("Secret", p3.secret)
        p3.position -= Vector3.new(0, 1, 0)
        clone:PivotTo(CFrame.new(p3.position))

        local v6 = KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
            ActionText = "Pick Up",
            ObjectText = "This Will Cost You Everything",
            HoldDuration = 3,
            RequiresLineOfSight = false,
            MaxActivationDistance = 5,
            Parent = PrimaryPart,
            ClickablePrompt = DeviceUtil.isMobileControls()
        })

        v6.Triggered:Connect(function(p5) -- line: 72
            -- upvalues: clone (copy), v6 (copy), p2 (copy), Flamework (copy), Players (copy), EntityUtil (copy)
            if p5 ~= Players.LocalPlayer then
                return
            end

            local v7 = EntityUtil:getEntity(p5)

            if v7 ~= nil then
                v7 = v7:isAlive()
            end

            if not v7 then
                return nil
            end

            if p2:useSword(clone) then
                v6:Destroy()
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendInfoNotification({
                    message = "You are now the Juggernaut!"
                })
            else
                v6:Destroy()
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                    message = "You are late! Somebody else has took the sword!"
                })
            end
        end)
    end)
    default.Client:Get("UseJuggernautSword"):Connect(function(p6) -- line: 100
        -- upvalues: p2 (copy)
        local v8 = p2.swordMap[p6.secret]

        if v8 then
            p2.swordMap[p6.secret] = nil
            v8:Destroy()
        end
    end)
end

function self.useSword(_, p8) -- line: 112
    -- upvalues: default (copy)
    local Secret = p8:GetAttribute("Secret")
    local v9 = default.Client:Get("UseLuckyBlockJuggSword"):CallServer({
        secret = Secret
    })

    if v9 == nil then
        v9 = false
    end

    return v9
end

KnitClient.CreateController(self.new())

return nil
