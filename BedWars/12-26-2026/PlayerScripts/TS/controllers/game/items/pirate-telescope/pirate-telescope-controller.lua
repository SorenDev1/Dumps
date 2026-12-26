-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local AnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AnimationUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService, TweenService, Workspace = services.Players, services.RunService, services.TweenService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BalanceFile = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "balance-file").BalanceFile
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local v1 = TweenInfo.new(0.8, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut)
local v2 = TweenInfo.new(0.75, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut)
local PIRATE_TELESCOPE_RANGE = BalanceFile.PIRATE_TELESCOPE_RANGE
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 31
        return "PirateTelescopeService"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 37
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 41
    -- upvalues: Maid (copy), HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "PirateTelescopeService"
    p1.abilityMaid = Maid.new()
end

function self.isRelevantItem(_, p3) -- line: 46
    -- upvalues: ItemType (copy)
    return p3.itemType == ItemType.PIRATE_TELESCOPE
end

function self.onEnable(p4, _, _) -- line: 49
    -- upvalues: Flamework (copy), AbilityId (copy), getItemMeta (copy), ItemType (copy)
    p4:setupDestroyableYield(function() -- line: 50
        -- upvalues: Flamework (copy), AbilityId (copy), getItemMeta (copy), ItemType (copy)
        local v5 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")
        local PIRATE_TELESCOPE = AbilityId.PIRATE_TELESCOPE
        local image = getItemMeta(ItemType.PIRATE_TELESCOPE).image

        if image == nil then
            image = ""
        end

        local t4 = {
            abilityButton = {
                icon = image
            }
        }

        t4.abilityType = "ItemPrimary"

        return v5:enableAbility(PIRATE_TELESCOPE, t4):expect()
    end)
end

function self.onDisable(p7) -- line: 67
    p7.abilityMaid:DoCleaning()
end

function self.KnitStart(p8) -- line: 70
    -- upvalues: AnimationUtil (copy), Players (copy), ClientSyncEvents (copy), HandKnitController (copy), AbilityId (copy), AnimationType (copy), GameAnimationUtil (copy), default (copy)
    HandKnitController.KnitStart(p8)
    ClientSyncEvents.AbilityUsed:connect(function(p9) -- line: 72
        -- upvalues: AnimationUtil (copy), Players (copy), AbilityId (copy), AnimationType (copy), GameAnimationUtil (copy), default (copy)
        if p9.ability == AbilityId.PIRATE_TELESCOPE and p9.userCharacter == Players.LocalPlayer.Character then
            local v6 = default.Client:Get("PirateTelescopeAura"):CallServer()

            if v6 == nil then
                v6 = false
            end

            if v6 then
                local PlayerFromCharacter = Players:GetPlayerFromCharacter(p9.userCharacter)

                if PlayerFromCharacter then
                    local v7 = AnimationUtil:playAnimation(PlayerFromCharacter, GameAnimationUtil:getAssetId(AnimationType.BOBA_BLASTER_IDLE))

                    task.delay(1, function() -- line: 85
                        -- upvalues: v7 (copy)
                        if v7 ~= nil then
                            v7:Stop()
                        end

                        if v7 ~= nil then
                            v7:Destroy()
                        end
                    end)
                end
            end
        end
    end)
    default.Client:Get("PlayTelescopeEffect"):Connect(function(p10) -- line: 98
        -- upvalues: p8 (copy)
        p8:createRadius(p10.player)
    end)
end

function self.createRadius(_, p12) -- line: 102
    -- upvalues: make (copy), RunService (copy), TweenService (copy), Workspace (copy), EntityUtil (copy), v1 (copy), v2 (copy), PIRATE_TELESCOPE_RANGE (copy)
    local Team = p12.Team

    if Team ~= nil then
        Team = Team.TeamColor.Color
    end

    local v8 = EntityUtil:getEntity(p12)
    local Character = p12.Character

    if Character ~= nil then
        Character = Character:GetPrimaryPartCFrame().Position
    end

    if not Character then
        return nil
    end

    local t6 = {
        Size = Vector3.new(0.2, 0, 0),
        Parent = Workspace
    }

    t6.CFrame = CFrame.new(Character) - Vector3.new(0, 2, 0)
    t6.Orientation = Vector3.new(0, 0, 90)
    t6.Shape = Enum.PartType.Cylinder
    t6.Color = Team
    t6.Transparency = 0
    t6.CastShadow = false
    t6.Material = Enum.Material.ForceField
    t6.Reflectance = 0
    t6.Anchored = true
    t6.CanCollide = false
    t6.CanTouch = false
    t6.CanQuery = false

    local v9 = make("Part", t6)

    RunService.Heartbeat:Connect(function() -- line: 137
        -- upvalues: v8 (copy), v9 (copy)
        local v10

        if v9 then
            local v11 = v8

            if v8 ~= nil then
                v11 = v8:isAlive()
            end

            v10 = v11 and v8:getInstance():GetPrimaryPartCFrame().Position
        else
            v10 = v9
        end

        if not v10 then
            return nil
        end

        v9.Position = v8:getInstance():GetPrimaryPartCFrame().Position - Vector3.new(0, 2, 0)
    end)

    local v12 = TweenService:Create(v9, v1, {
        Size = Vector3.new(0.2, PIRATE_TELESCOPE_RANGE, PIRATE_TELESCOPE_RANGE)
    })

    v12:Play()

    local connection

    connection = v12.Completed:Connect(function() -- line: 162
        -- upvalues: v9 (copy), connection (ref), TweenService (copy), v2 (copy), PIRATE_TELESCOPE_RANGE (copy)
        TweenService:Create(v9, v2, {
            Size = Vector3.new(0.2, PIRATE_TELESCOPE_RANGE, PIRATE_TELESCOPE_RANGE),
            Position = Vector3.new(v9.Position.X, v9.Position.Y + 0.1 + 0.1, v9.Position.Z)
        }):Play()
        connection:Disconnect()
        v9:Destroy()
    end)
end

KnitClient.CreateController(self.new())

return nil
