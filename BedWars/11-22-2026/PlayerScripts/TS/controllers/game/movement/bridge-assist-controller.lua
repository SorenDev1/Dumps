-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, GameQueryUtil = out.DeviceUtil, out.GameQueryUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService, Workspace = services.Players, services.RunService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local t1 = {
    (Vector3.new(1, 0, 0)),
    (Vector3.new(-1, 0, 0)),
    (Vector3.new(0, 0, 1)),
    (Vector3.new(0, 0, -1))
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 20
        return "BridgeAssistController"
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
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "BridgeAssistController"
end

function self.KnitStart(p2) -- line: 34
    -- upvalues: DeviceUtil (copy), RunService (copy), KnitController (copy), PlaceUtil (copy)
    KnitController.KnitStart(p2)

    if not DeviceUtil.isMobileControls() and PlaceUtil.isProduction() then
        return nil
    end

    RunService.Heartbeat:Connect(function() -- line: 40
        -- upvalues: p2 (copy)
        debug.profilebegin("bridge-assist")
        p2:stepBridgeAssist()
        debug.profileend()
    end)
    RunService:BindToRenderStep("bridge-assist", Enum.RenderPriority.Character.Value + 1, function() -- line: 45
        -- upvalues: p2 (copy)
        local v4 = p2:getHumanoid()

        if not v4 then
            return nil
        end

        p2.attemptedMoveDirection = v4.MoveDirection

        if p2.targetMoveDirection then
            v4:Move(p2.targetMoveDirection)
            p2.targetMoveDirection = nil
        end
    end)
end

function self.stepBridgeAssist(p3) -- line: 57
    -- upvalues: GameQueryUtil (copy), Players (copy), t1 (copy)
    local Character = Players.LocalPlayer.Character

    if not (Character and Character.PrimaryPart) or not p3:getHumanoid() then
        return nil
    end

    local attemptedMoveDirection = p3.attemptedMoveDirection

    if not attemptedMoveDirection or attemptedMoveDirection.Magnitude == 0 then
        return nil
    end

    for _, v5 in t1 do
        if math.abs((math.acos((v5:Dot(attemptedMoveDirection))))) < 0.5759586531581288 then
            local v8 = RaycastParams.new()

            v8.FilterType = Enum.RaycastFilterType.Blacklist
            v8.FilterDescendantsInstances = { Character }

            if not GameQueryUtil:raycast(Character.PrimaryPart.Position, Vector3.new(0, -18, 0), v8) then
                local v9 = p3:getFloorBlock()

                if #v9 ~= 0 then
                    local v10 = false

                    for _, v11 in v9 do
                        local Unit = ((Character.PrimaryPart.Position - v11.Position) * Vector3.new(1, 0, 1)).Unit

                        if math.deg((math.acos((attemptedMoveDirection:Dot(Vector3.new(math.sign(Unit.X), 0, (math.sign(Unit.Z))) * (if math.abs(attemptedMoveDirection.X) > math.abs(attemptedMoveDirection.Z) then Vector3.new(0, 0, 1) else Vector3.new(1, 0, 0))))))) > 90 then
                            v10 = true
                        end
                    end

                    if not v10 then
                        p3.targetMoveDirection = v5
                    end

                    return nil
                end
            end
        end
    end
end

function self.getFloorBlock(_) -- line: 110
    -- upvalues: BlockEngine (copy), GameQueryUtil (copy), make (copy), Players (copy), Workspace (copy)
    local Character = Players.LocalPlayer.Character
    local Humanoid = Character:FindFirstChild("Humanoid")
    local PrimaryPart = Character.PrimaryPart
    local v18 = make("Part", {
        Name = "BridgeAssistHelper",
        Transparency = 1,
        CanCollide = false,
        Anchored = true,
        Size = Vector3.new(PrimaryPart.Size.X, 1, PrimaryPart.Size.Z),
        Parent = Workspace
    })

    v18.CFrame = PrimaryPart.CFrame - Vector3.new(0, Humanoid.HipHeight + PrimaryPart.Size.Y / 2, 0)

    local v20 = OverlapParams.new()

    v20.FilterDescendantsInstances = { Character }
    v20.FilterType = Enum.RaycastFilterType.Blacklist

    local PartsInPart = Workspace:GetPartsInPart(v18, v20)

    local function v21(p5) -- line: 129
        -- upvalues: BlockEngine (copy), GameQueryUtil (copy)
        if GameQueryUtil:isQueryIgnored(p5) then
            return nil
        end

        return BlockEngine:getBlockInstanceFromChild(p5)
    end

    local t6 = {}
    local n1 = 0

    for v22, v23 in PartsInPart do
        local _ = v22 - 1
        local v24 = if GameQueryUtil:isQueryIgnored(v23) then nil else BlockEngine:getBlockInstanceFromChild(v23)

        if v24 ~= nil then
            n1 += 1
            t6[n1] = v24
        end
    end

    v18:Destroy()

    return t6
end

function self.getHumanoid(_) -- line: 150
    -- upvalues: Players (copy)
    local Character = Players.LocalPlayer.Character

    return if if Character == nil then Character else Character.PrimaryPart then Character:FindFirstChild("Humanoid") else nil
end

KnitClient.CreateController(self.new())

return nil
