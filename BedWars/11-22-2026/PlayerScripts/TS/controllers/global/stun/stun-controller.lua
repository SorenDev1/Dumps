-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local WatchCharacter = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCharacter
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "StunController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 22
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 26
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "StunController"
end

function self.KnitStart(p2) -- line: 30
    -- upvalues: WatchCharacter (copy), KnitClient (copy), KnitClient2 (copy), Maid (copy), Players (copy), ClientSyncEvents (copy), KnitController (copy)
    KnitController.KnitStart(p2)
    WatchCharacter(function(p3, p4, p5) -- line: 32
        -- upvalues: p2 (copy), KnitClient (copy), KnitClient2 (copy), Maid (copy), Players (copy), ClientSyncEvents (copy)
        if p3 ~= Players.LocalPlayer then
            return
        end

        local v3 = Maid.new()

        p5:GiveTask(v3)
        p4:GetAttributeChangedSignal("SnaredUntilTime"):Connect(function() -- line: 36
            -- upvalues: p4 (copy), v3 (copy), KnitClient (copy), KnitClient2 (copy), ClientSyncEvents (copy)
            v3:DoCleaning()

            if p4:GetAttribute("SnaredUntilTime") == -1 then
                return
            end

            v3:GiveTask(KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
                moveSpeedMultiplier = 0
            }))
            v3:GiveTask(ClientSyncEvents.PlaceBlock:connect(function(p6) -- line: 43
                p6:setCancelled(true)
            end))
            v3:GiveTask(KnitClient2.Controllers.JumpHeightController:getJumpModifier():addModifier({
                jumpHeightMultiplier = 0
            }))
        end)

        local v4 = Maid.new()

        p5:GiveTask(v4)
        p4:GetAttributeChangedSignal("StunnedUntilTime"):Connect(function() -- line: 53
            -- upvalues: p4 (copy), v4 (copy), KnitClient (copy), KnitClient2 (copy), ClientSyncEvents (copy)
            v4:DoCleaning()

            if p4:GetAttribute("StunnedUntilTime") == -1 then
                return
            end

            v4:GiveTask(ClientSyncEvents.SwordSwing:connect(function(p7) -- line: 57
                p7:setCancelled(true)
            end))
            v4:GiveTask(ClientSyncEvents.SwordChargedSwing:connect(function(p8) -- line: 60
                p8:setCancelled(true)
            end))
            v4:GiveTask(ClientSyncEvents.AbilityUsed:connect(function(p9) -- line: 63
                p9:setCancelled(true)
            end))
            v4:GiveTask(ClientSyncEvents.PlaceBlock:connect(function(p10) -- line: 66
                p10:setCancelled(true)
            end))
            v4:GiveTask(ClientSyncEvents.BeginProjectileTargeting:connect(function(p11) -- line: 69
                p11:setCancelled(true)
            end))
            v4:GiveTask(KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
                moveSpeedMultiplier = 0
            }))
            v4:GiveTask(KnitClient2.Controllers.JumpHeightController:getJumpModifier():addModifier({
                jumpHeightMultiplier = 0
            }))
        end)

        local v5 = Maid.new()

        p5:GiveTask(v5)
        p4:GetAttributeChangedSignal("Locked"):Connect(function() -- line: 82
            -- upvalues: p4 (copy), v5 (copy), p2 (copy)
            p2:lockUpdate(p4, v5)
        end)

        local Locked = p4:GetAttribute("Locked")

        if Locked ~= 0 and Locked == Locked and Locked ~= "" and Locked then
            p2:lockUpdate(p4, v5)
        end
    end)
end

function self.showStatusBubble(_, p13, p14) -- line: 92
    -- upvalues: Maid (copy), make (copy)
    local v6 = Maid.new()
    local Head = p13:FindFirstChild("Head")

    if Head then
        local v7 = make("BillboardGui", {
            StudsOffsetWorldSpace = Vector3.new(0, 2.5, 0),
            LightInfluence = 0,
            Parent = Head,
            Size = UDim2.fromScale(1, 1),
            Adornee = Head,
            Children = {
                make("ImageLabel", {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Image = p14,
                    Size = UDim2.fromScale(1, 1)
                })
            }
        })

        v6:GiveTask(function() -- line: 109
            -- upvalues: v7 (copy)
            v7:Destroy()
        end)
    end

    return v6
end

function self.lockUpdate(_, p16, p17) -- line: 115
    -- upvalues: KnitClient (copy), KnitClient2 (copy), ClientSyncEvents (copy)
    p17:DoCleaning()

    local Locked = p16:GetAttribute("Locked")

    if Locked == 0 or Locked ~= Locked or Locked == "" or not Locked then
        return
    end

    p17:GiveTask(ClientSyncEvents.DamageBlock:connect(function(p18) -- line: 119
        p18:setCancelled(true)
    end))
    p17:GiveTask(ClientSyncEvents.PlaceBlock:connect(function(p19) -- line: 122
        p19:setCancelled(true)
    end))
    p17:GiveTask(ClientSyncEvents.SwordSwing:connect(function(p20) -- line: 125
        p20:setCancelled(true)
    end))
    p17:GiveTask(ClientSyncEvents.BeginProjectileTargeting:connect(function(p21) -- line: 128
        p21:setCancelled(true)
    end))
    p17:GiveTask(KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
        moveSpeedMultiplier = 0
    }))
    p17:GiveTask(KnitClient2.Controllers.JumpHeightController:getJumpModifier():addModifier({
        jumpHeightMultiplier = 0
    }))
end

KnitClient.CreateController(self.new())

return nil
