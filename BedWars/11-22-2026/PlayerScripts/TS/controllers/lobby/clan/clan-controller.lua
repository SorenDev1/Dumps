-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, ColorUtil, AudioManager, UILayers = out.AudioCategory, out.ColorUtil, out.AudioManager, out.UILayers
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
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 31
        return "ClanController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 37
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 41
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

function self.KnitStart(p2) -- line: 53
    -- upvalues: Flamework (copy), AudioCategory (copy), ColorUtil (copy), AudioManager (copy), Players (copy), ClientSyncEvents (copy), KnitController (copy), ClientStore (copy), BedwarsAppIds (copy), ClanUtil (copy), ClanWarUtils (copy), BedwarsImageId (copy), default (copy), GameSound (copy), Theme (copy), ClanMenuTab (copy)
    KnitController.KnitStart(p2)
    default.Client:GetNamespace("Clans"):OnEvent("ClanUpdate", function(p3) -- line: 55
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
    default.Client:GetNamespace("Clans"):OnEvent("ClanInvite", function(p4) -- line: 98
        -- upvalues: Flamework (copy), ColorUtil (copy), ClientStore (copy), BedwarsAppIds (copy), BedwarsImageId (copy), Theme (copy), ClanMenuTab (copy)
        ClientStore:dispatch({
            type = "ClanInviteIncoming",
            clanInvite = p4.clanInvite
        })
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendInfoNotification({
            image = BedwarsImageId.CLAN,
            message = "<b>Clan <font color=\"" .. ColorUtil.richTextColor(Theme.mcAqua) .. "\">[" .. p4.clanInvite.clanTag .. "]</font> has sent you an invite!</b>",
            onClick = function() -- onClick | line: 107
                -- upvalues: Flamework (copy), BedwarsAppIds (copy), ClanMenuTab (copy)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.CLAN_MENU, {
                    tab = ClanMenuTab.INVITES
                })
            end
        })
    end)
    default.Client:GetNamespace("Clans"):OnEvent("ClanInvitesUpdate", function(p5) -- line: 114
        -- upvalues: ClientStore (copy)
        local t4 = {}

        for v6, v7 in p5.clanInvites do
            local _ = v6 - 1

            t4[v7.clanId] = v7
        end

        ClientStore:dispatch({
            type = "ClanSetClanInvites",
            incomingClanInvites = t4
        })
    end)
    default.Client:GetNamespace("Clans"):OnEvent("OpenClanMenu", function(p6) -- line: 130
        -- upvalues: Flamework (copy), BedwarsAppIds (copy)
        if p6.open then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.CLAN_MENU, {})
        else
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.CLAN_MENU)
        end
    end)
    p2.clansRemotes:OnEvent("SetPlayerClanWarMissions", function(p7) -- line: 137
        -- upvalues: ClientStore (copy)
        ClientStore:dispatch({
            type = "LobbySetClanWarMissionsData",
            clanWarMissionsData = p7.clanWarPlayerMissions
        })
    end)
    Players.LocalPlayer:GetAttributeChangedSignal("ClanPassPaid"):Connect(function() -- line: 143
        -- upvalues: Players (copy), ClientStore (copy), ClanUtil (copy)
        ClientStore:dispatch({
            type = "ClanSetClanPassPaid",
            paid = ClanUtil.hasClanPass(Players.LocalPlayer)
        })
    end)
end

self.submitClanCreateForm = RuntimeLib.async(function(p8, p9) -- line: 150
    -- upvalues: RuntimeLib (copy)
    local v9 = p8.clansRemotes:Get("SubmitClanCreateForm"):CallServerAsync(p9)

    local function v10(p10) -- line: 152
        return p10
    end

    return RuntimeLib.await(v9:andThen(v10))
end)

function self.promptClanPassPurchase(_) -- line: 157
    -- upvalues: MarketplaceService (copy), Players (copy), ClanUtil (copy), Gamepass (copy)
    if not ClanUtil.hasClanPass(Players.LocalPlayer) then
        MarketplaceService:PromptGamePassPurchase(Players.LocalPlayer, Gamepass.CLAN_CREATE_PASS)
    end
end

function self.requestClanWarWeeklyLeaderboardAsync(p12) -- line: 163
    -- upvalues: RuntimeLib (copy), default (copy)
    if os.time() - p12.lastClanWarWeeklyLeaderboardRequest > p12.clanWarLeaderboardRequestCD then
        p12.lastClanWarWeeklyLeaderboardRequest = os.time()

        local v11 = default.Client:Get("RequestClanWarWeeklyLeaderboard"):CallServerAsync()

        v11:andThen(function(p14) -- line: 167
            -- upvalues: p12 (copy)
            p12.clanWarWeeklyLeaderboard = p14
        end)

        return v11
    end

    return RuntimeLib.Promise.new(function(p13) -- line: 173
        -- upvalues: p12 (copy)
        return p13(p12.clanWarWeeklyLeaderboard)
    end)
end

function self.requestClanWarAllTimeLeaderboardAsync(p15) -- line: 178
    -- upvalues: RuntimeLib (copy), default (copy)
    if os.time() - p15.lastClanWarAllTimeLeaderboardRequest > p15.clanWarLeaderboardRequestCD then
        p15.lastClanWarAllTimeLeaderboardRequest = os.time()

        local v12 = default.Client:Get("RequestClanWarAllTimeLeaderboard"):CallServerAsync()

        v12:andThen(function(p17) -- line: 182
            -- upvalues: p15 (copy)
            p15.clanWarAllTimeLeaderboard = p17
        end)

        return v12
    end

    return RuntimeLib.Promise.new(function(p16) -- line: 188
        -- upvalues: p15 (copy)
        return p16(p15.clanWarAllTimeLeaderboard)
    end)
end

function self.getMyClanProfileData(p18) -- line: 193
    -- upvalues: RuntimeLib (copy), ClientStore (copy), ClanWarUtils (copy)
    local myClan = ClientStore:getState().Clans.myClan

    if myClan then
        return RuntimeLib.Promise.new(function(p19) -- line: 197
            -- upvalues: myClan (copy)
            return p19(myClan)
        end)
    end

    local v13 = p18.clansRemotes:Get("RequestMyClanProfile"):CallServerAsync()

    v13:andThen(function(p20) -- line: 203
        -- upvalues: ClientStore (copy), ClanWarUtils (copy)
        if not p20 then
            return
        end

        ClientStore:dispatch({
            type = "ClanSetMyClanProfile",
            myClanProfile = p20
        })

        local v14 = ClanWarUtils.getActiveClanWarId()
        local v15 = if v14 ~= "" and v14 then p20.clanWar.wars[v14] else nil

        if v15 then
            ClientStore:dispatch({
                type = "ClanSetActiveClanWar",
                activeClanWar = v15
            })
        end
    end)

    return v13
end

function self.fetchClanGuestDisplay(p21, p22) -- line: 223
    local v16 = p21.clansRemotes:Get("FetchClanGuestView"):CallServer(p22)

    if v16 ~= nil then
        v16 = v16.clanProfile
    end

    return v16
end

function self.promoteMember(p23, p24, p25) -- line: 230
    return p23.clansRemotes:Get("PromoteMember"):CallServerAsync(p24, p25)
end

function self.demoteMember(p26, p27, p28) -- line: 233
    return p26.clansRemotes:Get("DemoteMember"):CallServerAsync(p27, p28)
end

function self.kickPlayer(p29, p30, p31) -- line: 236
    return p29.clansRemotes:Get("KickMember"):CallServerAsync(p30, p31)
end

function self.transferLeadership(p32, p33, p34) -- line: 239
    return p32.clansRemotes:Get("TransferLeader"):CallServerAsync(p33, p34)
end

self.upgrade = RuntimeLib.async(function(p35, p36, p37) -- line: 242
    return p35.clansRemotes:Get("Upgrade"):CallServerAsync(p36, p37)
end)
self.selectClanHqBackgroundMusic = RuntimeLib.async(function(p38, p39, p40) -- line: 245
    -- upvalues: RuntimeLib (copy)
    return RuntimeLib.await(p38.clansRemotes:Get("SelectClanHqBackgroundMusic"):CallServerAsync(p39, p40))
end)
self.selectClanHqSkybox = RuntimeLib.async(function(p41, p42, p43) -- line: 248
    -- upvalues: RuntimeLib (copy)
    return RuntimeLib.await(p41.clansRemotes:Get("SelectClanHqSkybox"):CallServerAsync(p42, p43))
end)
self.selectClanPodiumBanner = RuntimeLib.async(function(p44, p45, p46) -- line: 251
    -- upvalues: RuntimeLib (copy)
    return RuntimeLib.await(p44.clansRemotes:Get("SelectClanPodiumBanner"):CallServerAsync(p45, p46))
end)
self.selectClanChatTagColor = RuntimeLib.async(function(p47, p48, p49) -- line: 254
    -- upvalues: RuntimeLib (copy)
    return RuntimeLib.await(p47.clansRemotes:Get("SelectClanChatTagColor"):CallServerAsync(p48, p49))
end)

function self.updateClanInfo(p50, p51, p52) -- line: 257
    return p50.clansRemotes:Get("UpdateClanInfo"):CallServerAsync(p51, p52)
end

function self.updateClanEmblem(p53, p54, p55) -- line: 260
    return p53.clansRemotes:Get("UpdateClanEmblem"):CallServerAsync(p54, p55)
end

function self.deleteClan(p56, p57) -- line: 263
    p56.clansRemotes:Get("DeleteClan"):CallServer(p57)
end

function self.cancelDeleteClan(p58, p59) -- line: 266
    p58.clansRemotes:Get("CancelMarkedDelete"):CallServerAsync(p59)
end

function self.leaveClan(p60) -- line: 269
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
        OnPrimaryBtnClick = function() -- OnPrimaryBtnClick | line: 280
            -- upvalues: p60 (copy), Flamework (copy), AudioCategory (copy), AudioManager (copy), ClientSyncEvents (copy), BedwarsAppIds (copy), GameSound (copy)
            if not p60.clansRemotes:Get("LeaveClan"):CallServer() then
                AudioManager:playAudio(GameSound.ERROR_NOTIFICATION)

                return
            end

            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.CLAN_PROFILE)
            AudioManager:playAudio(GameSound.ARMOR_UNEQUIP, {
                category = AudioCategory.COSMETICS
            })
            ClientSyncEvents.ClanLeave:fire()
        end,
        OnSecondaryBtnClick = function() -- OnSecondaryBtnClick | line: 292
            -- upvalues: Flamework (copy), UILayers (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeLayer(UILayers.OVERLAY)
        end
    })
end

function self.invitePlayerToClan(p61, p62, p63) -- line: 297
    return p61.clansRemotes:Get("InvitePlayerToClan"):CallServer(p62, p63)
end

function self.clanInviteDecision(p64, p65, p66) -- line: 300
    -- upvalues: Flamework (copy), ClientStore (copy), BedwarsAppIds (copy)
    p64.clansRemotes:Get("ClanInviteDecision"):CallServerAsync(p65, p66):andThen(function(p67) -- line: 302
        -- upvalues: Flamework (copy), BedwarsAppIds (copy)
        local v23 = p67.joinedClan and p67.clanId

        if v23 ~= "" and v23 and not Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):isAppOpen(BedwarsAppIds.CLAN_PROFILE) then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.CLAN_PROFILE, {
                ClanId = p67.clanId
            })
        end
    end):catch(function(p68) -- line: 313
        return print("[ClanInviteDecision Error]", p68)
    end)
    ClientStore:dispatch({
        type = "ClanInviteDelete",
        clanId = p65
    })
end

function self.kitShopPurchase(p69, p70) -- line: 321
    -- upvalues: AudioCategory (copy), AudioManager (copy), GameSound (copy)
    local v24 = p69.clansRemotes:Get("KitShopPurchase"):CallServerAsync(p70)

    v24:andThen(function(p71) -- line: 323
        -- upvalues: AudioCategory (copy), AudioManager (copy), GameSound (copy)
        if p71 then
            AudioManager:playAudio(GameSound.BEDWARS_UPGRADE_SUCCESS, {
                category = AudioCategory.UI
            })
        end
    end)

    return v24
end

function self.requestToJoinClan(p72, p73) -- line: 333
    return p72.clansRemotes:Get("RequestToJoinClan"):CallServerAsync(p73)
end

function self.loadAuditLogs(p74, p75) -- line: 336
    -- upvalues: EncodeJSON (copy), MaxPriorityQueue (copy)
    return p74.clansRemotes:Get("ClanLoadAuditLogs"):CallServerAsync(p75):andThen(function(p76) -- line: 337
        -- upvalues: p74 (copy), p75 (copy), EncodeJSON (copy), MaxPriorityQueue (copy)
        local v25 = p74.distinctAuditLogs[p75]

        if v25 == nil then
            v25 = {}
        end

        local v26 = p74.clanAuditLogs[p75]

        if v26 == nil then
            v26 = MaxPriorityQueue.new()
        end

        local function v27(p77) -- line: 353
            -- upvalues: v25 (ref), v26 (ref), EncodeJSON (copy)
            local v28 = EncodeJSON({
                timestamp = p77.timestamp,
                data = p77.data
            })

            if v25[v28] ~= nil then
                return
            end

            local v29 = DateTime.fromIsoDate(p77.timestamp)

            if v29 ~= nil then
                v29 = v29.UnixTimestamp
            end

            if v29 == nil then
                v29 = 0
            end

            v26:InsertWithPriority(p77, v29)
            v25[v28] = true
        end

        for v30, v31 in p76 do
            v27(v31, v30 - 1, p76)
        end

        p74.clanAuditLogs[p75] = v26
        p74.distinctAuditLogs[p75] = v25

        return v26
    end)
end

KnitClient.CreateController(self.new())

return nil
