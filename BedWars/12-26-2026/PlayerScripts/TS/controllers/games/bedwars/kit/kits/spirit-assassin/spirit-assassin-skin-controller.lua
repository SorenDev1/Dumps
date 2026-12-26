-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local WatchCharacter = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCharacter
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, TweenService = services.Players, services.TweenService
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local isUsingKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "kit-util").isUsingKit
local t1 = {
    Color3.fromRGB(255, 89, 89),
    Color3.fromRGB(218, 133, 65),
    Color3.fromRGB(91, 154, 76),
    Color3.fromRGB(82, 124, 174),
    Color3.fromRGB(180, 128, 255)
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "SpiritAssassinSkinController"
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
    p1.Name = "SpiritAssassinSkinController"
end

function self.KnitStart(p2) -- line: 32
    -- upvalues: WatchCharacter (copy), Players (copy), KnitController (copy)
    KnitController.KnitStart(p2)

    local _ = Players.LocalPlayer

    WatchCharacter(function(p3, p4, p5) -- line: 35
        -- upvalues: p2 (copy)
        if p2:isPrismaticSkinEquipped(p3) then
            p2:applyRGBEffect(p4)
        else
            p5:GiveTask(p4:GetAttributeChangedSignal("KitSkin"):Connect(function() -- line: 39
                -- upvalues: p3 (copy), p4 (copy), p2 (copy)
                if p2:isPrismaticSkinEquipped(p3) then
                    p2:applyRGBEffect(p4)
                end
            end))
        end
    end)
end

function self.isPrismaticSkinEquipped(_, p7) -- line: 47
    -- upvalues: KnitClient (copy), BedwarsKitSkin (copy), BedwarsKit (copy), isUsingKit (copy)
    local Character = p7.Character

    if not Character then
        return false
    end

    local v3 = KnitClient.Controllers.KitController:getKitSkin(Character)

    KnitClient.Controllers.KitController:getActiveKits(p7)

    return isUsingKit(p7, BedwarsKit.SPIRIT_ASSASSIN) and v3 == BedwarsKitSkin.SPIRIT_ASSASSIN_PRISMATIC
end

function self.applyRGBEffect(_, p9) -- line: 56
    -- upvalues: Maid (copy), TweenService (copy), t1 (copy)
    local v4 = p9:WaitForChild("3DClothing", 3)

    if not v4 then
        return nil
    end

    local v5 = v4:WaitForChild("Head", 5)

    if not v5 then
        return nil
    end

    local v6 = v5:WaitForChild("Hair", 3)

    if not v6 then
        return nil
    end

    local v7 = p9:WaitForChild("3DClothing", 3)

    if not v7 then
        return nil
    end

    local v8 = v7:WaitForChild("UpperTorso", 5)

    if not v8 then
        return nil
    end

    local v9 = v8:WaitForChild("Neon1", 3)

    if not v9 then
        return nil
    end

    local v10 = p9:WaitForChild("3DClothing", 3)

    if not v10 then
        return nil
    end

    local v11 = v10:WaitForChild("UpperTorso", 5)

    if not v11 then
        return nil
    end

    local v12 = v11:WaitForChild("Neon2", 3)

    if not v12 then
        return nil
    end

    local v13 = p9:WaitForChild("3DClothing", 3)

    if not v13 then
        return nil
    end

    local v14 = v13:WaitForChild("LeftUpperLeg", 5)

    if not v14 then
        return nil
    end

    local v15 = v14:WaitForChild("Neon", 3)

    if not v15 then
        return nil
    end

    local v16 = p9:WaitForChild("3DClothing", 3)

    if not v16 then
        return nil
    end

    local v17 = v16:WaitForChild("RightUpperLeg", 5)

    if not v17 then
        return nil
    end

    local v18 = v17:WaitForChild("Neon", 3)

    if not v18 then
        return nil
    end

    local v19 = p9:WaitForChild("3DClothing", 3)

    if not v19 then
        return nil
    end

    local v20 = v19:WaitForChild("LowerTorso", 5)

    if not v20 then
        return nil
    end

    local v21 = v20:WaitForChild("Neon1", 3)

    if not v21 then
        return nil
    end

    local v22 = p9:WaitForChild("3DClothing", 3)

    if not v22 then
        return nil
    end

    local v23 = v22:WaitForChild("LowerTorso", 5)

    if not v23 then
        return nil
    end

    local v24 = v23:WaitForChild("Neon2", 3)

    if not v24 then
        return nil
    end

    local v25 = p9:WaitForChild("3DClothing", 3)

    if not v25 then
        return nil
    end

    local v26 = v25:WaitForChild("LowerTorso", 5)

    if not v26 then
        return nil
    end

    local v27 = v26:WaitForChild("Neon3", 3)

    if not v27 then
        return nil
    end

    local t5 = {
        v6,
        v9,
        v12,
        v15,
        v18,
        v21,
        v24,
        v27
    }

    task.spawn(function() -- line: 154
        -- upvalues: p9 (copy), t5 (copy), Maid (copy), TweenService (copy), t1 (copy)
        local v28 = Maid.new()
        local Color3Value = Instance.new("Color3Value")

        Color3Value.Value = t1[1]
        v28:GiveTask(Color3Value.Changed:Connect(function(p10) -- line: 158
            -- upvalues: t5 (copy)
            for v29, v30 in t5 do
                local _ = v29 - 1

                v30.Color = p10
            end
        end))

        local n1 = 1

        while p9.Parent ~= nil do
            local v31 = TweenService:Create(Color3Value, TweenInfo.new(1), {
                Value = t1[n1 + 1]
            })

            v31:Play()
            v31.Completed:Wait()
            n1 += 1

            if #t1 <= n1 then
                n1 = 0
            end
        end

        v28:DoCleaning()
    end)
end

KnitClient.CreateController(self.new())

return nil
