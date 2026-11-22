-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local GameQueryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").GameQueryUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, Workspace = services.CollectionService, services.Players, services.ReplicatedStorage, services.Workspace
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local BedwarsArmorSet = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "bedwars-armor-set").BedwarsArmorSet
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local getBedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").getBedwarsKitMeta
local BedwarsKitShop = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-shop").BedwarsKitShop
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "angel", "angel-kit")
local AngelKitUtil, AngelType = v2.AngelKitUtil, v2.AngelType
local AxolotlType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "axolotl", "axolotl-type").AxolotlType
local BarbarianKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "barbarian", "barbarian-kit").BarbarianKit
local AccessoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "accessory-util").AccessoryUtil
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 29
        return "LobbyKitDisplayComponent"
    end
})

self.__index = self

function self.new(...) -- line: 34
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 38
    -- upvalues: RuntimeLib (copy), Flamework (copy), default (copy), GameQueryUtil (copy), KnitClient (copy), v1 (copy), Maid (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), BedwarsAppIds (copy), BedwarsArmorSet (copy), BedwarsKit (copy), getBedwarsKitMeta (copy), BedwarsKitShop (copy), AngelKitUtil (copy), AngelType (copy), AxolotlType (copy), BarbarianKit (copy), AccessoryUtil (copy), WeldUtil (copy)
    p1.maid = Maid.new()

    if p2:IsA("BasePart") then
        p2.Transparency = 1
    end

    local Kit = p2:GetAttribute("Kit")
    local v5 = getBedwarsKitMeta(Kit)
    local v6 = table.find(BedwarsKitShop.BattlePassPodiumKits, Kit) ~= nil

    KnitClient.Controllers.ProximityPromptController:createProximityPrompt({
        RequiresLineOfSight = false,
        MaxActivationDistance = 11,
        HoldDuration = 0,
        ActionText = v5.name,
        ObjectText = v6 and "View Battle Pass" or "View Kit",
        Parent = p2
    }).Triggered:Connect(function(p3) -- line: 54
        -- upvalues: Kit (copy), v6 (copy), Flamework (copy), Players (copy), BedwarsAppIds (copy)
        if p3 == Players.LocalPlayer then
            if v6 then
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.BATTLEPASS, {})
            else
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.KIT_DETAILS_APP, {
                    SelectedKit = Kit
                })
            end
        end
    end)
    RuntimeLib.Promise.defer(function() -- line: 65
        -- upvalues: p2 (copy), Kit (copy), v5 (copy), default (copy), GameQueryUtil (copy), KnitClient (copy), v1 (copy), CollectionService (copy), ReplicatedStorage (copy), Workspace (copy), BedwarsArmorSet (copy), BedwarsKit (copy), AngelKitUtil (copy), AngelType (copy), AxolotlType (copy), BarbarianKit (copy), AccessoryUtil (copy), WeldUtil (copy)
        local v7 = p2:WaitForChild(Kit, 5)

        if not v7 then
            default.Warn("LobbyKitDisplayComponent: \"" .. Kit .. "\" did not appear under " .. p2:GetFullName())

            return nil
        end

        local previewLobbyDisplayConfig = v5.previewLobbyDisplayConfig

        if previewLobbyDisplayConfig ~= nil then
            previewLobbyDisplayConfig = previewLobbyDisplayConfig.armorSet
        end

        local Assets = ReplicatedStorage:FindFirstChild("Assets")

        if Assets ~= nil then
            Assets = Assets:FindFirstChild("Armor")
        end

        local v8 = if previewLobbyDisplayConfig == nil then nil else BedwarsArmorSet[previewLobbyDisplayConfig]

        if Assets and v8 then
            for _, v9 in v8 do
                local v10 = Assets:FindFirstChild(v9)

                if v10 then
                    for _, child in v10:GetChildren() do
                        if child:IsA("Accessory") then
                            AccessoryUtil:addAccessory(v7, child:Clone())
                        end
                    end
                end
            end
        end

        local v11 = v5

        if v5 ~= nil then
            v11 = v5.kitItems
        end

        if v11 ~= nil then
            for _, v12 in v11 do
                if v12.previewOnLobbyDisplayModel then
                    local Items = ReplicatedStorage:FindFirstChild("Items")

                    if Items ~= nil then
                        Items = Items:FindFirstChild(v12.itemType)

                        if Items ~= nil then
                            Items = Items:Clone()
                        end
                    end

                    if Items then
                        Items.Parent = v7
                    end
                end
            end

            WeldUtil:weldCharacterAccessories(v7)
        end

        if Kit == BedwarsKit.ANGEL then
            task.defer(function() -- line: 125
                -- upvalues: v7 (copy), AngelKitUtil (copy), AngelType (copy)
                local v13 = true

                repeat
                    local v14 = if v13 then AngelType.LIGHT else AngelType.VOID

                    AngelKitUtil.changeAngelAppearance(v7, v14)
                    v13 = not v13

                    local v15 = task.wait(3)
                until v15 == 0 or v15 ~= v15 or not v15
            end)
        elseif Kit == BedwarsKit.BARBARIAN then
            BarbarianKit.updateAppearance(v7, BarbarianKit.FULL_RAGE)
        elseif Kit == BedwarsKit.AXOLOTL then
            for _, v16 in v1.values(AxolotlType) do
                KnitClient.Controllers.AxolotlController:createClientOnlyAxolotlData(v7, v16)
            end
        elseif Kit == BedwarsKit.CYBER then
            local v17 = ReplicatedStorage.Assets:WaitForChild("Projectiles", 3)

            if not v17 then
                default.Warn("LobbyKitDisplayComponent: \"Projectiles\" did not appear under " .. ReplicatedStorage.Assets:GetFullName())

                return nil
            end

            local v18 = v17:WaitForChild("drone", 3)

            if not v18 then
                default.Warn("LobbyKitDisplayComponent: \"drone\" did not appear under " .. v17:GetFullName())

                return nil
            end

            local t5 = {
                (Vector3.new(2, 3, 2)),
                (Vector3.new(-2.5, 5, -2)),
                (Vector3.new(2, 1, -3.4)),
                (Vector3.new(-2.9, -1.3, 2.4))
            }
            local n1 = 0
            local v19 = false

            while true do
                if v19 then
                    n1 += 1
                else
                    v19 = true
                end

                if not (n1 < #t5) then
                    break
                end

                local v20 = t5[n1 + 1]
                local clone = v18:Clone()
                local Humanoid = clone:FindFirstChild("Humanoid")

                if Humanoid ~= nil then
                    Humanoid:Destroy()
                end

                for _, descendant in clone:GetDescendants() do
                    if descendant:IsA("BasePart") then
                        descendant.Anchored = true
                        descendant.CanCollide = false
                        descendant.CastShadow = false
                        GameQueryUtil:setQueryIgnored(descendant, true)
                    end
                end

                clone:PivotTo(v7:GetPrimaryPartCFrame() + v20)
                clone.Parent = Workspace
                CollectionService:AddTag(clone, "LobbyDrone")
            end
        end
    end)
end

function self.Destroy(p4) -- line: 188
    p4.maid:DoCleaning()
end

self.Tag = "LobbyKitDisplayComponent"

return self
