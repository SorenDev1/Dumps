-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local GameQueryUtil, WatchCollectionTag = out.GameQueryUtil, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local SpiritGardenerFlowerHealthUi = RuntimeLib.import(script, script.Parent, "ui", "spirit-gardener-flower-health-ui").SpiritGardenerFlowerHealthUi
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "SpiritGardenerFlowerController"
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
    p1.Name = "SpiritGardenerFlowerController"
end

function self.KnitStart(p2) -- line: 32
    -- upvalues: GameQueryUtil (copy), WatchCollectionTag (copy), KnitClient (copy), make (copy), src (copy), default (copy), Players (copy), KnitController (copy), BedwarsKit (copy), SpiritGardenerFlowerHealthUi (copy)
    KnitController.KnitStart(p2)
    WatchCollectionTag("SpiritGardenerFlower", function(p3) -- line: 35
        -- upvalues: GameQueryUtil (copy), KnitClient (copy), make (copy), src (copy), Players (copy), BedwarsKit (copy), SpiritGardenerFlowerHealthUi (copy)
        if not KnitClient.Controllers.KitController:isUsingKit(Players.LocalPlayer, BedwarsKit.SPIRIT_GARDENER) or p3:GetAttribute("PlacedByUserId") ~= Players.LocalPlayer.UserId then
            return nil
        end

        p3:SetAttribute("NoHealthbar", true)

        local v3 = make("Part", {
            Name = "FlowerHealth",
            Size = Vector3.new(1, 1, 1),
            Transparency = 1,
            Anchored = true,
            CanCollide = false,
            CFrame = CFrame.new(p3.Position),
            Parent = p3
        })

        GameQueryUtil:setQueryIgnored(v3, true)
        src.mount(src.createElement(SpiritGardenerFlowerHealthUi, {
            billboardPart = v3,
            spiritGardenerFlower = p3
        }), v3, "FlowerHealthBillboard")
    end)
    WatchCollectionTag("SpiritGardenerFlower", function(p4) -- line: 59
        -- upvalues: p2 (copy), default (copy)
        local v4 = p4:WaitForChild("stage_1", 5)
        local v5 = p4:WaitForChild("stage_2", 5)
        local v6 = p4:WaitForChild("stage_3", 5)

        if not (v4 and v5 and v6) then
            default.Warn("Timed out waiting for flower stages under " .. p4:GetFullName())

            return nil
        end

        local function v7() -- line: 68
            -- upvalues: p4 (copy), v4 (copy), v5 (copy), v6 (copy), p2 (copy)
            local v8 = p4:GetAttribute("FlowerDamaged") == true
            local v9 = not v8

            if v9 then
                local HasFullyGrown = p4:GetAttribute("HasFullyGrown")

                if HasFullyGrown == 0 then
                    HasFullyGrown = false
                elseif HasFullyGrown ~= HasFullyGrown or HasFullyGrown == "" then
                    HasFullyGrown = false
                end

                v9 = not HasFullyGrown
            end

            if v9 then
                return nil
            end

            p2:changeTransparencyOfDescendants(v4, 1)
            p2:changeTransparencyOfDescendants(v5, v8 and 1 or 0)
            p2:changeTransparencyOfDescendants(v6, v8 and 0 or 1)
            p4:SetAttribute("CurrentStage", v8 and 3 or 2)
        end

        v7()
        p4:GetAttributeChangedSignal("FlowerDamaged"):Connect(v7)
        p4:GetAttributeChangedSignal("HasFullyGrown"):Connect(v7)
    end)
end

function self.changeTransparencyOfDescendants(_, p6, p7) -- line: 89
    for v10, descendant in (p6:GetDescendants()) do
        local _ = v10 - 1

        if descendant ~= p6 then
            if descendant:IsA("MeshPart") then
                descendant.Transparency = p7
            end

            if descendant:IsA("ParticleEmitter") then
                descendant.Enabled = p7 == 0
            end
        end
    end
end

KnitClient.CreateController(self.new())

return nil
