-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService, Workspace = services.Players, services.RunService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "PickupEffectController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 20
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 24
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "PickupEffectController"
end

function self.KnitStart(p2) -- line: 28
    -- upvalues: KnitController (copy)
    KnitController.KnitStart(p2)
end

function self.playEffect(_, p4, p5) -- line: 31
    -- upvalues: Maid (copy), Players (copy), RunService (copy), Workspace (copy)
    local v3 = p5
    local Character = p5

    if p5 == nil then
        Character = Players.LocalPlayer.Character
        v3 = Character
    end

    local v4 = Maid.new()
    local _CFrame = p4.CFrame
    local v5 = math.random() * 3.141592653589793 * 2
    local v8 = Vector3.new(math.cos(v5), 0, (math.sin(v5))) * 3

    if not (if Character == nil then Character else Character.PrimaryPart) then
        return nil
    end

    local PrimaryPartCFrame = Character:GetPrimaryPartCFrame()
    local t4 = {}

    t4[1] = PrimaryPartCFrame

    local n1 = 0

    v4:GiveTask(RunService.Heartbeat:Connect(function(p6) -- line: 52
        -- upvalues: v3 (ref), p4 (copy), v4 (copy), _CFrame (copy), v8 (copy), t4 (copy), n1 (ref), Workspace (copy)
        local v9 = v3

        if v9 ~= nil then
            v9 = v9.PrimaryPart

            if v9 ~= nil then
                v9 = v9.CFrame
            end
        end

        if v9 then
            local v10 = p6 * 80
            local Magnitude = (t4[1].Position - v9.Position).Magnitude
            local v11 = v10 / Magnitude

            if Magnitude > 20 then
                v11 = (Magnitude - 20 + v10) / Magnitude
            end

            t4[1] = t4[1]:Lerp(v9, (math.clamp(v11, 0, 1)))

            local CurrentCamera = Workspace.CurrentCamera

            if CurrentCamera ~= nil then
                CurrentCamera = CurrentCamera.CFrame
            end

            if CurrentCamera then
                n1 += p6

                local n2 = 0
                local v12 = n1

                n2 += 0.14

                if v12 < n2 then
                    local v13 = (n1 - (n2 - 0.14)) / 0.14
                    local v15 = v9 + (v8 + Vector3.new(0, 8, 0))
                    local v16 = CFrame.new(v15.Position)
                    local Position = v15.Position
                    local LookVector = CFrame.new(Position, CurrentCamera.Position).LookVector
                    local v17 = Vector3.new(LookVector.X, 0, LookVector.Z)

                    if v17.Magnitude == 0 then
                        v17 = Vector3.new(1, 0, 0)
                    end

                    local Unit = v17.Unit

                    p4.CFrame = _CFrame:Lerp(v16 * CFrame.new(Vector3.new(0, 0, 0), Unit), (math.pow(v13, 0.4)))
                else
                    local v20 = n1

                    n2 += 0.12

                    if v20 < n2 then
                        local v21 = (n1 - (n2 - 0.12)) / 0.12
                        local v23 = v8 + Vector3.new(0, 6, 0)
                        local v24 = (v8 + Vector3.new(0, 8, 0)):Lerp(v23, (math.pow(v21, 0.25)))
                        local Position = t4[1].Position

                        p4.CFrame = CFrame.new(v24 + Position)
                    else
                        local v25 = n1

                        n2 += 0.08

                        if v25 < n2 then
                            local v26 = v8 + Vector3.new(0, 6, 0)
                            local Position = t4[1].Position

                            p4.CFrame = CFrame.new(v26 + Position)
                        else
                            local v27 = n1

                            n2 += 0.06

                            if not (v27 < n2) then
                                v4:DoCleaning()

                                return nil
                            end

                            local v28 = (n1 - (n2 - 0.06)) / 0.06
                            local v30 = v8 + Vector3.new(0, 3, 0)
                            local v31 = (v8 + Vector3.new(0, 6, 0)):Lerp(v30, v28)
                            local Position = t4[1].Position

                            p4.CFrame = CFrame.new(v31 + Position)
                            p4.Size = p4.Size:Lerp(Vector3.new(0, 0, 0), v28)
                        end
                    end
                end

                return
            end
        end

        v4:DoCleaning()

        return nil
    end))

    return v4
end

KnitClient.CreateController(self.new())

return nil
