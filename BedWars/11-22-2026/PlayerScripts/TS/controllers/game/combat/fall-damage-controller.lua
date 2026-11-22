-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local WatchCharacter = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCharacter
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService, Workspace = services.Players, services.RunService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 20
        return "FallDamageController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 26
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 30
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "FallDamageController"
    p1.additionalRegisteredVelocity = 0
end

function self.KnitStart(p2) -- line: 35
    -- upvalues: default (copy), BlockEngine (copy), WatchCharacter (copy), Players (copy), RunService (copy), Workspace (copy), ClientSyncEvents (copy), BLOCK_SIZE (copy), default2 (copy)
    local GroundHit = default2.Client:Get("GroundHit")

    WatchCharacter(function(p3, p4) -- line: 37
        -- upvalues: p2 (copy), GroundHit (copy), default (copy), BlockEngine (copy), Players (copy), RunService (copy), Workspace (copy), ClientSyncEvents (copy), BLOCK_SIZE (copy)
        if Players.LocalPlayer ~= p3 then
            return
        end

        local v3 = Vector3.new(0, 0, 0)
        local v4 = false

        RunService:BindToRenderStep("VelocityTracking", Enum.RenderPriority.Last.Value, function(_) -- line: 41
            -- upvalues: v3 (ref), v4 (ref), Players (copy)
            if not v4 then
                return
            end

            local Character = Players.LocalPlayer.Character

            if Character ~= nil then
                Character = Character.PrimaryPart

                if Character ~= nil then
                    Character = Character.AssemblyLinearVelocity
                end
            end

            v3 = Character or Vector3.new(0, 0, 0)
        end)

        local v5 = p4:WaitForChild("Humanoid", 5)

        if not v5 then
            if p3.Character == p4 and p4:IsDescendantOf(Workspace) then
                default.Warn("FallDamageController: \"Humanoid\" did not appear under " .. p4:GetFullName())
            end

            return nil
        end

        v5.StateChanged:Connect(function(p6, p7) -- line: 65
            -- upvalues: p4 (copy), v3 (ref), v4 (ref), v5 (copy), p2 (copy), GroundHit (copy), BlockEngine (copy), Workspace (copy), ClientSyncEvents (copy), BLOCK_SIZE (copy)
            if p4.PrimaryPart == nil then
                return nil
            end

            if p7 == Enum.HumanoidStateType.Freefall then
                v4 = true
            elseif p6 == Enum.HumanoidStateType.Freefall and p7 == Enum.HumanoidStateType.Landed then
                local PrimaryPart = p4.PrimaryPart
                local v6

                if PrimaryPart then
                    local v7 = PrimaryPart.Size.Y / 2 + v5.HipHeight + 0.25 * BLOCK_SIZE
                    local v8 = false
                    local v9 = 0
                    local v10 = PrimaryPart.Position - Vector3.new(0, v7, 0)

                    while true do
                        if v8 then
                            v9 += 1
                        else
                            v8 = true
                        end

                        if v9 < 5 then
                            if BlockEngine:getStore():getBlockAt(BlockEngine:getBlockPosition(v10)) then
                                break
                            end

                            local v11 = PrimaryPart.Size.Y / 2 + v5.HipHeight + 0.25 * BLOCK_SIZE + v9 * BLOCK_SIZE

                            v10 = PrimaryPart.Position - Vector3.new(0, v11, 0)
                            continue
                        end

                        break
                    end

                    v6 = BlockEngine:getStore():getBlockAt(BlockEngine:getBlockPosition(v10))
                end

                local v13 = v3 + Vector3.new(0, p2.additionalRegisteredVelocity, 0)

                p2.additionalRegisteredVelocity = 0
                GroundHit:SendToServer(v6, v13, Workspace:GetServerTimeNow())
                ClientSyncEvents.GroundTouch:fire(v6, v13)
            end
        end)
    end)
end

function self.countCurrentVelocityTowardNextFall(_) -- line: 113
end

return {
    FallDamageController = KnitClient.CreateController(self.new())
}
