-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local RandomUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out", "shared", "util", "random-util").RandomUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, TweenService = services.Players, services.ReplicatedStorage, services.RunService, services.TweenService
local Workspace = services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local t1 = {
    Color3.fromRGB(255, 115, 115),
    Color3.fromRGB(255, 188, 105),
    Color3.fromRGB(251, 255, 124),
    Color3.fromRGB(150, 255, 129),
    Color3.fromRGB(101, 201, 255),
    Color3.fromRGB(140, 120, 255),
    Color3.fromRGB(255, 139, 255)
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 24
        return "RainbowBackpackController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 30
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 34
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "RainbowBackpackController"
    p1.maidMap = {}
    p1.prismsMap = {}
end

function self.KnitStart(p2) -- line: 40
    -- upvalues: RandomUtil (copy), KnitClient (copy), make (copy), Players (copy), TweenService (copy), KnitController (copy), ItemType (copy), default (copy), t1 (copy)
    KnitController.KnitStart(p2)
    default.Client:OnEvent("RainbowBackpackEquip", function(p3) -- line: 43
        -- upvalues: p2 (copy), ItemType (copy)
        local v3 = p3.item == ItemType.RAINBOW_BACKPACK
        local v4

        if v3 then
            v4 = p2:hasPrisms(p3.player)
        else
            p2:removePrisms(p3.player)
        end

        if not (v3 and v4 or not v3) then
            p2:summonPrisms(p3.player)
        end
    end)
    KnitClient.Controllers.CameraPerspectiveController.PerspectiveChanged:Connect(function(p4) -- line: 53
        -- upvalues: p2 (copy), Players (copy)
        local v5 = p2.prismsMap[Players.LocalPlayer]

        if v5 ~= nil then
            for v6, v7 in v5 do
                local _ = v6 - 1

                if p4 == 0 then
                    v7.Transparency = 1
                else
                    v7.Transparency = 0
                end
            end
        end
    end)
    default.Client:OnEvent("RainbowBackpackPrismAttack", function(p5) -- line: 71
        -- upvalues: p2 (copy), RandomUtil (copy), make (copy), TweenService (copy), t1 (copy)
        local v8 = p2.prismsMap[p5.fromPlayer]

        if not v8 then
            return nil
        end

        local v9 = p2:getClosestPrism(v8, p5.targetEntity:GetPivot().Position)
        local PrimaryPart = p5.targetEntity.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart:FindFirstChild("RainbowPrismAttachment")
        end

        if PrimaryPart == nil then
            PrimaryPart = make("Attachment", {
                Name = "RainbowPrismAttachment",
                Parent = p5.targetEntity.PrimaryPart
            })
        end

        local v10 = v9:FindFirstChild("RainbowPrismAttachment") or make("Attachment", {
            Name = "RainbowPrismAttachment",
            Parent = v9
        })

        if v10 and PrimaryPart then
            local v11 = make("Beam", {
                Width0 = 0.5,
                Width1 = 0.5,
                FaceCamera = true,
                Attachment0 = v10,
                Attachment1 = PrimaryPart,
                Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, t1[1]),
                    ColorSequenceKeypoint.new(0.2, t1[2]),
                    ColorSequenceKeypoint.new(0.3, t1[3]),
                    ColorSequenceKeypoint.new(0.5, t1[4]),
                    ColorSequenceKeypoint.new(0.6, t1[5]),
                    ColorSequenceKeypoint.new(0.8, t1[6]),
                    ColorSequenceKeypoint.new(1, t1[7])
                }),
                Parent = v10,
                Transparency = NumberSequence.new(0.1)
            })

            TweenService:Create(v11, TweenInfo.new(0.5), {
                Width0 = 0,
                Width1 = 0,
                CurveSize0 = 1.5 * RandomUtil.fromList(-1, 1),
                CurveSize1 = 1.5 * RandomUtil.fromList(-1, 1)
            }):Play()
            task.delay(0.5, function() -- line: 115
                -- upvalues: v11 (copy)
                v11:Destroy()
            end)
        end
    end)
end

function self.getClosestPrism(_, p7, p8) -- line: 121
    local function v12(p9, p10) -- line: 123
        -- upvalues: p8 (copy)
        return (p9.Position - p8).Magnitude < (p10.Position - p8).Magnitude
    end

    table.sort(p7, v12)

    return p7[1]
end

function self.hasPrisms(p11, p12) -- line: 134
    local v13 = p11.prismsMap[p12]

    return not (not v13 or #v13 == 0)
end

function self.summonPrisms(p13, p14) -- line: 144
    -- upvalues: Maid (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy)
    local v14 = Maid.new()
    local t5 = {}
    local n1 = 0
    local v15 = false

    while true do
        local v16 = n1

        if v15 then
            n1 += 1
            v16 = n1
        else
            v15 = true
        end

        if n1 < 3 then
            local clone = ReplicatedStorage.Assets.Misc.RainbowPrism:Clone()

            clone.Parent = Workspace
            clone.CanCollide = false

            local n2 = 0

            v14:GiveTask(RunService.Heartbeat:Connect(function(p15) -- line: 164
                -- upvalues: p14 (copy), v16 (ref), clone (copy), n2 (ref)
                local Character = p14.Character

                if Character ~= nil then
                    Character = Character:GetPivot().Position
                end

                if not Character then
                    return nil
                end

                n2 += p15 * 2

                local v18 = 2.0943951023931953 * v16

                clone.Position = Character + Vector3.new(math.sin(n2 + v18) * 3.5, 0, math.cos(n2 + v18) * 3.5)
            end))
            table.insert(t5, clone)
            v14:GiveTask(clone)
            n1 = v16
            continue
        end

        break
    end

    p13.maidMap[p14] = v14
    p13.prismsMap[p14] = t5
end

function self.removePrisms(p16, p17) -- line: 190
    local v24 = p16.prismsMap[p17]

    if v24 ~= nil then
        table.clear(v24)
    end

    local v25 = p16.maidMap[p17]

    if v25 ~= nil then
        v25:DoCleaning()
    end
end

KnitClient.CreateController(self.new())

return nil
