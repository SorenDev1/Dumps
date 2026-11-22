-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, ContextActionService, Players, RunService = services.CollectionService, services.ContextActionService, services.Players, services.RunService
local Workspace = services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local OwlBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "owl-balance-file").OwlBalance
local isAlliedOwlDummy = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "owl", "owl-target").isAlliedOwlDummy
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 29
        return "OwlTargetController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 35
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 39
    -- upvalues: Maid (copy), HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "OwlTargetController"
    p1.maid = Maid.new()
end

function self.KnitStart(p2) -- line: 44
    -- upvalues: Players (copy), ClientSyncEvents (copy), HandKnitController (copy), ClientStore (copy), AbilityId (copy), InventoryUtil (copy), default (copy)
    HandKnitController.KnitStart(p2)
    ClientSyncEvents.AbilityUsed:connect(function(p3) -- line: 46
        -- upvalues: p2 (copy), Players (copy), ClientStore (copy), AbilityId (copy), InventoryUtil (copy), default (copy)
        if p3.userCharacter ~= Players.LocalPlayer.Character or p3.ability ~= AbilityId.SUMMON_OWL or not p2.target then
            return
        end

        local v3 = Players:GetPlayerFromCharacter(p2.target) or p2.target

        if default.Client:Get("SummonOwl"):CallServer(v3) then
            ClientStore:dispatch({
                type = "UnequipItemInHand",
                equip = false
            })

            local v4 = InventoryUtil.getHandItem(Players.LocalPlayer)

            if v4 ~= nil then
                v4 = v4.itemType
            end

            if v4 then
                local Character = Players.LocalPlayer.Character

                if Character ~= nil then
                    local v5 = Character:WaitForChild(v4, 3)

                    if v5 ~= nil then
                        v5:Destroy()
                    end
                end
            end
        end
    end)
end

function self.isRelevantItem(_, p5) -- line: 73
    -- upvalues: ItemType (copy)
    return p5.itemType == ItemType.OWL_ORB
end

function self.onEnable(p6, _, _) -- line: 76
    -- upvalues: Flamework (copy), make (copy), ContextActionService (copy), Players (copy), RunService (copy), Workspace (copy), AbilityId (copy), OwlBalance (copy), EntityUtil (copy), BedwarsImageId (copy), images (copy)
    p6:setupYield(function() -- line: 77
        -- upvalues: p6 (copy), Flamework (copy), AbilityId (copy), BedwarsImageId (copy)
        p6.maid:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.SUMMON_OWL, {
            abilityType = "ItemPrimary",
            abilityButton = {
                icon = BedwarsImageId.OWL_IMAGE
            }
        }):expect())

        return function() -- line: 84
            -- upvalues: p6 (copy)
            p6.maid:DoCleaning()
        end
    end)
    ContextActionService:BindAction("Use Owl", function(_, p10, _) -- line: 88
        -- upvalues: Flamework (copy), AbilityId (copy)
        if p10 == Enum.UserInputState.Cancel then
            return nil
        end

        Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):useAbility(AbilityId.SUMMON_OWL)
    end, false, Enum.UserInputType.MouseButton1)
    p6.maid:GiveTask(RunService.Heartbeat:Connect(function() -- line: 94
        -- upvalues: p6 (copy), make (copy), Players (copy), Workspace (copy), OwlBalance (copy), EntityUtil (copy), images (copy)
        local CurrentCamera = Workspace.CurrentCamera

        if CurrentCamera ~= nil then
            CurrentCamera = CurrentCamera.CFrame
        end

        if not (CurrentCamera and EntityUtil:getLocalPlayerEntity()) then
            p6:removeTarget()

            return nil
        end

        local Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character = Character.PrimaryPart

            if Character ~= nil then
                Character = Character.Position
            end
        end

        if not Character then
            return nil
        end

        local v6 = p6:getPotentialTargetTeammates(Character, OwlBalance.OWL_ATTACH_MAX_RANGE)
        local Unit = Ray.new(CurrentCamera.Position, CurrentCamera.LookVector).Unit
        local n1 = 1e999
        local v7

        for _, v8 in v6 do
            local Position = v8:getInstance():GetPrimaryPartCFrame().Position
            local v9 = Unit:ClosestPoint(Position)
            local Magnitude = (Position - v9).Magnitude

            if not (Magnitude > 60) then
                local v10 = Magnitude + (Unit.Origin - v9).Magnitude / 3

                if v10 < n1 then
                    n1 = v10
                    v7 = v8:getInstance()
                end
            end
        end

        if p6.target ~= v7 then
            p6:removeTarget()

            if v7 then
                local v11 = Color3.fromRGB(0, 133, 255)

                p6.targetIcon = make("BillboardGui", {
                    StudsOffset = Vector3.new(0, 7, 0),
                    AlwaysOnTop = true,
                    Parent = v7.PrimaryPart,
                    Size = UDim2.fromOffset(40, 40),
                    Children = {
                        make("ImageLabel", {
                            BackgroundTransparency = 1,
                            ImageTransparency = 0,
                            Image = images.ui.hud.world_indicator_icon,
                            Size = UDim2.fromScale(1, 1),
                            ScaleType = Enum.ScaleType.Fit,
                            ImageColor3 = v11
                        })
                    }
                })
            end
        end

        p6.target = v7
    end))
end

function self.onDisable(p12) -- line: 165
    -- upvalues: ContextActionService (copy)
    p12:removeTarget()
    p12.maid:DoCleaning()
    ContextActionService:UnbindAction("Use Owl")
end

function self.removeTarget(p13) -- line: 170
    p13.target = nil

    local targetIcon = p13.targetIcon

    if targetIcon ~= nil then
        targetIcon:Destroy()
    end
end

function self.getPotentialTargetTeammates(_, p15, p16) -- line: 177
    -- upvalues: CollectionService (copy), Players (copy), OwlBalance (copy), isAlliedOwlDummy (copy), EntityUtil (copy)
    local t4 = {}

    for _, player in Players:GetPlayers() do
        local Character = player.Character

        if Character ~= nil then
            Character = Character.PrimaryPart
        end

        if Character then
            Character = (player.Character.PrimaryPart.Position - p15).Magnitude < OwlBalance.OWL_ATTACH_MAX_RANGE

            if Character then
                Character = player.Team == Players.LocalPlayer.Team and player ~= Players.LocalPlayer

                if Character then
                    local IsOwlTarget = player:GetAttribute("IsOwlTarget")

                    if IsOwlTarget == 0 then
                        IsOwlTarget = false
                    elseif IsOwlTarget ~= IsOwlTarget or IsOwlTarget == "" then
                        IsOwlTarget = false
                    end

                    Character = not IsOwlTarget
                end
            end
        end

        if Character then
            local v12 = EntityUtil:getEntity(player)

            if v12 then
                table.insert(t4, v12)
            end
        end
    end

    for _, v13 in CollectionService:GetTagged("inventory-entity") do
        local v14 = not isAlliedOwlDummy(Players.LocalPlayer, v13) or v13:GetAttribute("IsOwlTarget")

        if v14 == 0 then
            local PrimaryPart = v13.PrimaryPart

            if PrimaryPart and not (p16 <= (PrimaryPart.Position - p15).Magnitude) then
                local v15 = EntityUtil:getEntity(v13)

                if if v15 == nil then v15 else v15:isAlive() then
                    table.insert(t4, v15)
                end
            end
        elseif v14 ~= v14 or v14 == "" or not v14 then
            local PrimaryPart = v13.PrimaryPart

            if PrimaryPart and not (p16 <= (PrimaryPart.Position - p15).Magnitude) then
                local v17 = EntityUtil:getEntity(v13)

                if if v17 == nil then v17 else v17:isAlive() then
                    table.insert(t4, v17)
                end
            end
        end
    end

    return t4
end

KnitClient.CreateController(self.new())

return nil
