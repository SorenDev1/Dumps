-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local getAbilityMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").getAbilityMeta
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local inspect = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "inspect", "inspect")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local getBedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").getBedwarsKitMeta
local LoggerProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "log", "logger-provider").LoggerProvider
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 20
        return "BaseKitController"
    end,
    __index = KnitController
})

self.__index = self

function self.constructor(p1, p2, p3) -- line: 26
    -- upvalues: Maid (copy), KnitController (copy), getBedwarsKitMeta (copy), LoggerProvider (copy)
    KnitController.constructor(p1)
    p1.kit = p2
    p1.preloadAssets = p3
    p1.Name = "BaseKitController"
    p1.localLogicActivate = false
    p1.localKitActivationId = 0
    p1.localKitMaid = Maid.new()
    p1.replicationLogicActivate = false
    p1.replicationKitMaid = Maid.new()
    p1.retryThread = nil
    p1.clientReady = false
    p1.playersUsingKit = {}
    p1.kitMeta = getBedwarsKitMeta(p2)
    p1.logger = LoggerProvider.getLogger(p1.kit .. "_controller")
end

function self.KnitStart(p4) -- line: 42
    -- upvalues: KnitClient (copy), Players (copy), ClientSyncEvents (copy), KnitController (copy), MatchState (copy), default (copy), PlaceUtil (copy)
    KnitController.KnitStart(p4)
    KnitClient.Controllers.KitController:watchKit(function(p5, p6) -- line: 45
        -- upvalues: p4 (copy), KnitClient (copy), MatchState (copy), PlaceUtil (copy)
        if p6 == p4.kit then
            p4:add(p5)

            if PlaceUtil.isGameServer() and KnitClient.Controllers.MatchController:getMatchState() == MatchState.RUNNING then
                p4:initKit(p5)
            end
        end
    end)
    ClientSyncEvents.MatchStateChange:connect(function(p7) -- line: 54
        -- upvalues: p4 (copy), Players (copy), MatchState (copy)
        if p7.matchState ~= MatchState.RUNNING or next(p4.playersUsingKit) == nil then
            return nil
        end

        task.spawn(function() -- line: 61
            -- upvalues: p4 (copy), Players (copy)
            for v2 in p4.playersUsingKit do
                local PlayerByUserId = Players:GetPlayerByUserId(v2)

                if PlayerByUserId then
                    p4:initKit(PlayerByUserId)
                end
            end
        end)
    end)
    Players.PlayerRemoving:Connect(function(p8) -- line: 75
        -- upvalues: p4 (copy), KnitClient (copy), MatchState (copy), PlaceUtil (copy)
        p4:remove(p8)

        if PlaceUtil.isLobbyServer() or KnitClient.Controllers.MatchController:getMatchState() == MatchState.RUNNING then
            p4:deinitKit(p8)
        end
    end)
    ClientSyncEvents.KitUnequip:connect(function(p9) -- line: 81
        -- upvalues: p4 (copy), KnitClient (copy), MatchState (copy)
        if p9.kit ~= p4.kit then
            return nil
        end

        p4:remove(p9.player)

        local MatchController = KnitClient.Controllers.MatchController

        if MatchController ~= nil then
            MatchController = MatchController:getMatchState()
        end

        if MatchController == MatchState.RUNNING then
            p4:deinitKit(p9.player)
        end
    end)
    default.Client:Get("KitControllerReadyResponse"):Connect(function(p10) -- line: 94
        -- upvalues: p4 (copy)
        if p10 ~= p4.kit then
            return nil
        end

        p4.clientReady = true
    end)
end

function self.add(p11, p12) -- line: 101
    p11.playersUsingKit[p12.UserId] = true
    p11.logger:Verbose("[BASE-KIT-CONTROLLER] Add player " .. p12.Name .. " to kit: " .. p11.kit .. " ")
end

function self.remove(p13, p14) -- line: 107
    if p13.playersUsingKit[p14.UserId] == nil then
        return nil
    end

    p13.playersUsingKit[p14.UserId] = nil
    p13.logger:Verbose("[BASE-KIT-CONTROLLER] Remove player " .. p14.Name .. " from kit: " .. p13.kit .. " ")
end

function self.initKit(p15, p16) -- line: 118
    -- upvalues: Players (copy), default (copy), self (copy)
    p15:activateKitReplication()

    if p16 == Players.LocalPlayer then
        p15:activateLocalKit()
    end

    if Players.LocalPlayer == p16 then
        if p15.retryThread then
            task.cancel(p15.retryThread)
            p15.retryThread = nil
        end

        p15.clientReady = false
        p15.retryThread = task.spawn(function() -- line: 131
            -- upvalues: p15 (copy), p16 (copy), default (copy), self (copy)
            local n1 = 0

            while n1 < self.RETRIES + 1 and not p15.clientReady do
                default.Client:Get("KitControllerReady"):SendToServer(p15.kit)
                task.wait(self.RETRY_DELAY)
                n1 += 1
            end

            if self.RETRIES + 1 <= n1 and not p15.clientReady then
                p15.logger:Error("[BASE-KIT-CONTROLLER] Kit " .. p15.kit .. " failed to initialize for player " .. p16.Name)
            end
        end)
    end

    p15.logger:Verbose("[BASE-KIT-CONTROLLER] Init Kit " .. p15.kit .. " for player: " .. p16.Name)
end

function self.deinitKit(p17, p18) -- line: 150
    -- upvalues: Players (copy)
    p17.playersUsingKit[p18.UserId] = nil

    if p18 == Players.LocalPlayer then
        if p17.retryThread then
            task.cancel(p17.retryThread)
            p17.retryThread = nil
        end

        p17:deactivateLocalKit()
    end

    if next(p17.playersUsingKit) == nil then
        p17:deactivateKitReplication()
    end

    p17.logger:Verbose("[BASE-KIT-CONTROLLER] Deinit Kit " .. p17.kit .. " for player: " .. p18.Name)
end

function self.activateLocalKit(p19) -- line: 168
    if p19.localLogicActivate then
        return nil
    end

    p19.localLogicActivate = true
    p19.localKitActivationId += 1
    p19:onKitLocalActivated(p19.localKitMaid)
    p19:preloadKitAssets()
    p19:setupInnateAbilities()
    p19.logger:Verbose("[BASE-KIT-CONTROLLER] Activated Local Kit: " .. p19.kit)
end

function self.deactivateLocalKit(p20) -- line: 179
    -- upvalues: Flamework (copy)
    if not p20.localLogicActivate then
        return nil
    end

    p20.localLogicActivate = false
    p20.localKitActivationId += 1

    if p20.kitMeta.abilities ~= nil and #p20.kitMeta.abilities ~= 0 then
        local abilities = p20.kitMeta.abilities

        local function v3(p21) -- line: 188
            -- upvalues: Flamework (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):disableAbility(p21.abilityId)
        end

        for v4, v5 in abilities do
            local _ = v4 - 1

            Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):disableAbility(v5.abilityId)
        end
    end

    p20.localKitMaid:DoCleaning()
    p20:onKitLocalDeactivated()
    p20.logger:Verbose("[BASE-KIT-CONTROLLER] Deactivated Local Kit: " .. p20.kit)
end

function self.activateKitReplication(p22) -- line: 199
    -- upvalues: ClientSyncEvents (copy)
    if p22.replicationLogicActivate then
        return nil
    end

    p22.replicationLogicActivate = true

    if p22.kitMeta.abilities ~= nil and #p22.kitMeta.abilities ~= 0 then
        p22.replicationKitMaid:GiveTask(ClientSyncEvents.AbilityUsed:connect(function(p23) -- line: 205
            -- upvalues: p22 (copy)
            p22:onAbilityUsed(p23.userCharacter, p23)
        end))
    end

    p22:onKitReplicationActivated(p22.replicationKitMaid)
    p22.logger:Verbose("[BASE-KIT-CONTROLLER] Activate Kit Replication: " .. p22.kit)
end

function self.deactivateKitReplication(p24) -- line: 212
    p24.replicationLogicActivate = false
    p24.replicationKitMaid:DoCleaning()
    p24:onKitReplicationDeactivated()
    p24.logger:Verbose("[BASE-KIT-CONTROLLER] Deactivate Kit Replication: " .. p24.kit)
end

function self.preloadKitAssets(p25) -- line: 218
    -- upvalues: KnitClient (copy)
    if p25.preloadAssets then
        KnitClient.Controllers.PreloadController:runPreload(p25.preloadAssets)
    end
end

function self.setupInnateAbilities(p26) -- line: 223
    -- upvalues: Flamework (copy), getAbilityMeta (copy), KnitClient (copy), inspect (copy), ClientSyncEvents (copy), MatchState (copy)
    local abilities = p26.kitMeta.abilities

    if abilities ~= nil then
        local function v6(p27) -- line: 226
            return p27.innate
        end

        local t3 = {}
        local n2 = 0

        for v7, v8 in abilities do
            local _ = v7 - 1

            if v8.innate == true then
                n2 += 1
                t3[n2] = v8
            end
        end

        abilities = t3
    end

    if abilities == nil or #abilities == 0 then
        return nil
    end

    local v9 = false
    local localKitActivationId = p26.localKitActivationId

    local function v10(p28) -- line: 247
        -- upvalues: p26 (copy), v9 (ref), localKitActivationId (copy), Flamework (copy), getAbilityMeta (copy), inspect (copy)
        v9 = true

        local function v11(p29) -- line: 250
            -- upvalues: p26 (copy), localKitActivationId (copy), Flamework (copy), getAbilityMeta (copy), inspect (copy)
            if not p29.innate or Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbility(p29.abilityId) then
                return nil
            end

            local v12 = getAbilityMeta(p29.abilityId)

            p26.logger:Verbose("[BASE-KIT-CONTROLLER] Setup Innate Ability Request: " .. p29.abilityId .. " " .. tostring(p29.innate) .. " " .. inspect(p29.triggerConfigOverride or v12.triggerConfig))
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(p29.abilityId, p29.triggerConfigOverride or v12.triggerConfig):andThen(function(p30) -- line: 260
                -- upvalues: p29 (copy), p26 (copy), localKitActivationId (copy), Flamework (copy)
                if not p26.localLogicActivate or p26.localKitActivationId ~= localKitActivationId then
                    if not p26.localLogicActivate then
                        Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):disableAbility(p29.abilityId)
                    end

                    return nil
                end

                p26.logger:Verbose("[BASE-KIT-CONTROLLER] Setup Innate Ability Succcess: " .. p29.abilityId .. " " .. tostring(p29.innate))
                p26:onInnateAbilityEnabled(p29, p30)
                p26.localKitMaid:GiveTask(p30)
            end)
        end

        for v13, v14 in p28 do
            v11(v14, v13 - 1, p28)
        end
    end

    p26.localKitMaid:GiveTask(ClientSyncEvents.MatchStateChange:connect(function(p31) -- line: 280
        -- upvalues: abilities (ref), v9 (ref), v10 (copy), MatchState (copy)
        if p31.matchState == MatchState.RUNNING and not v9 then
            v10(abilities)
        end
    end))

    if KnitClient.Controllers.MatchController:getMatchState() == MatchState.RUNNING and not v9 then
        v10(abilities)
    end
end

self.RETRIES = 12
self.RETRY_DELAY = 5

return {
    BaseKitController = self
}
