-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, WatchCharacter = out.ColorUtil, out.WatchCharacter
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local TweenService, Workspace = services.TweenService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local PrismaticMarinaColors = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "kit", "jellyfish", "jellyfish-kit-util").PrismaticMarinaColors
local isUsingKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "kit-util").isUsingKit
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 21
        return "JellyfishPrismaticController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 27
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 31
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "JellyfishPrismaticController"
end

function self.KnitStart(p2) -- line: 35
    -- upvalues: WatchCharacter (copy), KnitController (copy)
    KnitController.KnitStart(p2)
    WatchCharacter(function(p3, p4, p5) -- line: 37
        -- upvalues: p2 (copy)
        if p2:isPrismaticSkinEquipped(p3) then
            p2:applyRGBEffect(p3, p4)
        else
            p5:GiveTask(p4:GetAttributeChangedSignal("KitSkin"):Connect(function() -- line: 41
                -- upvalues: p3 (copy), p4 (copy), p2 (copy)
                if p2:isPrismaticSkinEquipped(p3) then
                    p2:applyRGBEffect(p3, p4)
                end
            end))
        end
    end)
end

function self.isPrismaticSkinEquipped(_, p7) -- line: 49
    -- upvalues: KnitClient (copy), BedwarsKitSkin (copy), BedwarsKit (copy), isUsingKit (copy)
    local Character = p7.Character

    if not Character then
        return false
    end

    local v3 = KnitClient.Controllers.KitController:getKitSkin(Character)

    KnitClient.Controllers.KitController:getActiveKits(p7)

    return isUsingKit(p7, BedwarsKit.JELLYFISH) and v3 == BedwarsKitSkin.JELLYFISH_PRISMATIC
end

function self.applyRGBEffect(_, p9, p10) -- line: 58
    -- upvalues: ColorUtil (copy), Maid (copy), default (copy), TweenService (copy), Workspace (copy), PrismaticMarinaColors (copy)
    local v4 = p10:WaitForChild("3DClothing", 5)

    if v4 then
        local v5 = v4:WaitForChild("Head", 5)

        if v5 then
            local v6 = v5:WaitForChild("Prismatic_InnerHat", 5)

            if if v6 == nil then v6 else v6:IsA("MeshPart") then
                local v7 = v5:WaitForChild("Prismatic_Tentacles", 5)

                if if v7 == nil then v7 else v7:IsA("MeshPart") then
                    local v8 = v4:WaitForChild("LowerTorso", 5)

                    if v8 then
                        local v9 = v8:WaitForChild("Prismatic_Skirt", 5)

                        if if v9 == nil then v9 else v9:IsA("MeshPart") then
                            local t4 = {
                                v6,
                                v7,
                                v9
                            }
                            local Children = v7:GetChildren()

                            local function v10(p11) -- line: 121
                                return p11:IsA("Decal")
                            end

                            local t5 = {}
                            local n1 = 0

                            for v11, v12 in Children do
                                local _ = v11 - 1

                                if v12:IsA("Decal") == true then
                                    n1 += 1
                                    t5[n1] = v12
                                end
                            end

                            task.spawn(function() -- line: 135
                                -- upvalues: p10 (copy), t4 (copy), t5 (copy), ColorUtil (copy), Maid (copy), TweenService (copy), PrismaticMarinaColors (copy)
                                local v13 = Maid.new()
                                local Color3Value = Instance.new("Color3Value")

                                Color3Value.Value = PrismaticMarinaColors[1]
                                v13:GiveTask(Color3Value.Changed:Connect(function(p12) -- line: 139
                                    -- upvalues: t4 (copy), t5 (copy), ColorUtil (copy)
                                    for v14, v15 in t4 do
                                        local _ = v14 - 1

                                        v15.Color = p12
                                    end

                                    for v16, v17 in t5 do
                                        local _ = v16 - 1

                                        v17.Color3 = ColorUtil.darken(p12, 0.3)
                                    end
                                end))

                                local n2 = 1

                                while p10.Parent ~= nil do
                                    local v18 = TweenService:Create(Color3Value, TweenInfo.new(2), {
                                        Value = PrismaticMarinaColors[n2 + 1]
                                    })

                                    v18:Play()
                                    v18.Completed:Wait()
                                    n2 += 1

                                    if #PrismaticMarinaColors <= n2 then
                                        n2 = 0
                                    end
                                end

                                v13:DoCleaning()
                            end)

                            return
                        end

                        if p9.Character == p10 and p10:IsDescendantOf(Workspace) then
                            default.Warn("[JellyfishPrismaticController] Missing Prismatic_Skirt on " .. p10:GetFullName())
                        end
                    elseif p9.Character == p10 and p10:IsDescendantOf(Workspace) then
                        default.Warn("[JellyfishPrismaticController] Missing LowerTorso clothing on " .. p10:GetFullName())
                    end
                elseif p9.Character == p10 and p10:IsDescendantOf(Workspace) then
                    default.Warn("[JellyfishPrismaticController] Missing Prismatic_Tentacles on " .. p10:GetFullName())
                end
            elseif p9.Character == p10 and p10:IsDescendantOf(Workspace) then
                default.Warn("[JellyfishPrismaticController] Missing Prismatic_InnerHat on " .. p10:GetFullName())
            end
        elseif p9.Character == p10 and p10:IsDescendantOf(Workspace) then
            default.Warn("[JellyfishPrismaticController] Missing Head clothing on " .. p10:GetFullName())
        end
    elseif p9.Character == p10 and p10:IsDescendantOf(Workspace) then
        default.Warn("[JellyfishPrismaticController] Missing 3DClothing on " .. p10:GetFullName())
    end

    return nil
end

KnitClient.CreateController(self.new())

return nil
