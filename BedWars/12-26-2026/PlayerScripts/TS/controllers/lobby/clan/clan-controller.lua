-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager, ColorUtil, UILayers = out.AudioCategory, out.AudioManager, out.ColorUtil, out.UILayers
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local EncodeJSON = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src", "Knit", "Util", "TableUtil").EncodeJSON
local MaxPriorityQueue = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "datastructures", "out").MaxPriorityQueue
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local MarketplaceService, Players = services.MarketplaceService, services.Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local ClanUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-util").ClanUtil
local ClanWarUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-war", "clan-war").ClanWarUtils
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local Gamepass = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "place", "gamepass").Gamepass
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local ClanMenuTab = RuntimeLib.import(script, script.Parent, "ui", "clan-menu", "clan-menu-core").ClanMenuTab
local t1 = {
    success = false,
    errorMessage = "No response from the server. Please try again."
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 35
        return "ClanController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 41
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 45
    -- upvalues: KnitController (copy), default (copy)
    KnitController.constructor(p1)
    p1.Name = "ClanController"
    p1.clansRemotes = default.Client:GetNamespace("Clans")
    p1.distinctAuditLogs = {}
    p1.clanAuditLogs = {}
    p1.clanWarLeaderboardRequestCD = 120
    p1.lastClanWarWeeklyLeaderboardRequest = 0
    p1.clanWarWeeklyLeaderboard = {}
    p1.lastClanWarAllTimeLeaderboardRequest = 0
    p1.clanWarAllTimeLeaderboard = {}
end

function self.KnitStart(p2) -- line: 57
    -- upvalues: Flamework (copy), AudioCategory (copy), AudioManager (copy), ColorUtil (copy), Players (copy), ClientSyncEvents (copy), KnitController (copy), ClientStore (copy), BedwarsAppIds (copy), ClanUtil (copy), ClanWarUtils (copy), BedwarsImageId (copy), default (copy), GameSound (copy), Theme (copy), ClanMenuTab (copy)
    KnitController.KnitStart(p2)
    default.Client:GetNamespace("Clans"):OnEvent("ClanUpdate", function(p3) -- line: 59
        -- upvalues: Flamework (copy), AudioCategory (copy), AudioManager (copy), ClientSyncEvents (copy), ClientStore (copy), BedwarsAppIds (copy), ClanWarUtils (copy), GameSound (copy)
        local v3 = p3.newClan and p3.clanId

        if v3 ~= "" and v3 then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.CLAN_PROFILE, {
                newClan = true,
                ClanId = p3.clanId
            })
            AudioManager:playAudio(GameSound.BEDWARS_UPGRADE_SUCCESS, {
                category = AudioCategory.UI
            })
        end

        ClientStore:dispatch({
            type = "ClanUpdate",
            myClanId = p3.clanId,
            myClan = p3.clanProfile,
            me = p3.me
        })

        local v4 = ClanWarUtils.getActiveClanWarId()
        local clanProfile, v5

        if v4 == "" then
            v5 = true
        elseif v4 then
            clanProfile = p3.clanProfile

            if clanProfile ~= nil then
                clanProfile = clanProfile.clanWar.wars[v4]
            end

            v5 = false
        else
            v5 = true
        end

        if v5 then
            clanProfile = nil
        end

        if clanProfile then
            ClientStore:dispatch({
                type = "ClanSetActiveClanWar",
                activeClanWar = clanProfile
            })
        end

        if p3.clanId == nil then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.CLAN_PROFILE)
        end

        ClientSyncEvents.ClanUpdate:fire(p3)
    end)
    default.Client:GetNamespace("Clans"):OnEvent("ClanInvite", function(p4) -- line: 102
        -- upvalues: Flamework (copy), ColorUtil (copy), ClientStore (copy), BedwarsAppIds (copy), BedwarsImageId (copy), Theme (copy), ClanMenuTab (copy)
        ClientStore:dispatch({
            type = "ClanInviteIncoming",
            clanInvite = p4.clanInvite
        })
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendInfoNotification({
            image = BedwarsImageId.CLAN,
            message = "<b>Clan <font color=\"" .. ColorUtil.richTextColor(Theme.mcAqua) .. "\">[" .. p4.clanInvite.clanTag .. "]</font> has sent you an invite!</b>",
            onClick = function() -- onClick | line: 111
                -- upvalues: Flamework (copy), BedwarsAppIds (copy), ClanMenuTab (copy)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.CLAN_MENU, {
                    tab = ClanMenuTab.INVITES
                })
            end
        })
    end)
    default.Client:GetNamespace("Clans"):OnEvent("ClanInvitesUpdate", function(p5) -- line: 118
        -- upvalues: ClientStore (copy)
        local t5 = {}

        for v6, v7 in p5.clanInvites do
            local _ = v6 - 1

            t5[v7.clanId] = v7
        end

        ClientStore:dispatch({
            type = "ClanSetClanInvites",
            incomingClanInvites = t5
        })
    end)
    default.Client:GetNamespace("Clans"):OnEvent("OpenClanMenu", function(p6) -- line: 134
        -- upvalues: Flamework (copy), BedwarsAppIds (copy)
        if p6.open then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.CLAN_MENU, {})
        else
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.CLAN_MENU)
        end
    end)
    p2.clansRemotes:OnEvent("SetPlayerClanWarMissions", function(p7) -- line: 141
        -- upvalues: ClientStore (copy)
        ClientStore:dispatch({
            type = "LobbySetClanWarMissionsData",
            clanWarMissionsData = p7.clanWarPlayerMissions
        })
    end)
    Players.LocalPlayer:GetAttributeChangedSignal("ClanPassPaid"):Connect(function() -- line: 147
        -- upvalues: Players (copy), ClientStore (copy), ClanUtil (copy)
        ClientStore:dispatch({
            type = "ClanSetClanPassPaid",
            paid = ClanUtil.hasClanPass(Players.LocalPlayer)
        })
    end)
end

self.submitClanCreateForm = RuntimeLib.async(function(p8, p9) -- line: 154
    -- upvalues: RuntimeLib (copy), t1 (copy)
    local v9 = p8.clansRemotes:Get("SubmitClanCreateForm"):CallServerAsync(p9)

    local function v10(p10) -- line: 156
        -- upvalues: t1 (copy)
        return p10 or t1
    end

    return RuntimeLib.await(v9:andThen(v10))
end)

function self.promptClanPassPurchase(_) -- line: 161
    -- upvalues: MarketplaceService (copy), Players (copy), ClanUtil (copy), Gamepass (copy)
    if not ClanUtil.hasClanPass(Players.LocalPlayer) then
        MarketplaceService:PromptGamePassPurchase(Players.LocalPlayer, Gamepass.CLAN_CREATE_PASS)
    end
end

function self.requestClanWarWeeklyLeaderboardAsync(p12) -- line: 167
    -- upvalues: RuntimeLib (copy), default (copy)
    if os.time() - p12.lastClanWarWeeklyLeaderboardRequest > p12.clanWarLeaderboardRequestCD then
        p12.lastClanWarWeeklyLeaderboardRequest = os.time()

        local v11 = default.Client:Get("RequestClanWarWeeklyLeaderboard"):CallServerAsync():andThen(function(p14) -- line: 171
            return p14 or {}
        end)

        v11:andThen(function(p15) -- line: 175
            -- upvalues: p12 (copy)
            p12.clanWarWeeklyLeaderboard = p15
        end)

        return v11
    end

    return RuntimeLib.Promise.new(function(p13) -- line: 181
        -- upvalues: p12 (copy)
        return p13(p12.clanWarWeeklyLeaderboard)
    end)
end

function self.requestClanWarAllTimeLeaderboardAsync(p16) -- line: 186
    -- upvalues: RuntimeLib (copy), default (copy)
    if os.time() - p16.lastClanWarAllTimeLeaderboardRequest > p16.clanWarLeaderboardRequestCD then
        p16.lastClanWarAllTimeLeaderboardRequest = os.time()

        local v12 = default.Client:Get("RequestClanWarAllTimeLeaderboard"):CallServerAsync():andThen(function(p18) -- line: 190
            return p18 or {}
        end)

        v12:andThen(function(p19) -- line: 194
            -- upvalues: p16 (copy)
            p16.clanWarAllTimeLeaderboard = p19
        end)

        return v12
    end

    return RuntimeLib.Promise.new(function(p17) -- line: 200
        -- upvalues: p16 (copy)
        return p17(p16.clanWarAllTimeLeaderboard)
    end)
end

function self.getMyClanProfileData(p20) -- line: 205
    -- upvalues: RuntimeLib (copy), ClientStore (copy), ClanWarUtils (copy)
    local myClan = ClientStore:getState().Clans.myClan

    if myClan then
        return RuntimeLib.Promise.new(function(p21) -- line: 209
            -- upvalues: myClan (copy)
            return p21(myClan)
        end)
    end

    local v13 = p20.clansRemotes:Get("RequestMyClanProfile"):CallServerAsync()

    v13:andThen(function(p22) -- line: 215
        -- upvalues: ClientStore (copy), ClanWarUtils (copy)
        if not p22 then
            return
        end

        ClientStore:dispatch({
            type = "ClanSetMyClanProfile",
            myClanProfile = p22
        })

        local v14 = ClanWarUtils.getActiveClanWarId()
        local v15 = if v14 ~= "" and v14 then p22.clanWar.wars[v14] else nil

        if v15 then
            ClientStore:dispatch({
                type = "ClanSetActiveClanWar",
                activeClanWar = v15
            })
        end
    end)

    return v13
end

function self.fetchClanGuestDisplay(p23, p24) -- line: 235
    local v16 = p23.clansRemotes:Get("FetchClanGuestView"):CallServer(p24)

    if v16 ~= nil then
        v16 = v16.clanProfile
    end

    return v16
end

function self.promoteMember(p25, p26, p27) -- line: 242
    return p25.clansRemotes:Get("PromoteMember"):CallServerAsync(p26, p27)
end

function self.demoteMember(p28, p29, p30) -- line: 245
    return p28.clansRemotes:Get("DemoteMember"):CallServerAsync(p29, p30)
end

function self.kickPlayer(p31, p32, p33) -- line: 248
    return p31.clansRemotes:Get("KickMember"):CallServerAsync(p32, p33):andThen(function(p34) -- line: 250
        return p34 ~= nil and p34
    end)
end

function self.transferLeadership(p35, p36, p37) -- line: 259
    return p35.clansRemotes:Get("TransferLeader"):CallServerAsync(p36.offlinePlayer.userId, p37):andThen(function(p38) -- line: 261
        return p38 ~= nil and p38
    end)
end

self.upgrade = RuntimeLib.async(function(p39, p40, p41) -- line: 270
    -- upvalues: RuntimeLib (copy)
    local v18 = RuntimeLib.await(p39.clansRemotes:Get("Upgrade"):CallServerAsync(p40, p41))

    if v18 == nil then
        v18 = false
    end

    return v18
end)
self.selectClanHqBackgroundMusic = RuntimeLib.async(function(p42, p43, p44) -- line: 277
    -- upvalues: RuntimeLib (copy), t1 (copy)
    return RuntimeLib.await(p42.clansRemotes:Get("SelectClanHqBackgroundMusic"):CallServerAsync(p43, p44)) or t1
end)
self.selectClanHqSkybox = RuntimeLib.async(function(p45, p46, p47) -- line: 280
    -- upvalues: RuntimeLib (copy), t1 (copy)
    return RuntimeLib.await(p45.clansRemotes:Get("SelectClanHqSkybox"):CallServerAsync(p46, p47)) or t1
end)
self.selectClanPodiumBanner = RuntimeLib.async(function(p48, p49, p50) -- line: 283
    -- upvalues: RuntimeLib (copy), t1 (copy)
    return RuntimeLib.await(p48.clansRemotes:Get("SelectClanPodiumBanner"):CallServerAsync(p49, p50)) or t1
end)
self.selectClanChatTagColor = RuntimeLib.async(function(p51, p52, p53) -- line: 286
    -- upvalues: RuntimeLib (copy), t1 (copy)
    return RuntimeLib.await(p51.clansRemotes:Get("SelectClanChatTagColor"):CallServerAsync(p52, p53)) or t1
end)

function self.updateClanInfo(p54, p55, p56) -- line: 289
    -- upvalues: t1 (copy)
    return p54.clansRemotes:Get("UpdateClanInfo"):CallServerAsync(p55, p56):andThen(function(p57) -- line: 291
        -- upvalues: t1 (copy)
        return p57 or t1
    end)
end

function self.updateClanEmblem(p58, p59, p60) -- line: 296
    -- upvalues: t1 (copy)
    return p58.clansRemotes:Get("UpdateClanEmblem"):CallServerAsync(p59, p60):andThen(function(p61) -- line: 298
        -- upvalues: t1 (copy)
        return p61 or t1
    end)
end

function self.deleteClan(p62, p63) -- line: 303
    p62.clansRemotes:Get("DeleteClan"):CallServer(p63)
end

function self.cancelDeleteClan(p64, p65) -- line: 306
    p64.clansRemotes:Get("CancelMarkedDelete"):CallServerAsync(p65)
end

function self.leaveClan(p66) -- line: 309
    -- upvalues: Flamework (copy), AudioCategory (copy), AudioManager (copy), UILayers (copy), ClientSyncEvents (copy), BedwarsAppIds (copy), GameSound (copy), Theme (copy)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.CONFIRMATION_MODAL, {
        Title = "Leave Clan?",
        Body = "Are you sure you want to leave this clan? You can't undo this action.",
        PrimaryBtnProps = {
            Text = "Leave",
            BackgroundColor3 = Theme.backgroundError
        },
        SecondaryBtnProps = {
            Text = "Cancel"
        },
        OnPrimaryBtnClick = function() -- OnPrimaryBtnClick | line: 320
            -- upvalues: p66 (copy), Flamework (copy), AudioCategory (copy), AudioManager (copy), ClientSyncEvents (copy), BedwarsAppIds (copy), GameSound (copy)
            if not p66.clansRemotes:Get("LeaveClan"):CallServer() then
                AudioManager:playAudio(GameSound.ERROR_NOTIFICATION)

                return
            end

            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.CLAN_PROFILE)
            AudioManager:playAudio(GameSound.ARMOR_UNEQUIP, {
                category = AudioCategory.COSMETICS
            })
            ClientSyncEvents.ClanLeave:fire()
        end,
        OnSecondaryBtnClick = function() -- OnSecondaryBtnClick | line: 332
            -- upvalues: Flamework (copy), UILayers (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeLayer(UILayers.OVERLAY)
        end
    })
end

function self.invitePlayerToClan(p67, p68, p69) -- line: 337
    -- upvalues: t1 (copy)
    return p67.clansRemotes:Get("InvitePlayerToClan"):CallServer(p68.userId, p69) or t1
end

function self.clanInviteDecision(p70, p71, p72) -- line: 340
    -- upvalues: Flamework (copy), ClientStore (copy), BedwarsAppIds (copy)
    p70.clansRemotes:Get("ClanInviteDecision"):CallServerAsync(p71, p72):andThen(function(p73) -- line: 342
        -- upvalues: Flamework (copy), BedwarsAppIds (copy)
        local v24 = (if p73 == nil then p73 else p73.joinedClan) and p73.clanId

        if v24 ~= "" and v24 and not Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):isAppOpen(BedwarsAppIds.CLAN_PROFILE) then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.CLAN_PROFILE, {
                ClanId = p73.clanId
            })
        end
    end):catch(function(p74) -- line: 360
        return print("[ClanInviteDecision Error]", p74)
    end)
    ClientStore:dispatch({
        type = "ClanInviteDelete",
        clanId = p71
    })
end

function self.kitShopPurchase(p75, p76) -- line: 368
    -- upvalues: AudioCategory (copy), AudioManager (copy), GameSound (copy)
    local v25 = p75.clansRemotes:Get("KitShopPurchase"):CallServerAsync(p76):andThen(function(p77) -- line: 370
        return p77 ~= nil and p77
    end)

    v25:andThen(function(p78) -- line: 378
        -- upvalues: AudioCategory (copy), AudioManager (copy), GameSound (copy)
        if p78 then
            AudioManager:playAudio(GameSound.BEDWARS_UPGRADE_SUCCESS, {
                category = AudioCategory.UI
            })
        end
    end)

    return v25
end

function self.requestToJoinClan(p79, p80) -- line: 388
    return p79.clansRemotes:Get("RequestToJoinClan"):CallServerAsync(p80)
end

function self.loadAuditLogs(p81, p82) -- line: 391
    -- upvalues: EncodeJSON (copy), MaxPriorityQueue (copy)
    return p81.clansRemotes:Get("ClanLoadAuditLogs"):CallServerAsync(p82):andThen(function(p83) -- line: 392
        -- upvalues: p81 (copy), p82 (copy), EncodeJSON (copy), MaxPriorityQueue (copy)
        local v26 = p81.distinctAuditLogs[p82]

        if v26 == nil then
            v26 = {}
        end

        local v27 = p81.clanAuditLogs[p82]

        if v27 == nil then
            v27 = MaxPriorityQueue.new()
        end

        if p83 ~= nil then
            local v28 = v26
            local v29 = v27

            local function v30(p84) -- line: 409
                -- upvalues: v28 (copy), v29 (copy), EncodeJSON (copy)
                local v31 = EncodeJSON({
                    timestamp = p84.timestamp,
                    data = p84.data
                })

                if v28[v31] ~= nil then
                    return
                end

                local v32 = DateTime.fromIsoDate(p84.timestamp)

                if v32 ~= nil then
                    v32 = v32.UnixTimestamp
                end

                if v32 == nil then
                    v32 = 0
                end

                v29:InsertWithPriority(p84, v32)
                v28[v31] = true
            end

            for v33, v34 in p83 do
                v30(v34, v33 - 1, p83)
            end
        end

        p81.clanAuditLogs[p82] = v27
        p81.distinctAuditLogs[p82] = v26

        return v27
    end)
end

KnitClient.CreateController(self.new())

return nil
