-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local WatchPlayer = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchPlayer
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local ReplicatedStorage = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").ReplicatedStorage
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local LobbyGadgetType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "lobby-gadget", "lobby-gadget-type").LobbyGadgetType
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 15
        return "VoidKnightArmorLobbyController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 21
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 25
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "VoidKnightArmorLobbyController"
    p1.playerMaid = {}
end

function self.KnitStart(p2) -- line: 30
    -- upvalues: WatchPlayer (copy), KnitController (copy), LobbyGadgetType (copy)
    KnitController.KnitStart(p2)
    WatchPlayer(function(p3, p4) -- line: 32
        -- upvalues: p2 (copy), LobbyGadgetType (copy)
        if p3:GetAttribute("LobbyGadgetType") == LobbyGadgetType.VOID_KNIGHT_ARMOR then
            p2:equip(p3)
        else
            p2:unequip(p3)
        end

        p4:GiveTask(p3:GetAttributeChangedSignal("LobbyGadgetType"):Connect(function() -- line: 42
            -- upvalues: p3 (copy), p2 (copy), LobbyGadgetType (copy)
            if p3:GetAttribute("LobbyGadgetType") == LobbyGadgetType.VOID_KNIGHT_ARMOR then
                p2:equip(p3)
            else
                p2:unequip(p3)
            end
        end))
    end)
end

function self.equip(p5, p6) -- line: 52
    -- upvalues: Maid (copy)
    task.spawn(function() -- line: 53
        -- upvalues: p5 (copy), p6 (copy), Maid (copy)
        if not p6.Character then
            return nil
        end

        p6.Character:SetAttribute("Transparency", 1)

        local v3 = Maid.new()
        local Descendants = p6.Character:GetDescendants()

        local function v4(p7) -- line: 60
            -- upvalues: v3 (copy)
            if not p7:IsA("Part") and not p7:IsA("BasePart") and not p7:IsA("MeshPart") then
                return
            end

            local Transparency = p7.Transparency

            v3:GiveTask(function() -- line: 63
                -- upvalues: p7 (copy), Transparency (copy)
                p7.Transparency = Transparency
            end)
            p7.Transparency = 1
        end

        for v5, v6 in Descendants do
            v4(v6, v5 - 1, Descendants)
        end

        p5:equipCharacter(p6.Character, v3)
        p5.playerMaid[p6.UserId] = v3
    end)
end

function self.equipCharacter(_, p9, p10) -- line: 78
    -- upvalues: make (copy), ReplicatedStorage (copy), WeldUtil (copy)
    local clone = ReplicatedStorage.Assets.Effects.VoidKnightArmor:Clone()
    local LeftLowerArm, RightLowerArm = p9.LeftLowerArm, p9.RightLowerArm
    local v7 = make("Attachment", {
        Name = "LeftLowerArmAttachment",
        Parent = LeftLowerArm
    })
    local v8 = make("Attachment", {
        Name = "RightLowerArmAttachment",
        Parent = RightLowerArm
    })

    p10:GiveTask(v7)
    p10:GiveTask(v8)

    for v9, child in (clone:GetChildren()) do
        local _ = v9 - 1

        if child:IsA("Accessory") then
            p10:GiveTask(child)
            child.Parent = p9
        end
    end

    WeldUtil:weldCharacterAccessories(p9)

    return p10
end

function self.unequip(p11, p12) -- line: 106
    local Character = p12.Character

    if Character ~= nil then
        Character:SetAttribute("Transparency", 0)
    end

    local v10 = p11.playerMaid[p12.UserId]

    if v10 ~= nil then
        v10:DoCleaning()
    end
end

KnitClient.CreateController(self.new())

return nil
