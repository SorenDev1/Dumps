-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ExpireList = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ExpireList
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local CustomMatchRoleAttribute = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "custom-match", "custom-match-role").CustomMatchRoleAttribute
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local BedwarsShop = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "bedwars-shop").BedwarsShop
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "host-panel", "host-panel-settings.dto")
local HostPanelDropdown, HostPanelDropdownMeta, HostPanelToggle, HostPanelToggleValue = v2.HostPanelDropdown, v2.HostPanelDropdownMeta, v2.HostPanelToggle, v2.HostPanelToggleValue
local ServerBrowserConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "map", "server-browser", "server-browser-constants").ServerBrowserConstants
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 25
        return "CustomMatchController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 31
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 35
    -- upvalues: ExpireList (copy), KnitController (copy), ServerBrowserConstants (copy), default2 (copy)
    KnitController.constructor(p1)
    p1.Name = "CustomMatchController"
    p1.isServerPublished = ServerBrowserConstants.DEFAULT_VISIBILITY_MODE
    p1.playerAvatarImages = {}
    p1.playerMaxHealth = {}
    p1.customMatchRemotes = default2.Client:GetNamespace("CustomMatches")
    p1.roleCacheExpireList = ExpireList.new(3)
    p1.roleCache = {}
end

function self.KnitStart(p2) -- line: 45
    -- upvalues: KnitClient (copy), KnitController (copy), ClientStore (copy), MatchState (copy), default2 (copy), PlaceUtil (copy)
    KnitController.KnitStart(p2)
    p2.customMatchRemotes:OnEvent("SavedMapsUpdate", function(p3) -- line: 47
        -- upvalues: ClientStore (copy)
        ClientStore:dispatch({
            type = "CustomMatchSetMapSaves",
            mapSaves = p3
        })
    end)

    if not PlaceUtil.isGameServer() then
        return
    end

    p2.customMatchRemotes:OnEvent("HostPanelUpdate", function(p4) -- line: 55
        -- upvalues: ClientStore (copy)
        if p4.hostPanelSettings then
            ClientStore:dispatch({
                type = "CustomMatchSetSettings",
                settings = p4.hostPanelSettings
            })
        end

        if p4.auditLog then
            ClientStore:dispatch({
                type = "CustomMatchSetHostPanelAuditLog",
                updateType = p4.auditLog.updateType,
                hostPanelAuditLog = p4.auditLog.log
            })
        end
    end)
    p2.customMatchRemotes:Get("RequestHostPanelUpdate"):SendToServer()
    default2.Client:WaitFor("MatchStateEvent"):expect():Connect(function(_, p6, _) -- line: 72
        -- upvalues: p2 (copy), KnitClient (copy), ClientStore (copy), MatchState (copy), default2 (copy)
        if not p6 then
            return nil
        end

        default2.Client:GetNamespace("CustomMatches"):Get("RequestMatchMapSaveInfo"):CallServerAsync():andThen(function(p8) -- line: 77
            -- upvalues: p2 (copy), KnitClient (copy), ClientStore (copy), MatchState (copy)
            if not p8 then
                return nil
            end

            ClientStore:dispatch({
                type = "CustomMatchSetMapSaveInfo",
                mapSaveData = p8
            })

            if KnitClient.Controllers.MatchController:getMatchState() == MatchState.PRE then
                p2:setupMapCreditsBillboard(p8)
            end
        end)
        p2.customMatchRemotes:Get("SendMatchMapSaveInfo"):Connect(function(p9) -- line: 91
            -- upvalues: p2 (copy), KnitClient (copy), ClientStore (copy), MatchState (copy)
            ClientStore:dispatch({
                type = "CustomMatchSetMapSaveInfo",
                mapSaveData = p9
            })

            if KnitClient.Controllers.MatchController:getMatchState() == MatchState.PRE then
                p2:setupMapCreditsBillboard(p9)
            end
        end)
    end)
end

function self.isCustomMatch(_) -- line: 112
    -- upvalues: KnitClient (copy)
    local v5, v6 = KnitClient.Controllers.MatchController:getCustomMatchConfigAsync():await()

    return v5 and v6 ~= nil
end

function self.getRole(p11, p12) -- line: 116
    -- upvalues: CustomMatchRoleAttribute (copy)
    if p11.roleCacheExpireList:has(p12.UserId) then
        return p11.roleCache[p12.UserId]
    end

    local Attribute = p12:GetAttribute(CustomMatchRoleAttribute)

    p11.roleCacheExpireList:add(p12.UserId)

    if Attribute then
        p11.roleCache[p12.UserId] = Attribute
    end

    return Attribute
end

function self.setupMapCreditsBillboard(_, p14) -- line: 131
    -- upvalues: KnitClient (copy)
    KnitClient.Controllers.MapController:setupMapCreditsBillboard({
        p14.creatorUserId
    }, p14.mapTitle, p14.thumbnailImage)
end

function self.setTeamOreGenerators(p15, p16, p17) -- line: 134
    -- upvalues: ClientStore (copy)
    p15.customMatchRemotes:Get("SetTeamOreGeneratorSpeedMult"):CallServerAsync(p16, p17)
    ClientStore:dispatch({
        type = "CustomMatchUpdateTeamOreGen",
        teamId = p17,
        speedMultiplier = p16
    })
end

function self.setGlobalOreGenerators(p18, p19, p20) -- line: 142
    -- upvalues: ClientStore (copy)
    p18.customMatchRemotes:Get("SetGlobalOreGeneratorSpeedMult"):CallServerAsync(p19, p20)
    ClientStore:dispatch({
        type = "CustomMatchUpdateGlobalOreGen",
        itemType = p20,
        speedMultiplier = p19
    })
end

function self.setDeathmatchTime(p21, p22) -- line: 150
    -- upvalues: ClientStore (copy)
    p21.customMatchRemotes:Get("SetDeathmatchTime"):CallServerAsync(p22)
    ClientStore:dispatch({
        type = "CustomMatchUpdateSome",
        settings = {
            deathmatchTime = p22
        }
    })
end

function self.setRandomlySelectedShopItemCount(p23, p24) -- line: 159
    -- upvalues: ClientStore (copy)
    p23.customMatchRemotes:Get("SetRandomlySelectedShopItemCount"):CallServerAsync(p24)
    ClientStore:dispatch({
        type = "CustomMatchUpdateSome",
        settings = {
            randomlySelectedShopItemCount = p24
        }
    })
end

function self.setBlockDecayTime(p25, p26) -- line: 168
    -- upvalues: ClientStore (copy)
    p25.customMatchRemotes:Get("SetBlockDecayTime"):CallServerAsync(p26)
    ClientStore:dispatch({
        type = "CustomMatchUpdateSome",
        settings = {
            blockDecayTime = p26
        }
    })
end

function self.setSeverMaxPlayers(p27, p28) -- line: 177
    -- upvalues: ClientStore (copy)
    p27.customMatchRemotes:Get("SetServerMaxPlayers"):CallServerAsync(p28)
    ClientStore:dispatch({
        type = "CustomMatchUpdateSome",
        settings = {
            serverMaxPlayers = p28
        }
    })
end

function self.generateDropdownItems(_, p30) -- line: 186
    -- upvalues: HostPanelDropdownMeta (copy)
    local v7 = HostPanelDropdownMeta[p30]

    local function v8(p31) -- line: 188
        return {
            text = p31,
            value = p31
        }
    end

    local v9 = table.create(#v7)

    for v10, v11 in v7 do
        local _ = v10 - 1

        v9[v10] = {
            text = v11,
            value = v11
        }
    end

    return v9
end

function self.setDropdown(p32, p33, p34) -- line: 203
    -- upvalues: default (copy), ClientStore (copy), HostPanelDropdown (copy), HostPanelDropdownMeta (copy)
    local v12 = HostPanelDropdownMeta[p33]

    if table.find(v12, p34) == nil then
        return nil
    end

    if p33 == HostPanelDropdown.LateJoinTeam then
        p32.customMatchRemotes:Get("SetLateJoinTeam"):CallServerAsync(p34)
    elseif p33 == HostPanelDropdown.Weather then
        p32.customMatchRemotes:Get("SetWeather"):CallServerAsync(p34)
    else
        default.Warn("Host panel " .. tostring(p33) .. " is not being handled in the setDropdown function of custom-match-controller.tsx")
    end

    ClientStore:dispatch({
        type = "CustomMatchUpdateDropdown",
        dropdown = p33,
        value = p34
    })
end

function self.setToggle(p35, p36, p37) -- line: 229
    -- upvalues: default (copy), ClientStore (copy), HostPanelToggle (copy), HostPanelToggleValue (copy)
    local v13 = false
    local v14 = false
    local v15 = false
    local v16 = false
    local v17 = false
    local v18 = false
    local v19 = false
    local v20 = false
    local v21 = false
    local v22 = false
    local v23 = false
    local v24 = false
    local v25 = false
    local v26 = false
    local v27 = false
    local v28 = false
    local v29 = false
    local v30 = false
    local v31 = false
    local v32 = false
    local v33 = false
    local v34 = false
    local v35 = false
    local v36 = false
    local v37 = false
    local v38 = false

    if HostPanelToggleValue[p37] ~= nil then
        v13 = true
    else
        v38 = true
    end

    if v13 then
        if p36 == HostPanelToggle.BypassPlacementLimits then
            v15 = true
        else
            v14 = true
        end
    end

    v13 = false

    if v14 then
        if p36 == HostPanelToggle.HideAllNametags then
            v16 = true
        else
            v13 = true
        end
    end

    v14 = false

    if v13 then
        if p36 == HostPanelToggle.LockServer then
            v17 = true
        else
            v14 = true
        end
    end

    v13 = false

    if v14 then
        if p36 == HostPanelToggle.TeamOverflow then
            v18 = true
        else
            v13 = true
        end
    end

    v14 = false

    if v13 then
        if p36 == HostPanelToggle.TeamSwitching then
            v19 = true
        else
            v14 = true
        end
    end

    v13 = false

    local v39

    if v14 then
        if p36 == HostPanelToggle.LateJoining then
            v13 = true
        else
            v39 = false
            v20 = true
        end
    end

    v14 = false

    if v13 then
        v39 = true
        v20 = true
        p35.customMatchRemotes:Get("SetLateJoining"):CallServerAsync(p37)
    end

    v13 = false

    if v20 then
        if v39 then
            v14 = true
        else
            v13 = true
        end
    end

    v20 = false

    if v13 then
        if p36 == HostPanelToggle.PvP then
            v14 = true
        else
            v20 = true
        end
    end

    v13 = false

    if v20 then
        if p36 == HostPanelToggle.Emotes then
            v21 = true
        else
            v13 = true
        end
    end

    v20 = false

    if v13 then
        if p36 == HostPanelToggle.BedBreaking then
            v22 = true
        else
            v20 = true
        end
    end

    v13 = false

    if v20 then
        if p36 == HostPanelToggle.BlockBreaking then
            v23 = true
        else
            v13 = true
        end
    end

    v20 = false

    if v13 then
        if p36 == HostPanelToggle.BlockPlacing then
            v24 = true
        else
            v20 = true
        end
    end

    v13 = false

    if v20 then
        if p36 == HostPanelToggle.IgnoreBuildRestrictedRegions then
            v25 = true
        else
            v13 = true
        end
    end

    v20 = false

    if v13 then
        if p36 == HostPanelToggle.MapBorderDamage then
            v26 = true
        else
            v20 = true
        end
    end

    v13 = false

    if v20 then
        if p36 == HostPanelToggle.KeepInventoryOnDeath then
            v27 = true
        else
            v13 = true
        end
    end

    v20 = false

    if v13 then
        if p36 == HostPanelToggle.AllowRandomlySelectedShopItems then
            v28 = true
        else
            v20 = true
        end
    end

    v13 = false

    if v20 then
        if p36 == HostPanelToggle.SpawnGuardians then
            v29 = true
        else
            v13 = true
        end
    end

    v20 = false

    if v13 then
        if p36 == HostPanelToggle.SpawnTitan then
            v30 = true
        else
            v20 = true
        end
    end

    v13 = false

    if v20 then
        if p36 == HostPanelToggle.SpawnOres then
            v31 = true
        else
            v13 = true
        end
    end

    v20 = false

    if v13 then
        if p36 == HostPanelToggle.PassiveWeatherEffectsEnabled then
            v32 = true
        else
            v20 = true
        end
    end

    v13 = false

    if v20 then
        if p36 == HostPanelToggle.WeatherEventsEnabled then
            v33 = true
        else
            v13 = true
        end
    end

    v20 = false

    if v13 then
        if p36 == HostPanelToggle.Recalling then
            v34 = true
        else
            v20 = true
        end
    end

    v13 = false

    if v20 then
        if p36 == HostPanelToggle.GameVisibilityMode then
            v35 = true
        else
            v13 = true
        end
    end

    v20 = false

    if v13 then
        if p36 == HostPanelToggle.AutoRestartGame then
            v36 = true
        else
            v20 = true
        end
    end

    v13 = false

    if v20 then
        if p36 == HostPanelToggle.SpawnVoidMonsters then
            v37 = true
        else
            v13 = true
        end
    end

    if v13 then
        v38 = false
        default.Warn("Host panel " .. tostring(p36) .. " is not being handled in the setToggle function of custom-match-controller.tsx")
    end

    if v37 then
        v38 = false
        p35.customMatchRemotes:Get("SetToggle"):CallServerAsync(HostPanelToggle.SpawnVoidMonsters, p37)
    end

    if v36 then
        v38 = false
        p35.customMatchRemotes:Get("SetToggle"):CallServerAsync(HostPanelToggle.AutoRestartGame, p37)
    end

    if v35 then
        v38 = false
        p35.customMatchRemotes:Get("SetToggle"):CallServerAsync(HostPanelToggle.GameVisibilityMode, p37)
    end

    if v34 then
        v38 = false
        p35.customMatchRemotes:Get("SetToggle"):CallServerAsync(HostPanelToggle.Recalling, p37)
    end

    if v33 then
        v38 = false
        p35.customMatchRemotes:Get("SetToggle"):CallServerAsync(HostPanelToggle.WeatherEventsEnabled, p37)
    end

    if v32 then
        v38 = false
        p35.customMatchRemotes:Get("SetToggle"):CallServerAsync(HostPanelToggle.PassiveWeatherEffectsEnabled, p37)
    end

    if v31 then
        v38 = false
        p35.customMatchRemotes:Get("SetSpawnOres"):CallServerAsync(p37)
    end

    if v30 then
        v38 = false
        p35.customMatchRemotes:Get("SetSpawnTitan"):CallServerAsync(p37)
    end

    if v29 then
        v38 = false
        p35.customMatchRemotes:Get("SetSpawnGuardians"):CallServerAsync(p37)
    end

    if v28 then
        v38 = false
        p35.customMatchRemotes:Get("SetAllowRandomlySelectedShopItems"):CallServerAsync(p37)
    end

    if v27 then
        v38 = false
        p35.customMatchRemotes:Get("SetKeepInventoryOnDeath"):CallServerAsync(p37)
    end

    if v26 then
        v38 = false
        p35.customMatchRemotes:Get("SetDisableOutsideMapDamage"):CallServerAsync(p37)
    end

    if v25 then
        v38 = false
        p35.customMatchRemotes:Get("SetIgnoreBuildRestrictedRegions"):CallServerAsync(p37)
    end

    if v24 then
        v38 = false
        p35.customMatchRemotes:Get("SetBlockPlacing"):CallServerAsync(p37)
    end

    if v23 then
        v38 = false
        p35.customMatchRemotes:Get("SetBlockBreaking"):CallServerAsync(p37)
    end

    if v22 then
        v38 = false
        p35.customMatchRemotes:Get("SetBedBreaking"):CallServerAsync(p37)
    end

    if v21 then
        v38 = false
        p35.customMatchRemotes:Get("SetEmotes"):CallServerAsync(p37)
    end

    if v14 then
        v38 = false
        p35.customMatchRemotes:Get("SetPvP"):CallServerAsync(p37)
    end

    if v19 then
        v38 = false
        p35.customMatchRemotes:Get("SetTeamSwitching"):CallServerAsync(p37)
    end

    if v18 then
        v38 = false
        p35.customMatchRemotes:Get("SetTeamOverflow"):CallServerAsync(p37)
    end

    if v17 then
        v38 = false
        p35.customMatchRemotes:Get("SetLockServer"):CallServerAsync(p37)
    end

    if v16 then
        v38 = false
        p35.customMatchRemotes:Get("SetHideNametags"):CallServerAsync(p37)
    end

    if v15 then
        v38 = false
        p35.customMatchRemotes:Get("SetPlacementLimits"):CallServerAsync(p37)
    end

    if not v38 then
        ClientStore:dispatch({
            type = "CustomMatchUpdateGeneralToggle",
            toggle = p36,
            value = p37
        })
    end
end

function self.setKitDisabled(p38, p39, p40) -- line: 342
    -- upvalues: ClientStore (copy)
    p38.customMatchRemotes:Get("SetKitDisabled"):CallServerAsync(p39, p40)
    ClientStore:dispatch({
        type = "CustomMatchUpdateKit",
        kit = p39,
        value = p40
    })
end

function self.setAllKitsDisabled(p41, p42) -- line: 350
    -- upvalues: v1 (copy), ClientStore (copy), BedwarsKit (copy)
    p41.customMatchRemotes:Get("SetAllKitsDisabled"):CallServerAsync(p42)

    local v40 = v1.values(BedwarsKit)
    local t4 = {}

    for i = 1, #v40 do
        local v41 = v40[i]
        local _ = i - 1

        t4[v41] = p42
    end

    ClientStore:dispatch({
        type = "CustomMatchUpdateAllKits",
        disabledKits = t4
    })
end

function self.setItemDisabled(p43, p44, p45) -- line: 370
    -- upvalues: ClientStore (copy)
    p43.customMatchRemotes:Get("SetItemDisabled"):CallServerAsync(p44, p45)
    ClientStore:dispatch({
        type = "CustomMatchUpdateItem",
        item = p44,
        value = p45
    })
end

function self.setAllItemsDisabled(p46, p47) -- line: 378
    -- upvalues: v1 (copy), ClientStore (copy), BedwarsShop (copy)
    p46.customMatchRemotes:Get("SetAllItemsDisabled"):CallServerAsync(p47)

    local v42 = v1.values(BedwarsShop.ShopItems)
    local t5 = {}

    for i = 1, #v42 do
        local v43 = v42[i]
        local _ = i - 1

        t5[v43.itemType] = p47
    end

    ClientStore:dispatch({
        type = "CustomMatchUpdateAllItems",
        disabledItems = t5
    })
end

function self.blacklistPlayer(p48, p49) -- line: 398
    p48.customMatchRemotes:Get("BlacklistPlayer"):CallServerAsync(p49)
end

function self.toggleCohost(p50, p51) -- line: 401
    p50.customMatchRemotes:Get("CohostPlayer"):CallServerAsync(p51)
end

function self.setPlayerTeam(p52, p53, p54) -- line: 404
    p52.customMatchRemotes:Get("SetPlayerTeam"):CallServerAsync(p53, p54)
end

function self.setPlayerMaxHealth(p55, p56, p57) -- line: 407
    p55.customMatchRemotes:Get("SetPlayerMaxHealth"):CallServerAsync(p56, p57)
end

function self.saveMap(p58, p59) -- line: 410
    return p58.customMatchRemotes:Get("SaveMap"):CallServerAsync(p59)
end

function self.getMySavedMaps(p60) -- line: 413
    -- upvalues: RuntimeLib (copy), ClientStore (copy)
    local mapSaves = ClientStore:getState().CustomMatch.mapSaves

    if mapSaves then
        return RuntimeLib.Promise.new(function(p61) -- line: 416
            -- upvalues: mapSaves (copy)
            return p61(mapSaves)
        end)
    end

    local v44 = p60.customMatchRemotes:Get("GetMySavedMaps"):CallServerAsync()

    v44:andThen(function(p62) -- line: 421
        -- upvalues: ClientStore (copy)
        ClientStore:dispatch({
            type = "CustomMatchSetMapSaves",
            mapSaves = p62
        })
    end)

    return v44
end

function self.getMapDisplayInfo(p63, p64) -- line: 430
    return p63.customMatchRemotes:Get("GetMapInfo"):CallServerAsync(p64)
end

function self.deleteMapSave(p65, p66) -- line: 433
    return p65.customMatchRemotes:Get("DeleteSavedMap"):CallServerAsync(p66)
end

function self.updateMapSaveSettings(p67, p68, p69) -- line: 436
    return p67.customMatchRemotes:Get("UpdateSavedMapSettings"):CallServerAsync(p68, p69)
end

function self.autoSplitTeams(p70) -- line: 439
    p70.customMatchRemotes:Get("AutoSplitTeams"):CallServer()
end

KnitClient.CreateController(self.new())

return nil
