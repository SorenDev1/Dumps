-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local CollectionTagAdded = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").CollectionTagAdded
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Lighting, MarketplaceService, Players, ProximityPromptService = services.Lighting, services.MarketplaceService, services.Players, services.ProximityPromptService
local TweenService = services.TweenService
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local GiftType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "gift", "gift-type").GiftType
local Gamepass = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "place", "gamepass").Gamepass
local VIPUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "vip", "vip-util").VIPUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 26
        return "RankPurchaseController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 32
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 36
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "RankPurchaseController"
end

function self.KnitStart(_) -- line: 40
    -- upvalues: Flamework (copy), CollectionTagAdded (copy), KnitClient2 (copy), Maid (copy), make (copy), Lighting (copy), MarketplaceService (copy), Players (copy), ProximityPromptService (copy), TweenService (copy), BedwarsAppIds (copy), GiftType (copy), Gamepass (copy), VIPUtil (copy)
    CollectionTagAdded("VIPRankPurchase", function(p3) -- line: 41
        -- upvalues: Flamework (copy), KnitClient2 (copy), Maid (copy), make (copy), Lighting (copy), MarketplaceService (copy), Players (copy), ProximityPromptService (copy), TweenService (copy), BedwarsAppIds (copy), GiftType (copy), Gamepass (copy), VIPUtil (copy)
        local v3 = Maid.new()
        local v4 = true

        v3:GiveTask(function() -- line: 44
            -- upvalues: v4 (ref)
            v4 = false
        end)

        local v5 = KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
            ActionText = "VIP Rank",
            ObjectText = "Click to Purchase",
            RequiresLineOfSight = false,
            MaxActivationDistance = 20,
            HoldDuration = 0,
            Parent = p3
        })

        v3:GiveTask(ProximityPromptService.PromptTriggered:Connect(function(p4, p5) -- line: 55
            -- upvalues: v5 (copy), Flamework (copy), MarketplaceService (copy), Players (copy), BedwarsAppIds (copy), GiftType (copy), Gamepass (copy), VIPUtil (copy)
            if p4 == v5 and p5 == Players.LocalPlayer then
                if VIPUtil.isPlayerVIP(Players.LocalPlayer) then
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.GIFTING, {
                        GiftType = GiftType.VIP_RANK
                    })
                else
                    MarketplaceService:PromptGamePassPurchase(p5, Gamepass.VIP)
                end
            end
        end))
        p3.AncestryChanged:Connect(function(_, p7) -- line: 66
            -- upvalues: v3 (copy)
            if p7 == nil then
                v3:DoCleaning()
            end
        end)

        if not p3.PrimaryPart then
            p3:GetPropertyChangedSignal("PrimaryPart"):Wait()
        end

        local v6 = make("CFrameValue", {
            Parent = Lighting,
            Value = p3:GetPrimaryPartCFrame()
        })

        v3:GiveTask(function() -- line: 78
            -- upvalues: v6 (copy)
            v6:Destroy()
        end)
        v6.Changed:Connect(function(p8) -- line: 81
            -- upvalues: p3 (copy)
            p3:PivotTo(p8)
        end)

        while v4 do
            local v8 = TweenService:Create(v6, TweenInfo.new(1.7, Enum.EasingStyle.Linear), {
                Value = v6.Value * CFrame.Angles(0, 2.792526803190927, 0)
            })

            v8:Play()
            v8.Completed:Wait()
        end
    end)
end

return {
    RankPurchaseController = KnitClient.CreateController(self.new())
}
