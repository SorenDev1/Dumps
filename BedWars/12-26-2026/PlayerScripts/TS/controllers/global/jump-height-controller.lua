-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local StatusModifier, WatchCharacter = out.StatusModifier, out.WatchCharacter
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, StarterPlayer, UserInputService, Workspace = services.Players, services.StarterPlayer, services.UserInputService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 19
        return "JumpHeightController"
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
    -- upvalues: StatusModifier (copy), StarterPlayer (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "JumpHeightController"
    p1.jumpSpeedMultiplier = 1
    p1.allowedAirJumps = 0
    p1.jumpModifier = StatusModifier.new(function(p2) -- line: 34
        -- upvalues: p1 (copy), StarterPlayer (copy)
        local v3 = false
        local n1 = 0
        local n2 = 0
        local n3 = 0

        for _, v4 in p2 do
            if v4.jumpHeightMultiplier ~= nil then
                if v4.jumpHeightMultiplier <= 0 then
                    v3 = true
                elseif v4.jumpHeightMultiplier < 1 then
                    n1 += 1 / v4.jumpHeightMultiplier
                elseif v4.jumpHeightMultiplier > 1 then
                    n2 += v4.jumpHeightMultiplier
                end
            end

            if v4.airJumps ~= nil then
                n3 += v4.airJumps
            end
        end

        if n1 == 0 then
            n1 = 1
        end

        if n2 == 0 then
            n2 = 1
        end

        p1.jumpSpeedMultiplier = if v3 then 0 else n2 / n1
        p1.allowedAirJumps = n3
        p1:setJumpHeight(StarterPlayer.CharacterJumpHeight)
    end)
end

function self.KnitStart(p3) -- line: 65
    -- upvalues: default (copy), WatchCharacter (copy), Players (copy), UserInputService (copy), Workspace (copy), KnitController (copy), default2 (copy)
    KnitController.KnitStart(p3)
    WatchCharacter(function(p4, p5, p6) -- line: 67
        -- upvalues: p3 (copy), default (copy), Players (copy), UserInputService (copy), Workspace (copy), default2 (copy)
        if p4 ~= Players.LocalPlayer then
            return nil
        end

        local v6 = p5:WaitForChild("Humanoid", 1)

        if if v6 == nil then v6 else v6:IsA("Humanoid") then
            p3.jumpModifier:clear()

            local v7 = false
            local v8 = false
            local n4 = 0
            local n5 = -1

            p6:GiveTask(v6.StateChanged:Connect(function(_, p8) -- line: 88
                -- upvalues: v8 (ref), n4 (ref), p3 (copy)
                if p8 == Enum.HumanoidStateType.Landed then
                    v8 = false
                    n4 = 0

                    for v9 in (p3.jumpModifier:getModifiers()) do
                        if v9.deleteWhenLanded then
                            p3.jumpModifier:removeModifier(v9)
                        end
                    end
                elseif p8 == Enum.HumanoidStateType.Freefall then
                    v8 = true
                end
            end))
            p6:GiveTask(UserInputService.JumpRequest:Connect(function() -- line: 105
                -- upvalues: v6 (copy), v7 (ref), v8 (ref), n4 (ref), n5 (ref), p3 (copy), Workspace (copy), default2 (copy)
                if v7 or p3.allowedAirJumps < 1 then
                    return nil
                end

                v7 = true

                local v10 = v8

                if v10 then
                    local v12 = n4 < p3.allowedAirJumps

                    v12 = v12 and n5 < Workspace:GetServerTimeNow()
                    v10 = v12
                end

                if v10 then
                    n5 = Workspace:GetServerTimeNow() + 0.25
                    default2.Client:Get("NotifyAirJump"):SendToServer()
                    n4 += 1
                    v6:ChangeState(Enum.HumanoidStateType.Jumping)
                end

                task.wait(0.25)
                v7 = false
            end))

            return
        end

        if p4.Character == p5 and p5:IsDescendantOf(Workspace) then
            default.Warn("[JumpHeightController] Could not find Humanoid for " .. p5:GetFullName())
        end

        return nil
    end)
end

function self.setJumpHeight(p9, p10) -- line: 125
    -- upvalues: Players (copy)
    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character:FindFirstChildOfClass("Humanoid")
    end

    if not Character then
        return nil
    end

    Character.JumpHeight = p10 * p9.jumpSpeedMultiplier
end

function self.getJumpModifier(p11) -- line: 136
    return p11.jumpModifier
end

KnitClient.CreateController(self.new())

return nil
