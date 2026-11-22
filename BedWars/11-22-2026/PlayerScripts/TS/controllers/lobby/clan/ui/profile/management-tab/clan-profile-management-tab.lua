-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AutoCanvasScrollingFrame, ButtonComponent, ColorUtil = out.AudioCategory, out.AutoCanvasScrollingFrame, out.ButtonComponent, out.ColorUtil
local Countdown, DividerComponent, Empty, AudioManager = out.Countdown, out.DividerComponent, out.Empty, out.AudioManager
local StringUtil, UILayers = out.StringUtil, out.UILayers
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local HostPanelSetting = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "global", "creative", "custom-match", "host-panel", "components", "host-panel-setting").HostPanelSetting
local HostPanelTextBox = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "global", "creative", "custom-match", "host-panel", "components", "host-panel-textbox").HostPanelTextBox
local TextBoxCharacterCounter = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "global", "gift", "ui", "gifting", "gifting-form", "text-box-character-counter").TextBoxCharacterCounter
local ToggleButton = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "settings", "button-group", "toggle-button").ToggleButton
local ToggleButtonGroup = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "settings", "button-group", "toggle-button-group").ToggleButtonGroup
local SettingRow = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "settings", "setting-row").SettingRow
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-border-meta")
local ClanBorderMeta, ClanBorderType = v2.ClanBorderMeta, v2.ClanBorderType
local v3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-chat-tag-color")
local ChatTagColorDefinition, ClanChatTagColorOptions = v3.ChatTagColorDefinition, v3.ClanChatTagColorOptions
local ClanMemberRank = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-member").ClanMemberRank
local ClanPrivacySetting = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-privacy-setting").ClanPrivacySetting
local ClanUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-util").ClanUtil
local getClanHqBackgroundMusicMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "hq", "clan-hq-background-music-meta").getClanHqBackgroundMusicMeta
local getClanHqSkyboxMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "hq", "clan-hq-skybox-meta").getClanHqSkyboxMeta
local v4 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "hq", "clan-hq-types")
local ClanHqBackgroundMusicType, ClanHqSkyboxType = v4.ClanHqBackgroundMusicType, v4.ClanHqSkyboxType
local getClanPodiumBannerMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "lobby", "clan-podium-banner-meta").getClanPodiumBannerMeta
local ClanPodiumBannerType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "lobby", "clan-podium-banner-types").ClanPodiumBannerType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local ClanProfilePageLayout = RuntimeLib.import(script, script.Parent.Parent, "clan-profile-page-layout").ClanProfilePageLayout
local ClanHqSelectorType = RuntimeLib.import(script, script.Parent, "clan-hq", "clan-hq-selector-type").ClanHqSelectorType
local ClanLobbySelectorType = RuntimeLib.import(script, script.Parent, "clan-lobby", "clan-lobby-selector-type").ClanLobbySelectorType
local ClanManagementEmblemUpload = RuntimeLib.import(script, script.Parent, "clan-management-emblem-upload").ClanManagementEmblemUpload
local t1 = {
    "Member",
    "Officer",
    "Admin",
    "Leader"
}
local t2 = {
    [ClanMemberRank.MEMBER] = "Member",
    [ClanMemberRank.OFFICER] = "Officer",
    [ClanMemberRank.ADMIN] = "Admin",
    [ClanMemberRank.LEADER] = "Leader"
}
local t3 = {
    Member = ClanMemberRank.MEMBER,
    Officer = ClanMemberRank.OFFICER,
    Admin = ClanMemberRank.ADMIN,
    Leader = ClanMemberRank.LEADER
}

local function v5(p1, p2) -- line: 63
    -- upvalues: Flamework (copy), AudioCategory (copy), AutoCanvasScrollingFrame (copy), ButtonComponent (copy), ColorUtil (copy), Countdown (copy), DividerComponent (copy), Empty (copy), AudioManager (copy), StringUtil (copy), UILayers (copy), KnitClient (copy), v1 (copy), src (copy), HostPanelSetting (copy), HostPanelTextBox (copy), TextBoxCharacterCounter (copy), ToggleButton (copy), ToggleButtonGroup (copy), SettingRow (copy), BedwarsAppIds (copy), ClanBorderMeta (copy), ClanBorderType (copy), ChatTagColorDefinition (copy), ClanChatTagColorOptions (copy), ClanMemberRank (copy), ClanPrivacySetting (copy), ClanUtil (copy), getClanHqBackgroundMusicMeta (copy), getClanHqSkyboxMeta (copy), ClanHqBackgroundMusicType (copy), ClanHqSkyboxType (copy), getClanPodiumBannerMeta (copy), ClanPodiumBannerType (copy), default (copy), GameSound (copy), Theme (copy), PlaceUtil (copy), ClanProfilePageLayout (copy), ClanHqSelectorType (copy), ClanLobbySelectorType (copy), ClanManagementEmblemUpload (copy), t1 (copy), t2 (copy), t3 (copy)
    local v6 = p2.useState
    local v7 = src.createRef()
    local v8 = src.createRef()
    local v9 = p1.Clan.selectedBorder

    if v9 == nil then
        v9 = ClanBorderType.NONE
    end

    local v10, v11 = v6(v9)
    local v12 = {}
    local v13 = p1.store.Clans.myClan

    if type(v13) == "table" then
        for v14, v15 in v13 do
            v12[v14] = v15
        end
    end

    local v16, v17 = v6(v12)
    local v18, v19 = v6(false)
    local v20, v21 = v6("")

    v13 = function() -- line: 82
        -- upvalues: p1 (copy), v16 (copy), v19 (copy), v21 (copy), AudioCategory (copy), AudioManager (copy), KnitClient (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.UI_CLICK)

        local myClanId = p1.store.Clans.myClanId
        local name, myClan, v22

        if myClanId == "" then
            v22 = true
        elseif myClanId then
            name = v16.name
            myClan = p1.store.Clans.myClan

            if myClan ~= nil then
                myClan = myClan.name
            end

            v22 = false
        else
            v22 = true
        end

        if v22 then
            return nil
        end

        local t4

        if name ~= myClan then
            t4 = {}

            if type(nil) == "table" then
                for v23, v24 in nil do
                    t4[v23] = v24
                end
            end

            t4.name = v16.name
        end

        local tag = v16.tag
        local tag2, myClan2
        local v25 = tag

        if tag == "" then
        elseif tag then
            tag2 = v16.tag
            myClan2 = p1.store.Clans.myClan

            if myClan2 ~= nil then
                myClan2 = myClan2.tag
            end

            v25 = tag2 ~= myClan2
        end

        if v25 ~= "" and v25 then
            if #v16.tag < 2 then
                v21("Your clan tag must be at least 2 characters.")

                return nil
            end

            local t5 = {}

            if type(t4) == "table" then
                for v26, v27 in t4 do
                    t5[v26] = v27
                end
            end

            t4 = t5
            t5.tag = v16.tag
        end

        local introduction = v16.introduction
        local myClan3 = p1.store.Clans.myClan

        if myClan3 ~= nil then
            myClan3 = myClan3.introduction
        end

        if introduction ~= myClan3 then
            local t6 = {}

            if type(t4) == "table" then
                for v28, v29 in t4 do
                    t6[v28] = v29
                end
            end

            t4 = t6
            t6.introduction = v16.introduction
        end

        local announcement = v16.announcement
        local myClan4 = p1.store.Clans.myClan

        if myClan4 ~= nil then
            myClan4 = myClan4.announcement
        end

        if announcement ~= myClan4 then
            local t7 = {}

            if type(t4) == "table" then
                for v30, v31 in t4 do
                    t7[v30] = v31
                end
            end

            t4 = t7
            t7.announcement = v16.announcement
        end

        local privacySetting = v16.privacySetting
        local myClan5 = p1.store.Clans.myClan

        if myClan5 ~= nil then
            myClan5 = myClan5.privacySetting
        end

        if privacySetting ~= myClan5 then
            local t8 = {}

            if type(t4) == "table" then
                for v32, v33 in t4 do
                    t8[v32] = v33
                end
            end

            t4 = t8
            t8.privacySetting = v16.privacySetting
        end

        local minClanWarLeaderRankSetting = v16.minClanWarLeaderRankSetting
        local myClan6 = p1.store.Clans.myClan

        if myClan6 ~= nil then
            myClan6 = myClan6.minClanWarLeaderRankSetting
        end

        if minClanWarLeaderRankSetting ~= myClan6 then
            local t9 = {}

            if type(t4) == "table" then
                for v34, v35 in t4 do
                    t9[v34] = v35
                end
            end

            t4 = t9
            t9.minClanWarLeaderRankSetting = v16.minClanWarLeaderRankSetting
        end

        if not t4 then
            return
        end

        v21("")
        v19(true)
        KnitClient.Controllers.ClanController:updateClanInfo(t4, p1.store.Clans.myClanId):andThen(function(p3) -- line: 191
            -- upvalues: v19 (copy), v21 (copy), AudioCategory (copy), AudioManager (copy), GameSound (copy)
            v19(false)

            if p3.success then
                AudioManager:playAudio(GameSound.ARMOR_EQUIP, {
                    category = AudioCategory.UI
                })
            else
                local errorMessage = p3.errorMessage

                if errorMessage ~= "" and errorMessage then
                    v21(p3.errorMessage)
                end
            end
        end)
    end

    v12 = function() -- line: 207
        -- upvalues: p1 (copy), Flamework (copy), AudioManager (copy), StringUtil (copy), UILayers (copy), KnitClient (copy), BedwarsAppIds (copy), ClanUtil (copy), GameSound (copy), Theme (copy), PlaceUtil (copy)
        AudioManager:playAudio(GameSound.UI_CLICK)

        local myClanId = p1.store.Clans.myClanId
        local fromNow, v36, t10, v37, v38

        if myClanId == "" then
            v38 = true
        elseif myClanId then
            fromNow = StringUtil.fromNow
            v36 = os.time() + ClanUtil.CLAN_MARKED_DELETE_GRACE_PERIOD
            t10 = {
                weeks = false,
                seperator = ""
            }
            v37 = not not PlaceUtil.isDevTesting()
            v38 = false
        else
            v38 = true
        end

        if v38 then
            return nil
        end

        t10.seconds = v37

        local v39 = fromNow(v36, t10)
        local v40 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController")
        local CONFIRMATION_MODAL = BedwarsAppIds.CONFIRMATION_MODAL
        local t11 = {
            Title = "Delete Clan?"
        }
        local myClan = p1.store.Clans.myClan

        if myClan ~= nil then
            myClan = myClan.tag
        end

        t11.Body = "Are you sure you want to delete the <font transparency=\"0\"><b>[" .. tostring(myClan) .. "]</b></font> clan?\n\t\t\t This clan will be marked for deletion and deleted after a grace period of " .. v39 .. ".\n\t\t\t You'll be able to cancel anytime before the grace period."
        t11.PrimaryBtnProps = {
            Text = "Delete",
            BackgroundColor3 = Theme.backgroundError
        }
        t11.SecondaryBtnProps = {
            Text = "Cancel"
        }

        t11.OnPrimaryBtnClick = function(_) -- line: 238
            -- upvalues: p1 (copy), KnitClient (copy)
            local myClanId = p1.store.Clans.myClanId

            if myClanId == "" or not myClanId then
                return nil
            end

            KnitClient.Controllers.ClanController:deleteClan(p1.store.Clans.myClanId)
        end

        t11.OnSecondaryBtnClick = function() -- line: 245
            -- upvalues: Flamework (copy), UILayers (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeLayer(UILayers.OVERLAY)
        end

        v40:openApp(CONFIRMATION_MODAL, t11)
    end

    v6 = function() -- line: 250
        -- upvalues: p1 (copy), Flamework (copy), AudioManager (copy), UILayers (copy), KnitClient (copy), BedwarsAppIds (copy), GameSound (copy), Theme (copy)
        AudioManager:playAudio(GameSound.UI_CLICK)

        local myClanId = p1.store.Clans.myClanId
        local v41, CONFIRMATION_MODAL, t12, myClan, v42

        if myClanId == "" then
            v42 = true
        elseif myClanId then
            v41 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController")
            CONFIRMATION_MODAL = BedwarsAppIds.CONFIRMATION_MODAL
            t12 = {
                Title = "Cancel Delete Clan?"
            }
            myClan = p1.store.Clans.myClan

            if myClan ~= nil then
                myClan = myClan.tag
            end

            v42 = false
        else
            v42 = true
        end

        if v42 then
            return nil
        end

        t12.Body = "Are you sure you want to cancel an in-progress delete for the <font transparency=\"0\"><b>[" .. tostring(myClan) .. "]</b></font> clan? You can't undo this action."
        t12.PrimaryBtnProps = {
            Text = "Cancel Delete",
            BackgroundColor3 = Theme.backgroundSuccess
        }
        t12.SecondaryBtnProps = {
            Text = "Close"
        }

        t12.OnPrimaryBtnClick = function(_) -- line: 274
            -- upvalues: p1 (copy), KnitClient (copy)
            local myClanId = p1.store.Clans.myClanId

            if myClanId == "" or not myClanId then
                return nil
            end

            KnitClient.Controllers.ClanController:cancelDeleteClan(p1.store.Clans.myClanId)
        end

        t12.OnSecondaryBtnClick = function() -- line: 281
            -- upvalues: Flamework (copy), UILayers (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeLayer(UILayers.OVERLAY)
        end

        v41:openApp(CONFIRMATION_MODAL, t12)
    end

    local function v43(p6) -- line: 286
        -- upvalues: p1 (copy), v11 (copy), Flamework (copy), default (copy)
        default.Client:GetNamespace("Clans"):Get("SelectClanBorder"):CallServerAsync(p1.Clan.id, p6):andThen(function(p7) -- line: 287
            -- upvalues: p6 (copy), v11 (copy), Flamework (copy)
            if p7.success then
                v11(p6)
            else
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                    message = p7.errorMessage
                })
            end
        end)
    end

    local v44 = p1.store.Clans.myClanMember

    if v44 then
        local myClanMember = p1.store.Clans.myClanMember

        if myClanMember ~= nil then
            myClanMember = myClanMember.rank
        end

        v44 = ClanMemberRank.LEADER <= myClanMember
    end

    v44 = {
        Title = "MANAGEMENT"
    }

    local t13 = {}
    local v45 = #t13
    local v46 = p1.store.Clans.myClanId ~= nil
    local t14, v47, v48

    if v46 then
        t14 = {
            ClanId = p1.store.Clans.myClanId
        }
        v47 = p1.store.Clans.myClan

        if v47 ~= nil then
            v47 = v47.image
        end

        t14.CurrentEmblem = v47
        v48 = src.createElement(ClanManagementEmblemUpload, t14)
    else
        v48 = v46
    end

    t14 = {
        AdditionalSpace = 60,
        ScrollingFrameProps = {
            LayoutOrder = 2
        }
    }
    v47 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 10)
        }),
        src.createElement("UIPadding", {
            PaddingRight = UDim.new(0.05, 0)
        })
    }

    local v49 = #v47

    if v48 then
        v47[v49 + 1] = v48
    end

    v49 = #v47
    v47[v49 + 1] = src.createElement(DividerComponent, {
        Direction = "X",
        LayoutOrder = 1.5,
        BarColor = {
            Transparency = 0.8
        }
    })
    v47[v49 + 2] = src.createElement(HostPanelSetting, {
        Name = "Clan Name",
        LayoutOrder = 2,
        Hint = "(Max " .. tostring(ClanUtil.CLAN_NAME_CHAR_LIMIT) .. " Characters)"
    }, {
        src.createElement(HostPanelTextBox, {
            PlaceholderText = "Your clan name",
            MaxCharacters = ClanUtil.CLAN_NAME_CHAR_LIMIT,
            Text = v16.name,
            OnFocusLost = function(p8) -- OnFocusLost | line: 360
                -- upvalues: v16 (copy), v17 (copy)
                local t15 = {}

                for v53, v54 in v16 do
                    t15[v53] = v54
                end

                t15.name = p8
                v17(t15)
            end
        })
    })

    local v50 = v49 + 3
    local createElement = src.createElement
    local v51 = {
        Name = "Clan Tag",
        LayoutOrder = 3
    }

    v51.Hint = "(" .. tostring(ClanUtil.CLAN_TAG_MIN_CHAR_LIMIT) .. "-" .. tostring(ClanUtil.CLAN_TAG_MAX_CHAR_LIMIT) .. " Characters)"

    local createElement2 = src.createElement
    local v52 = {
        PlaceholderText = "Your clan tag",
        MaxCharacters = ClanUtil.CLAN_TAG_MAX_CHAR_LIMIT,
        Text = v16.tag
    }

    function v52.OnFocusLost(p9) -- line: 379
        -- upvalues: v16 (copy), v17 (copy)
        local t16 = {}

        for v55, v56 in v16 do
            t16[v55] = v56
        end

        t16.tag = p9
        v17(t16)
    end

    v47[v50] = createElement(HostPanelSetting, v51, { createElement2(HostPanelTextBox, v52) })
    v50 = src.createElement

    local v57 = {
        LayoutOrder = 4,
        Size = UDim2.new(1, 0, 0, 100)
    }
    local v58 = src.createElement("UIListLayout", {
        FillDirection = "Vertical",
        SortOrder = "LayoutOrder",
        Padding = UDim.new(0.1, 0)
    })

    createElement2 = src.createElement
    v52 = {
        Size = UDim2.new(1, 0, 0.9, -14),
        MaxCharacters = ClanUtil.CLAN_INTRO_CHAR_LIMIT,
        Text = v16.introduction,
        PlaceholderText = "Please enter an introduction for non-clan-members viewing your clan.",
        Label = "Clan Introduction"
    }

    function v52.OnFocusLost(p10) -- line: 404
        -- upvalues: v16 (copy), v17 (copy)
        local t17 = {}

        for v59, v60 in v16 do
            t17[v59] = v60
        end

        t17.introduction = p10
        v17(t17)
    end

    v52.Font = "Roboto"
    v52.TextXAlignment = "Left"
    v52.TextYAlignment = "Top"
    v52.MultiLine = true
    v52[src.Ref] = v7
    v52.LayoutOrder = 1
    v47.ClanIntroductionWrapper = v50(Empty, v57, {
        v58,
        createElement2(HostPanelTextBox, v52, {
            uipadding = src.createElement("UIPadding", {
                PaddingTop = UDim.new(0, 10),
                PaddingBottom = UDim.new(0, 10),
                PaddingLeft = UDim.new(0, 10),
                PaddingRight = UDim.new(0, 10)
            }),
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 6)
            })
        }),
        src.createElement(TextBoxCharacterCounter, {
            AutomaticSize = "Y",
            SizeConstraint = "RelativeXX",
            TextSize = 12,
            LayoutOrder = 2,
            Size = UDim2.new(1, 0, 0, 14),
            TextXAlignment = Enum.TextXAlignment.Right,
            TextBox = v7,
            MaxCharCount = ClanUtil.CLAN_INTRO_CHAR_LIMIT
        })
    })
    v50 = src.createElement
    v57 = {
        LayoutOrder = 5,
        Size = UDim2.new(1, 0, 0, 100)
    }
    v58 = src.createElement("UIListLayout", {
        FillDirection = "Vertical",
        SortOrder = "LayoutOrder",
        Padding = UDim.new(0.1, 0)
    })
    createElement2 = src.createElement
    v52 = {
        Size = UDim2.new(1, 0, 0.9, -14),
        MaxCharacters = ClanUtil.ANNOUNCEMENT_INTRO_CHAR_LIMIT,
        Text = v16.announcement,
        PlaceholderText = "Please enter an announcement for your clan members.",
        Label = "Clan Announcement"
    }

    function v52.OnFocusLost(p11) -- line: 455
        -- upvalues: v16 (copy), v17 (copy)
        local t18 = {}

        for v61, v62 in v16 do
            t18[v61] = v62
        end

        t18.announcement = p11
        v17(t18)
    end

    v52.Font = "Roboto"
    v52.TextXAlignment = "Left"
    v52.TextYAlignment = "Top"
    v52.MultiLine = true
    v52[src.Ref] = v8
    v52.LayoutOrder = 1
    v47.ClanAnnouncementWrapper = v50(Empty, v57, {
        v58,
        createElement2(HostPanelTextBox, v52, {
            uipadding = src.createElement("UIPadding", {
                PaddingTop = UDim.new(0, 10),
                PaddingBottom = UDim.new(0, 10),
                PaddingLeft = UDim.new(0, 10),
                PaddingRight = UDim.new(0, 10)
            }),
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 6)
            })
        }),
        src.createElement(TextBoxCharacterCounter, {
            TextSize = 12,
            LayoutOrder = 2,
            Size = UDim2.new(1, 0, 0, 14),
            TextXAlignment = Enum.TextXAlignment.Right,
            TextBox = v8,
            MaxCharCount = ClanUtil.ANNOUNCEMENT_INTRO_CHAR_LIMIT
        })
    })
    v48 = {
        Name = "Privacy Setting",
        Hint = "(\"Anyone Can Join\" will allow players to join the clan from the clan browser)",
        ThemeColor = Theme.backgroundPrimary,
        FrameProps = {
            LayoutOrder = 6
        }
    }

    local v63 = {}

    v7 = #v63
    v50 = v1.values(ClanPrivacySetting)

    createElement = function(p12) -- line: 500
        -- upvalues: src (copy), ToggleButton (copy)
        return src.createElement(ToggleButton, {
            Value = p12,
            Text = string.upper(table.concat(string.split(p12, "_"), " "))
        })
    end

    v57 = table.create(#v50)

    for v64, v65 in v50 do
        v57[v64] = createElement(v65, v64 - 1, v50)
    end

    createElement = {}
    createElement.Value = v16.privacySetting or ClanPrivacySetting.ANYONE_CAN_JOIN

    function createElement.OnChange(p13) -- line: 514
        -- upvalues: v16 (copy), v17 (copy)
        local t19 = {}

        for v66, v67 in v16 do
            t19[v66] = v67
        end

        t19.privacySetting = p13
        v17(t19)
    end

    local v68 = {}

    v51 = #v68

    for v69, v70 in v57 do
        v68[v51 + v69] = v70
    end

    v63[v7 + 1] = src.createElement(ToggleButtonGroup, createElement, v68)
    v47[v49 + 4] = src.createElement(SettingRow, v48, v63)
    v51 = {
        Name = "Minimum Clan War Party Leader Rank",
        Hint = "To queue for a Clan War match, the party leader must be above this rank",
        ThemeColor = Theme.backgroundPrimary,
        FrameProps = {
            LayoutOrder = 7
        }
    }

    local t20 = {}

    createElement = #t20
    v68 = {}
    v63 = v16.minClanWarLeaderRankSetting

    if v63 == nil then
        v63 = ClanMemberRank.MEMBER
    end

    v68.Value = t2[v63]

    v68.OnChange = function(p14) -- line: 547
        -- upvalues: v16 (copy), v17 (copy), t3 (copy)
        local t21 = {}

        for v71, v72 in v16 do
            t21[v71] = v72
        end

        t21.minClanWarLeaderRankSetting = t3[p14]
        v17(t21)
    end

    v48 = function(p15) -- line: 555
        -- upvalues: src (copy), ToggleButton (copy)
        return src.createElement(ToggleButton, {
            Value = p15,
            Text = p15
        })
    end

    v58 = table.create(#t1)

    for v73, v74 in t1 do
        local _ = v73 - 1

        v58[v73] = src.createElement(ToggleButton, {
            Value = v74,
            Text = v74
        })
    end

    local v75 = {}

    v7 = #v75

    for v76, v77 in v58 do
        v75[v7 + v76] = v77
    end

    t20[createElement + 1] = src.createElement(ToggleButtonGroup, v68, v75)
    v47[v49 + 5] = src.createElement(SettingRow, v51, t20)
    v51 = {
        LayoutOrder = 8,
        Size = UDim2.new(1, 0, 0, 35)
    }
    t20 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Right",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.05, 0)
        })
    }
    createElement = #t20
    v68 = v20 ~= "" and src.createElement("Frame", {
        BorderSizePixel = 0,
        LayoutOrder = 1,
        Size = UDim2.fromScale(0.7, 1),
        BackgroundColor3 = ColorUtil.hexColor(16735324)
    }, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        }),
        src.createElement("TextLabel", {
            TextScaled = true,
            RichText = true,
            Font = "Roboto",
            BackgroundTransparency = 1,
            TextXAlignment = "Center",
            TextYAlignment = "Center",
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.fromScale(1, 1),
            Text = "<b>Error:</b> " .. v20,
            TextColor3 = ColorUtil.WHITE
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 18
            })
        })
    })

    if v68 then
        t20[createElement + 1] = v68
    end

    v58 = #t20 + 1
    createElement2 = src.createElement
    v52 = {
        Text = "<b>Save Changes</b>",
        Selectable = false,
        LayoutOrder = 2,
        Position = UDim2.fromScale(1, 0),
        AnchorPoint = Vector2.new(1, 0),
        Size = UDim2.new(0.25, 0, 0, 30),
        BackgroundColor3 = Theme.backgroundSuccess
    }

    if v18 then
        v13 = function() -- line: 626
        end
    end

    v52.OnClick = v13
    v52.Loading = v18
    t20[v58] = createElement2(ButtonComponent, v52)
    v47.FormActions = src.createElement(Empty, v51, t20)
    v47[v49 + 6] = src.createElement(DividerComponent, {
        Direction = "X",
        LayoutOrder = 9,
        BarColor = {
            Transparency = 0.8
        }
    })
    v51 = {
        LayoutOrder = 10,
        AutomaticSize = "Y",
        Size = UDim2.new(1, 0, 0, 200)
    }
    t20 = {
        src.createFragment({
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                Padding = UDim.new(0, 6)
            }),
            src.createElement("TextLabel", {
                AutomaticSize = "Y",
                SizeConstraint = "RelativeXX",
                Text = "Clan Border",
                TextScaled = true,
                RichText = true,
                BackgroundTransparency = 1,
                TextXAlignment = "Left",
                Size = UDim2.fromScale(1, 0),
                FontFace = Font.new(Font.fromEnum(Enum.Font.Roboto).Family),
                TextColor3 = ColorUtil.WHITE
            }, {
                src.createElement("UITextSizeConstraint", {
                    MaxTextSize = 18
                })
            })
        })
    }
    createElement = #t20
    v68 = p1.Clan.borders

    if v68 ~= nil then
        v75 = function(p16) -- line: 670
            -- upvalues: v10 (copy), v43 (copy), Empty (copy), src (copy), ClanBorderMeta (copy), Theme (copy)
            return src.createElement(Empty, {
                Size = UDim2.fromOffset(120, 120)
            }, {
                ["SelectBorder-" .. tostring(p16)] = src.createElement("ImageButton", {
                    Size = UDim2.fromScale(1, 1),
                    BorderSizePixel = p16 == v10 and 3 or 0,
                    BorderMode = "Outline",
                    BorderColor3 = if p16 == v10 then Theme.buttonPrimary else nil,
                    BackgroundTransparency = 1,
                    Image = ClanBorderMeta[p16].borderImage,
                    [src.Event.TouchTap] = function() -- line: 681
                        -- upvalues: p16 (copy), v43 (copy)
                        v43(p16)
                    end,
                    [src.Event.MouseButton1Click] = function() -- line: 684
                        -- upvalues: p16 (copy), v43 (copy)
                        v43(p16)
                    end
                })
            })
        end

        v58 = table.create(#v68)

        for v79, v80 in v68 do
            v58[v79] = v75(v80, v79 - 1, v68)
        end

        v68 = v58
    end

    v18 = {
        AutomaticSize = "Y",
        SizeConstraint = "RelativeXX",
        Size = UDim2.new(1, 0, 0, 150)
    }
    v13 = {
        src.createElement("UIListLayout", {
            HorizontalFlex = "SpaceEvenly",
            VerticalFlex = "SpaceEvenly",
            FillDirection = "Horizontal",
            Padding = UDim.new(0, 6)
        })
    }
    v63 = #v13

    if v68 then
        for v81, v82 in v68 do
            v13[v63 + v81] = v82
        end
    end

    v63 = #v13
    v68 = p1.Clan.borders == nil and src.createElement("TextLabel", {
        Text = "No clan borders owned",
        BackgroundTransparency = 1
    })

    if v68 then
        v13[v63 + 1] = v68
    end

    t20[createElement + 1] = src.createElement(Empty, v18, v13)
    v47.ClanBorderSelection = src.createElement(Empty, v51, t20)
    v47[v49 + 7] = src.createElement(DividerComponent, {
        Direction = "X",
        LayoutOrder = 11,
        BarColor = {
            Transparency = 0.8
        }
    })
    v51 = {
        LayoutOrder = 12,
        Size = UDim2.new(1, 0, 0, 100)
    }
    t20 = {
        src.createFragment({
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                Padding = UDim.new(0, 6)
            }),
            src.createElement("TextLabel", {
                AutomaticSize = "Y",
                SizeConstraint = "RelativeXX",
                Text = "Clan HQ",
                TextScaled = true,
                RichText = true,
                BackgroundTransparency = 1,
                TextXAlignment = "Left",
                Size = UDim2.fromScale(1, 0),
                FontFace = Font.new(Font.fromEnum(Enum.Font.Roboto).Family),
                TextColor3 = ColorUtil.WHITE
            }, {
                src.createElement("UITextSizeConstraint", {
                    MaxTextSize = 18
                })
            })
        })
    }
    createElement = #t20
    v68 = {
        Size = UDim2.new(1, 0, 0, 66)
    }
    v18 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            Padding = UDim.new(0, 6)
        })
    }
    v13 = #v18
    v63 = {
        Size = UDim2.fromScale(0.75, 1)
    }
    v7 = p1.store.Clans.myClan

    if v7 ~= nil then
        v7 = v7.clanHq

        if v7 ~= nil then
            v7 = v7.selectedLobbyMusic
        end
    end

    if v7 == nil then
        v7 = ClanHqBackgroundMusicType.DEFAULT
    end

    v63.Text = "Currently Selected: " .. getClanHqBackgroundMusicMeta(v7).title
    v63.TextScaled = true
    v63.RichText = true
    v63.FontFace = Font.new(Font.fromEnum(Enum.Font.Roboto).Family)
    v63.TextColor3 = ColorUtil.WHITE
    v63.BackgroundTransparency = 1
    v63.TextXAlignment = "Left"
    v58 = {
        Size = UDim2.new(1, 0, 0, 30)
    }
    v7 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            Padding = UDim.new(0, 6)
        }),
        src.createElement(ButtonComponent, {
            Text = "<b>Select Music</b>",
            OnClick = function() -- OnClick | line: 803
                -- upvalues: Flamework (copy), BedwarsAppIds (copy), ClanHqSelectorType (copy)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.CLAN_HQ_SELECTOR_APP, {
                    type = ClanHqSelectorType.BACKGROUND_MUSIC
                })
            end,
            Size = UDim2.fromScale(0.25, 1),
            BackgroundColor3 = Theme.buttonPrimary
        })
    }
    v7[#v7 + 1] = src.createElement("TextLabel", v63, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = 18
        })
    })
    v18[v13 + 1] = src.createElement(Empty, v58, v7)
    createElement2 = {
        Size = UDim2.fromScale(0.75, 1)
    }
    v58 = p1.store.Clans.myClan

    if v58 ~= nil then
        v58 = v58.clanHq

        if v58 ~= nil then
            v58 = v58.selectedSykbox
        end
    end

    if v58 == nil then
        v58 = ClanHqSkyboxType.DEFAULT
    end

    createElement2.Text = "Currently Selected: " .. getClanHqSkyboxMeta(v58).title
    createElement2.TextScaled = true
    createElement2.RichText = true
    createElement2.FontFace = Font.new(Font.fromEnum(Enum.Font.Roboto).Family)
    createElement2.TextColor3 = ColorUtil.WHITE
    createElement2.BackgroundTransparency = 1
    createElement2.TextXAlignment = "Left"
    v58 = {
        Size = UDim2.new(1, 0, 0, 30)
    }
    v63 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            Padding = UDim.new(0, 6)
        }),
        src.createElement(ButtonComponent, {
            Text = "<b>Select Skybox</b>",
            OnClick = function() -- OnClick | line: 850
                -- upvalues: Flamework (copy), BedwarsAppIds (copy), ClanHqSelectorType (copy)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.CLAN_HQ_SELECTOR_APP, {
                    type = ClanHqSelectorType.SKYBOX
                })
            end,
            Size = UDim2.fromScale(0.25, 1),
            BackgroundColor3 = Theme.buttonPrimary
        })
    }
    v63[#v63 + 1] = src.createElement("TextLabel", createElement2, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = 18
        })
    })
    v18[v13 + 2] = src.createElement(Empty, v58, v63)
    t20[createElement + 1] = src.createElement(Empty, v68, v18)
    v47.ClanHQSettingsWrapper = src.createElement(Empty, v51, t20)
    v47[v49 + 8] = src.createElement(DividerComponent, {
        Direction = "X",
        LayoutOrder = 13,
        BarColor = {
            Transparency = 0.8
        }
    })
    createElement2 = {
        LayoutOrder = 14,
        Size = UDim2.new(1, 0, 0, 130)
    }
    v58 = {
        src.createFragment({
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                Padding = UDim.new(0, 6)
            }),
            src.createElement("TextLabel", {
                AutomaticSize = "Y",
                SizeConstraint = "RelativeXX",
                Text = "Clan Settings",
                TextScaled = true,
                RichText = true,
                BackgroundTransparency = 1,
                TextXAlignment = "Left",
                Size = UDim2.fromScale(1, 0),
                FontFace = Font.new(Font.fromEnum(Enum.Font.Roboto).Family),
                TextColor3 = ColorUtil.WHITE
            }, {
                src.createElement("UITextSizeConstraint", {
                    MaxTextSize = 18
                })
            })
        })
    }
    v51 = #v58
    t20 = {
        Size = UDim2.fromScale(0.75, 1)
    }
    createElement = p1.store.Clans.myClan

    if createElement ~= nil then
        createElement = createElement.clanLobby

        if createElement ~= nil then
            createElement = createElement.selectedPodiumBanner
        end
    end

    if createElement == nil then
        createElement = ClanPodiumBannerType.DEFAULT
    end

    t20.Text = "Currently Selected: " .. getClanPodiumBannerMeta(createElement).title
    t20.TextScaled = true
    t20.RichText = true
    t20.FontFace = Font.new(Font.fromEnum(Enum.Font.Roboto).Family)
    t20.TextColor3 = ColorUtil.WHITE
    t20.BackgroundTransparency = 1
    t20.TextXAlignment = Enum.TextXAlignment.Left
    createElement = {
        Size = UDim2.new(1, 0, 0, 30)
    }
    v68 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            Padding = UDim.new(0, 6)
        }),
        src.createElement(ButtonComponent, {
            Text = "<b>Select Podium Banner</b>",
            OnClick = function() -- OnClick | line: 935
                -- upvalues: Flamework (copy), BedwarsAppIds (copy), ClanLobbySelectorType (copy)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.CLAN_LOBBY_SELECTOR_APP, {
                    type = ClanLobbySelectorType.PODIUM_BANNER
                })
            end,
            Size = UDim2.fromScale(0.25, 1),
            BackgroundColor3 = Theme.buttonPrimary
        })
    }
    v68[#v68 + 1] = src.createElement("TextLabel", t20, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = 18
        })
    })
    v58[v51 + 1] = src.createElement(Empty, createElement, v68)
    t20 = {
        Size = UDim2.new(1, 0, 0, 30)
    }
    createElement = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            Padding = UDim.new(0, 6)
        }),
        src.createElement(ButtonComponent, {
            Text = "<b>Select Clan Tag Color</b>",
            OnClick = function() -- OnClick | line: 961
                -- upvalues: Flamework (copy), BedwarsAppIds (copy), ClanLobbySelectorType (copy)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.CLAN_LOBBY_SELECTOR_APP, {
                    type = ClanLobbySelectorType.CLAN_TAG_COLOR
                })
            end,
            Size = UDim2.fromScale(0.25, 1),
            BackgroundColor3 = Theme.buttonPrimary
        })
    }
    v68 = #createElement
    v18 = {
        Size = UDim2.fromScale(0.75, 1)
    }
    v63 = p1.store.Clans.myClan

    if v63 ~= nil then
        v63 = v63.selectedChatTagColor

        if v63 ~= nil then
            v63 = v63.chatTagColorOption
        end
    end

    if v63 == nil then
        v63 = ClanChatTagColorOptions.Default
    end

    v18.Text = "Currently Selected: " .. ChatTagColorDefinition[v63].name
    v18.TextScaled = true
    v18.RichText = true
    v18.FontFace = Font.new(Font.fromEnum(Enum.Font.Roboto).Family)
    v18.TextColor3 = ColorUtil.WHITE
    v18.BackgroundTransparency = 1
    v18.TextXAlignment = Enum.TextXAlignment.Left
    createElement[v68 + 1] = src.createElement("TextLabel", v18, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = 18
        })
    })
    v58[v51 + 2] = src.createElement(Empty, t20, createElement)
    v47.ClanLobbySettingsWrapper = src.createElement(Empty, createElement2, v58)
    v47[v49 + 9] = src.createElement(DividerComponent, {
        Direction = "X",
        LayoutOrder = 15,
        BarColor = {
            Transparency = 0.8
        }
    })

    local v83

    if v44 then
        local t25 = {
            Text = "<b>Delete Clan</b>",
            Selectable = false,
            LayoutOrder = 16,
            Size = UDim2.new(0.25, 0, 0, 30),
            BackgroundColor3 = Theme.backgroundError,
            OnClick = v12
        }
        local Clan = p1.Clan

        if Clan ~= nil then
            Clan = Clan.timeToDelete
        end

        t25.Disabled = Clan ~= nil
        v83 = src.createElement(ButtonComponent, t25)
    else
        v83 = v44
    end

    if v83 then
        v47[v49 + 10] = v83
    end

    v49 = #v47

    local v84

    if v44 then
        local Clan = p1.Clan

        if Clan ~= nil then
            Clan = Clan.timeToDelete
        end

        v84 = Clan ~= nil and src.createFragment({
            MarkedDeleteContainer = src.createElement(Empty, {
                LayoutOrder = 17,
                Size = UDim2.new(1, 0, 0, 30)
            }, {
                src.createElement("UIListLayout", {
                    FillDirection = "Horizontal",
                    Padding = UDim.new(0, 6)
                }),
                src.createElement(ButtonComponent, {
                    Text = "<b>Cancel Delete Clan</b>",
                    Selectable = false,
                    LayoutOrder = 10,
                    Size = UDim2.new(0.25, 0, 1, 0),
                    BackgroundColor3 = Theme.backgroundError,
                    OnClick = v6
                }),
                src.createElement(Countdown, {
                    PreText = "Clan deleting in:\n",
                    OnCompleteText = "Clan has been deleted",
                    EndTime = p1.Clan.timeToDelete,
                    TextLabel = {
                        Size = UDim2.new(0.25, 0, 1, 0)
                    }
                })
            })
        })
    else
        v84 = v44
    end

    if v84 then
        v47[v49 + 1] = v84
    end

    t13[v45 + 1] = src.createElement(AutoCanvasScrollingFrame, t14, v47)

    return src.createElement(ClanProfilePageLayout, v44, t13)
end

return {
    ClanProfileManagementTab = src2.new(src)(v5)
}
