-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 11
        return "HeadhunterController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 17
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 21
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "HeadhunterController"
end

function self.KnitStart(p2) -- line: 25
    -- upvalues: KnitClient (copy), Players (copy), ClientSyncEvents (copy), KnitController (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.ProjectileLaunched:connect(function(p3) -- line: 27
        -- upvalues: p2 (copy), KnitClient (copy), Players (copy)
        local v3 = p3:getShooterHandItem()

        if v3 ~= nil then
            v3 = string.match(v3.itemType, "headhunter")
        end

        local v4, v5

        if v3 == 0 then
            v5 = true
        elseif v3 ~= v3 or v3 == "" then
            v5 = true
        elseif v3 then
            v4 = p3.shooter == Players.LocalPlayer.Character
            v5 = false
        else
            v5 = true
        end

        if v5 then
            return nil
        end

        local shooter = p3.shooter

        if shooter ~= nil then
            local Children = shooter:GetChildren()

            local function v6(p4) -- line: 39
                return string.match(p4.Name, "headhunter") ~= nil and (p4:IsA("Accessory"))
            end

            shooter = nil

            for v7, v8 in Children do
                local _ = v7 - 1

                if (string.match(v8.Name, "headhunter") ~= nil and v8:IsA("Accessory")) == true then
                    shooter = v8
                    break
                end

                shooter = nil
            end
        end

        local v9 = KnitClient.Controllers.ViewmodelController:getViewModel()

        if v9 ~= nil then
            local Children = v9:GetChildren()

            local function v10(p5) -- line: 57
                return string.match(p5.Name, "headhunter") ~= nil and (p5:IsA("Accessory"))
            end

            v9 = nil

            for v11, v12 in Children do
                local _ = v11 - 1

                if (string.match(v12.Name, "headhunter") ~= nil and v12:IsA("Accessory")) == true then
                    v9 = v12
                    break
                end

                v9 = nil
            end
        end

        local v13 = p2:getArrow(shooter)
        local v14 = p2:getArrow(v9)

        if v4 then
            KnitClient.Controllers.ScreenShakeController:shake(p3.origin, Vector3.new(0, -1, 0), {
                magnitude = 0.1
            })
        end

        p2:setArrowTransparency(v13, 1)

        if v4 then
            p2:setArrowTransparency(v14, 1)
            task.delay(0.6, function() -- line: 86
                -- upvalues: v13 (copy), v14 (copy), p2 (copy)
                p2:setArrowTransparency(v13, 0)
                p2:setArrowTransparency(v14, 0)
            end)
        end

        p2:playShootEffect(v13)

        if v4 then
            p2:playShootEffect(v14)
        end

        p2:playSmokeEffect(v13)

        if v4 then
            p2:playSmokeEffect(v14)
        end
    end)
end

function self.getArrow(_, p7) -- line: 103
    local v15 = if p7 == nil then p7 else p7:FindFirstChild("Handle")

    if if v15 == nil then v15 else v15:IsA("BasePart") then
        local Arrow = v15:FindFirstChild("Arrow")

        if if Arrow == nil then Arrow else Arrow:IsA("BasePart") then
            return Arrow
        end
    end

    return nil
end

function self.setArrowTransparency(_, p9, p10) -- line: 123
    if not (if p9 == nil then p9 else p9.Parent) then
        return nil
    end

    p9.Transparency = p10

    for v16, descendant in (p9:GetDescendants()) do
        local _ = v16 - 1

        if descendant:IsA("BasePart") then
            descendant.Transparency = p10
        end
    end
end

function self.playShootEffect(_, p12) -- line: 142
    local v17 = if p12 == nil then p12 else p12:FindFirstChild("Attachment")

    if not (if v17 == nil then v17 else v17:IsA("Attachment")) then
        return nil
    end

    local Children = v17:GetChildren()

    local function v18(p13) -- line: 156
        if not p13:IsA("ParticleEmitter") then
            return nil
        end

        p13.Enabled = true
        task.delay(0.1, function() -- line: 161
            -- upvalues: p13 (copy)
            if p13.Parent then
                p13.Enabled = false
            end
        end)
    end

    for v19, v20 in Children do
        local _ = v19 - 1

        if v20:IsA("ParticleEmitter") then
            v20.Enabled = true
            task.delay(0.1, function() -- line: 161
                -- upvalues: v20 (copy)
                if v20.Parent then
                    v20.Enabled = false
                end
            end)
        end
    end
end

function self.playSmokeEffect(_, p15) -- line: 171
    local v21 = if p15 == nil then p15 else p15:FindFirstChild("SmokeAttachment")

    if not (if v21 == nil then v21 else v21:IsA("Attachment")) then
        return nil
    end

    local Smoke = v21:FindFirstChild("Smoke")

    if not (if Smoke == nil then Smoke else Smoke:IsA("ParticleEmitter")) then
        return nil
    end

    Smoke.Enabled = true
    task.delay(0.6, function() -- line: 193
        -- upvalues: Smoke (copy)
        if Smoke.Parent then
            Smoke.Enabled = false
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
