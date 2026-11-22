-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local WatchCollectionTag = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCollectionTag
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, RunService = services.CollectionService, services.Players, services.ReplicatedStorage, services.RunService
local Workspace = services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local IceQueenPassiveBarWrapper = RuntimeLib.import(script, script.Parent, "ui", "ice-queen-passive-bar").IceQueenPassiveBarWrapper
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 24
        return "IceQueenBarController"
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
    -- upvalues: default (copy), Workspace (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "IceQueenBarController"
    p1.log = default.ForContext(script)
    p1.camera = Workspace.CurrentCamera
    p1.passiveMap = {}
    p1.stackUIMap = {}
end

function self.KnitStart(p2) -- line: 42
    -- upvalues: WatchCollectionTag (copy), KnitController (copy)
    KnitController.KnitStart(p2)
    WatchCollectionTag("entity", function(p3) -- line: 44
        -- upvalues: p2 (copy)
        local IceQueenStacks = p3:GetAttribute("IceQueenStacks")

        if IceQueenStacks ~= nil and IceQueenStacks > 0 then
            p2:updateStacks(p3, IceQueenStacks)
        end

        p3:GetAttributeChangedSignal("IceQueenStacks"):Connect(function() -- line: 49
            -- upvalues: p3 (copy), p2 (copy)
            local IceQueenStacks = p3:GetAttribute("IceQueenStacks")

            if IceQueenStacks ~= nil then
                p2:updateStacks(p3, IceQueenStacks)
            end
        end)
    end)
end

function self.updateStacks(p4, p5, p6) -- line: 57
    -- upvalues: KnitClient2 (copy), Maid (copy), make (copy), src2 (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), BedwarsKitSkinMeta (copy), IceQueenPassiveBarWrapper (copy)
    local v3 = p4.passiveMap[p5]
    local v4 = p6 == 0

    if not v4 then
        if v3 then
            p4.log:Debug("Update ice queen bar to {bar}", p6)
            v3.setBar(p6)
            v3.particles:FindFirstChild("Snow"):SetAttribute("EmitCount", p6)
            p4.passiveMap[p5] = {
                bar = v3.bar,
                setBar = v3.setBar,
                maid = v3.maid,
                particles = v3.particles
            }

            return
        end

        local Head = p5:FindFirstChild("Head")

        if not (if Head == nil then Head else Head:IsA("BasePart")) then
            Head = p5.PrimaryPart
        end

        if not Head then
            return nil
        end

        local v5 = p5.PrimaryPart or Head
        local v6, v7 = src2.createBinding(p6)
        local v8 = Maid.new()
        local IceQueenAttackerId = p5:GetAttribute("IceQueenAttackerId")
        local v9 = p4.stackUIMap[p5]

        if v9 then
            src2.update(v9, src2.createElement(IceQueenPassiveBarWrapper, {
                adornee = Head,
                bar = v6,
                lastAttackerUserId = IceQueenAttackerId
            }))
        else
            local v10 = src2.mount(src2.createElement(IceQueenPassiveBarWrapper, {
                adornee = Head,
                bar = v6,
                lastAttackerUserId = IceQueenAttackerId
            }), Players.LocalPlayer:FindFirstChildOfClass("PlayerGui"))

            p4.stackUIMap[p5] = v10
        end

        v8:GiveTask(p5.AncestryChanged:Connect(function(_, p8) -- line: 114
            -- upvalues: p4 (copy), p5 (copy)
            if p8 == nil then
                p4:cleanupStacks(p5)
            end
        end))

        local FrostBiteParticles = ReplicatedStorage.Assets.Effects.FrostBiteParticles
        local v11 = KnitClient2.Controllers.IceQueenEffectsController:getAttackerKitSkin(p5)
        local v12 = FrostBiteParticles

        if v11 then
            local freiya = BedwarsKitSkinMeta[v11].freiya
            local effects

            if freiya ~= nil then
                effects = freiya.effects

                if effects ~= nil then
                    effects = effects.idle
                end
            else
                effects = freiya
            end

            if effects then
                local effects

                if freiya ~= nil then
                    effects = freiya.effects

                    if effects ~= nil then
                        effects = effects.idle
                    end
                else
                    effects = freiya
                end

                v12 = effects
            end
        end

        local clone = v12:Clone()

        clone.Parent = p5
        clone.Position = v5.Position
        make("WeldConstraint", {
            Part0 = clone,
            Part1 = v5,
            Parent = clone
        })

        local Snow = clone:FindFirstChild("Snow")

        CollectionService:AddTag(Snow, "FirstPersonHidden")
        Snow.Enabled = false

        local n1 = 0

        v8:GiveTask(RunService.Heartbeat:Connect(function(p9) -- line: 154
            -- upvalues: p4 (copy), p5 (copy), Snow (copy), n1 (ref), Players (copy)
            n1 += p9

            if not (n1 >= 1) then
                return
            end

            local camera = p4.camera

            if camera ~= nil then
                camera = (camera.Focus.Position - p4.camera.CFrame.Position).Magnitude
            end

            local v13
            local v14 = camera

            if camera == 0 then
            elseif camera == camera and camera then
                v13 = p5 == Players.LocalPlayer.Character and camera < 0.6
                v14 = v13
            end

            if v14 ~= 0 and v14 == v14 and v14 then
                return nil
            end

            Snow:Emit(Snow:GetAttribute("EmitCount") * 3)
            n1 = 0
        end))
        p4.passiveMap[p5] = {
            bar = v6,
            setBar = v7,
            maid = v8,
            particles = clone
        }
    end

    if (not v4 or v3) and v4 then
        p4:cleanupStacks(p5)
    end
end

function self.cleanupStacks(p10, p11) -- line: 188
    -- upvalues: src2 (copy)
    local v15 = p10.passiveMap[p11]

    if v15 ~= nil then
        v15.maid:DoCleaning()
    end

    if v15 ~= nil then
        v15.particles:Destroy()
    end

    p10.passiveMap[p11] = nil

    local v16 = p10.stackUIMap[p11]

    if v16 then
        src2.unmount(v16)
    end

    p10.stackUIMap[p11] = nil
end

KnitClient.CreateController(self.new())

return nil
