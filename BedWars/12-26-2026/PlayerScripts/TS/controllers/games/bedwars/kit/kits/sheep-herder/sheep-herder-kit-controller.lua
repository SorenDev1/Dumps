-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ExpireList, WatchCharacterAnimation = out.ExpireList, out.WatchCharacterAnimation
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage = services.Players, services.ReplicatedStorage
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 21
        return "SheepHerderKitController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 27
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 31
    -- upvalues: ExpireList (copy), BedwarsKit (copy), default (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.SHEEP_HERDER)
    p1.Name = "SheepHerderKitController"
    p1.sheepNamespace = default.Client:GetNamespace("SheepHerder")
    p1.animationCooldowns = ExpireList.new(2)
end

function self.KnitStart(p2) -- line: 37
    -- upvalues: BaseKitController (copy)
    BaseKitController.KnitStart(p2)
end

function self.onKitLocalActivated(_, _) -- line: 40
end

function self.onKitLocalDeactivated(_) -- line: 42
end

function self.onKitReplicationActivated(p6, _) -- line: 44
    -- upvalues: WatchCharacterAnimation (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), AnimationType (copy), GameAnimationUtil (copy), WeldUtil (copy)
    WatchCharacterAnimation({ GameAnimationUtil:getAssetId(AnimationType.TAME_SHEEP) }, function(p8, p9) -- line: 45
        -- upvalues: p6 (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), WeldUtil (copy)
        local Character = p8.Character

        if not Character or p6.animationCooldowns:has(p8.UserId) and p8.UserId ~= Players.LocalPlayer.UserId then
            return nil
        end

        p6.animationCooldowns:add(p8.UserId)

        local PrimaryPart = Character.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.Position
        end

        if not PrimaryPart then
            return nil
        end

        local v3 = Maid.new()
        local clone = ReplicatedStorage.Assets.Effects.Crook:Clone()

        clone.Parent = Character
        WeldUtil:weldCharacterAccessories(Character)
        p9.Stopped:Connect(function() -- line: 66
            -- upvalues: v3 (copy), clone (copy)
            clone:Destroy()
            v3:DoCleaning()
        end)
    end)
end

function self.onKitReplicationDeactivated(_) -- line: 72
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 74
end

function self.onAbilityUsed(_, _, _) -- line: 76
end

function self.tameSheep(p17, p18) -- line: 78
    local Value = p18.SheepData.Value

    if not Value then
        return nil
    end

    p17.sheepNamespace:Get("TameSheep"):SendToServer(Value)
end

KnitClient.CreateController(self.new())

return nil
