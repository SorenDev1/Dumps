-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService, Workspace = services.Players, services.RunService, services.Workspace
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "BatteryController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 22
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 26
    -- upvalues: Maid (copy), BedwarsKit (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.BATTERY)
    p1.Name = "BatteryController"
    p1.maid = Maid.new()
end

function self.onKitLocalActivated(_, p3) -- line: 31
    -- upvalues: KnitClient (copy), Players (copy), RunService (copy), Workspace (copy), default (copy)
    p3:GiveTask(RunService.Heartbeat:Connect(function() -- line: 32
        -- upvalues: KnitClient (copy), Players (copy), Workspace (copy), default (copy)
        local Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character = Character.PrimaryPart
        end

        if not Character then
            return nil
        end

        local v3 = OverlapParams.new()

        v3.MaxParts = 0

        for _, v4 in (Workspace:GetPartBoundsInRadius(Players.LocalPlayer.Character:GetPivot().Position, 6, v3)) do
            if v4:IsA("BasePart") then
                local v5 = KnitClient.Controllers.BatteryEffectsController:getBatteryIdFromPart(v4)

                if v5 ~= 0 and v5 == v5 and v5 then
                    local v6 = KnitClient.Controllers.BatteryEffectsController:getBatteryInfo(v5)

                    if v6 and v6.activateTime < Workspace:GetServerTimeNow() and v6.consumeTime + 0.5 < Workspace:GetServerTimeNow() then
                        v6.consumeTime = Workspace:GetServerTimeNow()
                        default.Client:Get("ConsumeBattery"):SendToServer({
                            batteryId = v5
                        })

                        return
                    end
                end
            end
        end
    end))
end

function self.onKitLocalDeactivated(_) -- line: 62
end

function self.onKitReplicationActivated(_, _) -- line: 64
end

function self.onKitReplicationDeactivated(_) -- line: 66
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 68
end

function self.onAbilityUsed(_, _, _) -- line: 70
end

KnitClient.CreateController(self.new())

return nil
