-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players = services.CollectionService, services.Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local CollectionTagAdded = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "collection", "collection-util").CollectionTagAdded
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "SocialConnectionsNPCController"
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
    p1.Name = "SocialConnectionsNPCController"
end

function self.KnitStart(_) -- line: 32
    -- upvalues: Flamework (copy), ColorUtil (copy), KnitClient2 (copy), CollectionService (copy), Players (copy), BedwarsAppIds (copy), CollectionTagAdded (copy)
    CollectionTagAdded("VerifyNPC", function(p3) -- line: 33
        -- upvalues: Flamework (copy), ColorUtil (copy), KnitClient2 (copy), CollectionService (copy), Players (copy), BedwarsAppIds (copy)
        KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
            ActionText = "Verify Account",
            HoldDuration = 0,
            RequiresLineOfSight = false,
            MaxActivationDistance = 14,
            Parent = p3
        }).Triggered:Connect(function(p4) -- line: 41
            -- upvalues: Flamework (copy), Players (copy), BedwarsAppIds (copy)
            if p4 == Players.LocalPlayer then
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.SOCIAL_CONNECTIONS, {})
            end
        end)

        local PrimaryPart = p3.PrimaryPart

        PrimaryPart:SetAttribute("BillboardTitle", "<font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(255, 255, 255)) .. "\">Verify Account</font>")
        PrimaryPart:SetAttribute("BillboardSize", UDim2.fromScale(6.5, 1.3))
        PrimaryPart:SetAttribute("BillboardStudsOffset", (Vector3.new(0, 4, 0)))
        CollectionService:AddTag(PrimaryPart, "Billboard")
    end)
end

KnitClient.CreateController(self.new())

return nil
