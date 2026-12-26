-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local scaleModel = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "scale-model", "out").scaleModel
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, RunService, Workspace = services.ReplicatedStorage, services.RunService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "VoidArmorController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 24
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 28
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "VoidArmorController"
end

function self.KnitStart(p2) -- line: 32
    -- upvalues: KnitClient (copy), KnitController (copy), ItemType (copy), default2 (copy), GameSound (copy)
    KnitController.KnitStart(p2)

    for _, v3 in {
            ItemType.VOID_CHESTPLATE,
            ItemType.VOID_HELMET,
            ItemType.VOID_BOOTS
        } do
        KnitClient.Controllers.PreloadController:preloadForItemType(v3, {
            sounds = { GameSound.VOID_SHIELD_BREAK }
        })
    end

    default2.Client:Get("VoidArmorShieldTrigger"):Connect(function(p3) -- line: 39
        -- upvalues: p2 (copy)
        p2:playEffect(p3.player)
        p2:putOnCooldown(p3.player)
        task.delay(30, function() -- line: 42
            -- upvalues: p3 (copy), p2 (copy)
            p2:shieldReady(p3.player)
        end)
    end)
end

function self.putOnCooldown(p4, p5) -- line: 47
    p4:changeArmorMaterial(p5, Enum.Material.Sand)
end

function self.shieldReady(p6, p7) -- line: 50
    p6:changeArmorMaterial(p7, Enum.Material.Neon)
end

function self.changeArmorMaterial(_, p9, p10) -- line: 53
    -- upvalues: default (copy)
    if p9.Character == nil then
        return nil
    end

    local Character = p9.Character

    if Character ~= nil then
        Character = Character:GetChildren()
    end

    for _, v4 in Character do
        if #{ string.find(v4:GetFullName(), "void_") } ~= 0 then
            local v5 = v4:WaitForChild("Handle", 3)

            if v5 then
                local v6 = v5:WaitForChild("Neon", 3)

                if v6 then
                    v6.Material = p10
                else
                    default.Warn("VoidArmorController: \"Neon\" did not appear under " .. v5:GetFullName())
                end
            else
                default.Warn("VoidArmorController: \"Handle\" did not appear under " .. v4:GetFullName())
            end
        end
    end
end

function self.playEffect(_, p12) -- line: 77
    -- upvalues: scaleModel (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy)
    local Character = p12.Character
    local v7 = if Character == nil then Character else Character.PrimaryPart

    if not (Character and v7) then
        return nil
    end

    local clone = ReplicatedStorage.Assets.Effects.VoidShieldBreak:Clone()

    clone:PivotTo(v7.CFrame)
    clone.Parent = Workspace

    local v8 = clone:WaitForChild("Shield", 3)

    if not (if v8 == nil then v8 else v8:IsA("BasePart")) then
        clone:Destroy()

        return nil
    end

    v8.Transparency = 0.4

    local v9 = tick() + 1
    local n1 = 1
    local connection

    connection = RunService.Heartbeat:Connect(function(p13) -- line: 103
        -- upvalues: p12 (copy), Character (copy), v7 (copy), clone (copy), v8 (copy), v9 (copy), n1 (ref), connection (ref), scaleModel (copy)
        if tick() + p13 > v9 or p12.Character ~= Character or not v7.Parent or not clone.Parent then
            connection:Disconnect()
            clone:Destroy()

            return nil
        end

        clone:PivotTo(v7.CFrame)
        v8.Transparency += p13 * 2.5
        scaleModel(clone, n1)
        n1 += p13
    end)
end

KnitClient.CreateController(self.new())

return nil
