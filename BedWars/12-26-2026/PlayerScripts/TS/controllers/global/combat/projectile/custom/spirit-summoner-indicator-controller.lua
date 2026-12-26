-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local SpiritSummonerBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "spirit-summoner", "spirit-summoner-constants").SpiritSummonerBalance
local SpiritSummonerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "spirit-summoner", "spirit-summoner-util").SpiritSummonerUtil
local SummonedSpiritType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "spirit-summoner", "summoned-spirit-type").SummonedSpiritType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "SpiritSummonerIndicatorController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 23
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 27
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "SpiritSummonerIndicatorController"
end

function self.KnitStart(p2) -- line: 31
    -- upvalues: KnitController (copy)
    KnitController.KnitStart(p2)
end

function self.showHitIndicator(p3, p4, p5) -- line: 34
    -- upvalues: make (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), SpiritSummonerBalance (copy), SpiritSummonerUtil (copy), SummonedSpiritType (copy)
    if p3.highlight == nil then
        p3.highlight = make("Highlight", {
            FillTransparency = 1,
            OutlineTransparency = 0.2,
            Parent = nil,
            FillColor = Color3.fromRGB(255, 237, 0),
            OutlineColor = Color3.fromRGB(255, 255, 255)
        })
        p5:GiveTask(function() -- line: 44
            -- upvalues: p3 (copy)
            local highlight = p3.highlight

            if highlight ~= nil then
                highlight:Destroy()
            end

            p3.highlight = nil
        end)
    end

    local v3 = SpiritSummonerBalance.DEPLOY_RADIUS * 1.8

    if p3.hitIndicator == nil then
        p3.hitIndicator = ReplicatedStorage.Assets.Misc.SpiritSummonerIndicator:Clone()
        p3.hitIndicator.Parent = Workspace

        local Children = p3.hitIndicator:GetChildren()

        local function v4(p6) -- line: 58
            -- upvalues: v3 (copy)
            if p6.Name == "PrimaryLayer" and p6:IsA("UnionOperation") then
                p6.Size = Vector3.new(1, v3 * 0.87, v3 * 0.87)
                p6.Transparency = 0.5
            end

            if p6.Name == "SecondaryLayer" and p6:IsA("Part") then
                p6.Size = Vector3.new(1, v3 * 0.9, v3 * 0.9)
            end

            if p6.Name == "TertiaryLayer" and p6:IsA("UnionOperation") then
                p6.Size = Vector3.new(1, v3, v3)
            end
        end

        for v9, v10 in Children do
            v4(v10, v9 - 1, Children)
        end

        p5:GiveTask(function() -- line: 73
            -- upvalues: p3 (copy)
            local hitIndicator = p3.hitIndicator

            if hitIndicator ~= nil then
                hitIndicator:Destroy()
            end

            p3.hitIndicator = nil
        end)
    end

    local v11 = CFrame.new(p4) * CFrame.Angles(0, 0, -1.5707963267948966)

    p3.hitIndicator:PivotTo(v11)

    if Players.LocalPlayer:GetAttribute("SpiritSummonerAffinity") == SummonedSpiritType.ATTACK then
        local attack = SpiritSummonerUtil.getClosestEntity(p4, Players.LocalPlayer, "attack")

        if attack then
            p3.highlight.OutlineTransparency = 0.2
            p3.highlight.Parent = attack

            return nil
        end

        local heal = SpiritSummonerUtil.getClosestEntity(p4, Players.LocalPlayer, "heal")

        if heal then
            p3.highlight.OutlineTransparency = 0.2
            p3.highlight.Parent = heal

            return nil
        end
    end

    if Players.LocalPlayer:GetAttribute("SpiritSummonerAffinity") == SummonedSpiritType.HEAL then
        local heal = SpiritSummonerUtil.getClosestEntity(p4, Players.LocalPlayer, "heal")

        if heal then
            p3.highlight.OutlineTransparency = 0.2
            p3.highlight.Parent = heal

            return nil
        end

        local attack = SpiritSummonerUtil.getClosestEntity(p4, Players.LocalPlayer, "attack")

        if attack then
            p3.highlight.OutlineTransparency = 0.2
            p3.highlight.Parent = attack

            return nil
        end
    end

    if SpiritSummonerUtil.getClosestItemDrop(p4) then
        local v12 = SpiritSummonerUtil.getClosestItemDrop(p4)

        if if v12 == nil then v12 else v12.Handle then
            p3.highlight.OutlineTransparency = 0.2
            p3.highlight.Parent = v12.Handle

            return nil
        end
    end

    p3.highlight.OutlineTransparency = 1

    return nil
end

KnitClient.CreateController(self.new())

return nil
