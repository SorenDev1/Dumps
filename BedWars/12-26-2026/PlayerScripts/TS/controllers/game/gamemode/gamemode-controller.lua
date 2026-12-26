-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local BlockSelectorMode = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out", "client", "select", "block-selector").BlockSelectorMode
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ComponentUtil, UILayers = out.ComponentUtil, out.UILayers
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ContextActionService, Players = services.ContextActionService, services.Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local ClientBlockEngine = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "block-engine", "client-block-engine").ClientBlockEngine
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "components", "creative-id-billboard-component").default
local GamemodeType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "gamemode", "gamemode-type").GamemodeType
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local CreativeInventory = RuntimeLib.import(script, script.Parent, "creative", "ui", "creative-inventory").CreativeInventory
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 28
        return "GamemodeController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 34
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 38
    -- upvalues: Maid (copy), KnitController (copy), GamemodeType (copy), default2 (copy)
    KnitController.constructor(p1)
    p1.Name = "GamemodeController"
    p1.gamemodeRemotes = default2.Client:GetNamespace("Gamemode")
    p1.currGamemode = GamemodeType.PVP
    p1.creativeAbilityMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 45
    -- upvalues: Flamework (copy), BlockSelectorMode (copy), ComponentUtil (copy), ContextActionService (copy), Players (copy), ClientSyncEvents (copy), ClientBlockEngine (copy), KnitController (copy), AbilityId (copy), default (copy), GamemodeType (copy), BedwarsImageId (copy), getItemMeta (copy)
    KnitController.KnitStart(p2)
    p2.gamemodeRemotes:OnEvent("GamemodeUpdate", function(p3) -- line: 47
        -- upvalues: p2 (copy), Flamework (copy), ComponentUtil (copy), ContextActionService (copy), AbilityId (copy), default (copy), GamemodeType (copy), BedwarsImageId (copy)
        p2.currGamemode = p3.gamemode

        if p3.gamemode == GamemodeType.CREATIVE then
            ContextActionService:BindActionAtPriority("creative-inventory-toggle", function(_, p5, _) -- line: 51
                -- upvalues: p2 (copy)
                if p5 == Enum.UserInputState.Begin then
                    p2:toggleCreativeInventory()
                end
            end, false, Enum.ContextActionPriority.Low.Value, Enum.KeyCode.C)

            local v3 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.BLOCK_PICKER, {
                abilityType = "ItemPrimary",
                abilityButton = {
                    icon = BedwarsImageId.ORE_BLOCK
                }
            }):expect()

            p2.creativeAbilityMaid:GiveTask(function() -- line: 63
                -- upvalues: v3 (copy)
                v3.Destroy()
            end)

            local v4 = ComponentUtil:getAllComponents(default)

            local function v5(p7) -- line: 69
                p7:displayBillboard()
            end

            for v6, v7 in v4 do
                local _ = v6 - 1

                v7:displayBillboard()
            end
        else
            ContextActionService:UnbindAction("creative-inventory-toggle")
            p2.creativeAbilityMaid:DoCleaning()

            local v8 = ComponentUtil:getAllComponents(default)

            local function v9(p8) -- line: 80
                p8:removeBillboard()
            end

            for v10, v11 in v8 do
                local _ = v10 - 1

                v11:removeBillboard()
            end
        end
    end)
    ClientSyncEvents.AbilityUsed:connect(function(p9) -- line: 88
        -- upvalues: p2 (copy), Flamework (copy), BlockSelectorMode (copy), Players (copy), ClientBlockEngine (copy), AbilityId (copy), getItemMeta (copy)
        if p9.ability ~= AbilityId.BLOCK_PICKER or p9.userCharacter ~= Players.LocalPlayer.Character then
            return nil
        end

        local v12 = ClientBlockEngine:getBlockSelector():getMouseInfo(BlockSelectorMode.SELECT)

        if v12 ~= nil then
            v12 = v12.target
        end

        if not v12 then
            return nil
        end

        local Name = v12.blockInstance.Name
        local v13 = getItemMeta(Name)

        if not (v13 and v13.block) then
            return nil
        end

        task.spawn(function() -- line: 109
            -- upvalues: Name (copy), p2 (copy), Flamework (copy)
            if p2:requestCreativeItem(Name) then
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendInfoNotification({
                    message = "Picked a block of <b>" .. Name .. "</b>."
                })
            end
        end)
    end)
end

function self.toggleCreativeInventory(p10) -- line: 119
    -- upvalues: Flamework (copy), UILayers (copy), BedwarsAppIds (copy), GamemodeType (copy), CreativeInventory (copy)
    if p10:getLocalPlayerGamemode() ~= GamemodeType.CREATIVE then
        return nil
    end

    local v14 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController")

    if v14:isAppOpen("CreativeInventory") then
        v14:closeApp("CreativeInventory")
    else
        v14:closeApp(BedwarsAppIds.INVENTORY)
        v14:openApp({
            appId = "CreativeInventory",
            app = CreativeInventory,
            layer = UILayers.MAIN
        }, {
            AppId = "CreativeInventory"
        })
    end
end

function self.requestCreativeItem(p11, p12) -- line: 137
    -- upvalues: GamemodeType (copy)
    if p11.currGamemode ~= GamemodeType.CREATIVE then
        return false
    end

    local v15 = p11.gamemodeRemotes:Get("RequestCreativeItem"):CallServer(p12)

    if v15 == nil then
        v15 = false
    end

    return v15
end

function self.getLocalPlayerGamemode(p13) -- line: 147
    return p13.currGamemode
end

function self.isLocalPlayerInCreativeMode(p14) -- line: 150
    -- upvalues: GamemodeType (copy)
    return p14.currGamemode == GamemodeType.CREATIVE
end

function self.isLocalPlayerInPVPMode(p15) -- line: 153
    -- upvalues: GamemodeType (copy)
    return p15.currGamemode == GamemodeType.PVP
end

KnitClient.CreateController(self.new())

return nil
