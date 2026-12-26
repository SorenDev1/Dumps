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

            if if p3 == nil then p3 else p3.success then
                AudioManager:playAudio(GameSound.ARMOR_EQUIP, {
                    category = AudioCategory.UI
                })
            else
                local v36 = if p3 == nil then p3 else p3.errorMessage

                if v36 ~= "" and v36 then
                    v21(p3.errorMessage)
                end
            end
        end)
    end

    v12 = function() -- line: 214
        -- upvalues: p1 (copy), Flamework (copy), AudioManager (copy), StringUtil (copy), UILayers (copy), KnitClient (copy), BedwarsAppIds (copy), ClanUtil (copy), GameSound (copy), Theme (copy), PlaceUtil (copy)
        AudioManager:playAudio(GameSound.UI_CLICK)

        local myClanId = p1.store.Clans.myClanId
        local fromNow, v37, t10, v38, v39

        if myClanId == "" then
            v39 = true
        elseif myClanId then
            fromNow = StringUtil.fromNow
            v37 = os.time() + ClanUtil.CLAN_MARKED_DELETE_GRACE_PERIOD
            t10 = {
                weeks = false,
                seperator = ""
            }
            v38 = not not PlaceUtil.isDevTesting()
            v39 = false
        else
            v39 = true
        end

        if v39 then
            return nil
        end

        t10.seconds = v38

        local v40 = fromNow(v37, t10)
        local v41 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController")
        local CONFIRMATION_MODAL = BedwarsAppIds.CONFIRMATION_MODAL
        local t11 = {
            Title = "Delete Clan?"
        }
        local myClan = p1.store.Clans.myClan

        if myClan ~= nil then
            myClan = myClan.tag
        end

        t11.Body = "Are you sure you want to delete the <font transparency=\"0\"><b>[" .. tostring(myClan) .. "]</b></font> clan?\n\t\t\t This clan will be marked for deletion and deleted after a grace period of " .. v40 .. ".\n\t\t\t You'll be able to cancel anytime before the grace period."
        t11.PrimaryBtnProps = {
            Text = "Delete",
            BackgroundColor3 = Theme.backgroundError
        }
        t11.SecondaryBtnProps = {
            Text = "Cancel"
        }

        t11.OnPrimaryBtnClick = function(_) -- line: 245
            -- upvalues: p1 (copy), KnitClient (copy)
            local myClanId = p1.store.Clans.myClanId

            if myClanId == "" or not myClanId then
                return nil
            end

            KnitClient.Controllers.ClanController:deleteClan(p1.store.Clans.myClanId)
        end

        t11.OnSecondaryBtnClick = function() -- line: 252
            -- upvalues: Flamework (copy), UILayers (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeLayer(UILayers.OVERLAY)
        end

        v41:openApp(CONFIRMATION_MODAL, t11)
    end

    v6 = function() -- line: 257
        -- upvalues: p1 (copy), Flamework (copy), AudioManager (copy), UILayers (copy), KnitClient (copy), BedwarsAppIds (copy), GameSound (copy), Theme (copy)
        AudioManager:playAudio(GameSound.UI_CLICK)

        local myClanId = p1.store.Clans.myClanId
        local v42, CONFIRMATION_MODAL, t12, myClan, v43

        if myClanId == "" then
            v43 = true
        elseif myClanId then
            v42 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController")
            CONFIRMATION_MODAL = BedwarsAppIds.CONFIRMATION_MODAL
            t12 = {
                Title = "Cancel Delete Clan?"
            }
            myClan = p1.store.Clans.myClan

            if myClan ~= nil then
                myClan = myClan.tag
            end

            v43 = false
        else
            v43 = true
        end

        if v43 then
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

        t12.OnPrimaryBtnClick = function(_) -- line: 281
            -- upvalues: p1 (copy), KnitClient (copy)
            local myClanId = p1.store.Clans.myClanId

            if myClanId == "" or not myClanId then
                return nil
            end

            KnitClient.Controllers.ClanController:cancelDeleteClan(p1.store.Clans.myClanId)
        end

        t12.OnSecondaryBtnClick = function() -- line: 288
            -- upvalues: Flamework (copy), UILayers (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeLayer(UILayers.OVERLAY)
        end

        v42:openApp(CONFIRMATION_MODAL, t12)
    end

    local function v44(p6) -- line: 293
        -- upvalues: p1 (copy), v11 (copy), Flamework (copy), default (copy)
        default.Client:GetNamespace("Clans"):Get("SelectClanBorder"):CallServerAsync(p1.Clan.id, p6):andThen(function(p7) -- line: 294
            -- upvalues: p6 (copy), v11 (copy), Flamework (copy)
            if if p7 == nil then p7 else p7.success then
                v11(p6)
            else
                local v45 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController")
                local v46 = if p7 == nil then p7 else p7.errorMessage

                if v46 == nil then
                    v46 = "Failed to select the clan border"
                end

                v45:sendErrorNotification({
                    message = v46
                })
            end
        end)
    end

    local v47 = p1.store.Clans.myClanMember

    if v47 then
        local myClanMember = p1.store.Clans.myClanMember

        if myClanMember ~= nil then
            myClanMember = myClanMember.rank
        end

        v47 = ClanMemberRank.LEADER <= myClanMember
    end

    v47 = {
        Title = "MANAGEMENT"
    }

    local t14 = {}
    local v48 = #t14
    local v49 = p1.store.Clans.myClanId ~= nil
    local t15, v50, v51

    if v49 then
        t15 = {
            ClanId = p1.store.Clans.myClanId
        }
        v50 = p1.store.Clans.myClan

        if v50 ~= nil then
            v50 = v50.image
        end

        t15.CurrentEmblem = v50
        v51 = src.createElement(ClanManagementEmblemUpload, t15)
    else
        v51 = v49
    end

    t15 = {
        AdditionalSpace = 60,
        ScrollingFrameProps = {
            LayoutOrder = 2
        }
    }
    v50 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 10)
        }),
        src.createElement("UIPadding", {
            PaddingRight = UDim.new(0.05, 0)
        })
    }

    local v52 = #v50

    if v51 then
        v50[v52 + 1] = v51
    end

    v52 = #v50
    v50[v52 + 1] = src.createElement(DividerComponent, {
        Direction = "X",
        LayoutOrder = 1.5,
        BarColor = {
            Transparency = 0.8
        }
    })
    v50[v52 + 2] = src.createElement(HostPanelSetting, {
        Name = "Clan Name",
        LayoutOrder = 2,
        Hint = "(Max " .. tostring(ClanUtil.CLAN_NAME_CHAR_LIMIT) .. " Characters)"
    }, {
        src.createElement(HostPanelTextBox, {
            PlaceholderText = "Your clan name",
            MaxCharacters = ClanUtil.CLAN_NAME_CHAR_LIMIT,
            Text = v16.name,
            OnFocusLost = function(p8) -- OnFocusLost | line: 381
                -- upvalues: v16 (copy), v17 (copy)
                local t16 = {}

                for v56, v57 in v16 do
                    t16[v56] = v57
                end

                t16.name = p8
                v17(t16)
            end
        })
    })

    local v53 = v52 + 3
    local createElement = src.createElement
    local v54 = {
        Name = "Clan Tag",
        LayoutOrder = 3
    }

    v54.Hint = "(" .. tostring(ClanUtil.CLAN_TAG_MIN_CHAR_LIMIT) .. "-" .. tostring(ClanUtil.CLAN_TAG_MAX_CHAR_LIMIT) .. " Characters)"

    local createElement2 = src.createElement
    local v55 = {
        PlaceholderText = "Your clan tag",
        MaxCharacters = ClanUtil.CLAN_TAG_MAX_CHAR_LIMIT,
        Text = v16.tag
    }

    function v55.OnFocusLost(p9) -- line: 400
        -- upvalues: v16 (copy), v17 (copy)
        local t17 = {}

        for v58, v59 in v16 do
            t17[v58] = v59
        end

        t17.tag = p9
        v17(t17)
    end

    v50[v53] = createElement(HostPanelSetting, v54, { createElement2(HostPanelTextBox, v55) })
    v53 = src.createElement

    local v60 = {
        LayoutOrder = 4,
        Size = UDim2.new(1, 0, 0, 100)
    }
    local v61 = src.createElement("UIListLayout", {
        FillDirection = "Vertical",
        SortOrder = "LayoutOrder",
        Padding = UDim.new(0.1, 0)
    })

    createElement2 = src.createElement
    v55 = {
        Size = UDim2.new(1, 0, 0.9, -14),
        MaxCharacters = ClanUtil.CLAN_INTRO_CHAR_LIMIT,
        Text = v16.introduction,
        PlaceholderText = "Please enter an introduction for non-clan-members viewing your clan.",
        Label = "Clan Introduction"
    }

    function v55.OnFocusLost(p10) -- line: 425
        -- upvalues: v16 (copy), v17 (copy)
        local t18 = {}

        for v62, v63 in v16 do
            t18[v62] = v63
        end

        t18.introduction = p10
        v17(t18)
    end

    v55.Font = "Roboto"
    v55.TextXAlignment = "Left"
    v55.TextYAlignment = "Top"
    v55.MultiLine = true
    v55[src.Ref] = v7
    v55.LayoutOrder = 1
    v50.ClanIntroductionWrapper = v53(Empty, v60, {
        v61,
        createElement2(HostPanelTextBox, v55, {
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
    v53 = src.createElement
    v60 = {
        LayoutOrder = 5,
        Size = UDim2.new(1, 0, 0, 100)
    }
    v61 = src.createElement("UIListLayout", {
        FillDirection = "Vertical",
        SortOrder = "LayoutOrder",
        Padding = UDim.new(0.1, 0)
    })
    createElement2 = src.createElement
    v55 = {
        Size = UDim2.new(1, 0, 0.9, -14),
        MaxCharacters = ClanUtil.ANNOUNCEMENT_INTRO_CHAR_LIMIT,
        Text = v16.announcement,
        PlaceholderText = "Please enter an announcement for your clan members.",
        Label = "Clan Announcement"
    }

    function v55.OnFocusLost(p11) -- line: 476
        -- upvalues: v16 (copy), v17 (copy)
        local t19 = {}

        for v64, v65 in v16 do
            t19[v64] = v65
        end

        t19.announcement = p11
        v17(t19)
    end

    v55.Font = "Roboto"
    v55.TextXAlignment = "Left"
    v55.TextYAlignment = "Top"
    v55.MultiLine = true
    v55[src.Ref] = v8
    v55.LayoutOrder = 1
    v50.ClanAnnouncementWrapper = v53(Empty, v60, {
        v61,
        createElement2(HostPanelTextBox, v55, {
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
    v51 = {
        Name = "Privacy Setting",
        Hint = "(\"Anyone Can Join\" will allow players to join the clan from the clan browser)",
        ThemeColor = Theme.backgroundPrimary,
        FrameProps = {
            LayoutOrder = 6
        }
    }

    local v66 = {}

    v7 = #v66
    v53 = v1.values(ClanPrivacySetting)

    createElement = function(p12) -- line: 521
        -- upvalues: src (copy), ToggleButton (copy)
        return src.createElement(ToggleButton, {
            Value = p12,
            Text = string.upper(table.concat(string.split(p12, "_"), " "))
        })
    end

    v60 = table.create(#v53)

    for v67, v68 in v53 do
        v60[v67] = createElement(v68, v67 - 1, v53)
    end

    createElement = {}
    createElement.Value = v16.privacySetting or ClanPrivacySetting.ANYONE_CAN_JOIN

    function createElement.OnChange(p13) -- line: 535
        -- upvalues: v16 (copy), v17 (copy)
        local t20 = {}

        for v69, v70 in v16 do
            t20[v69] = v70
        end

        t20.privacySetting = p13
        v17(t20)
    end

    local v71 = {}

    v54 = #v71

    for v72, v73 in v60 do
        v71[v54 + v72] = v73
    end

    v66[v7 + 1] = src.createElement(ToggleButtonGroup, createElement, v71)
    v50[v52 + 4] = src.createElement(SettingRow, v51, v66)
    v54 = {
        Name = "Minimum Clan War Party Leader Rank",
        Hint = "To queue for a Clan War match, the party leader must be above this rank",
        ThemeColor = Theme.backgroundPrimary,
        FrameProps = {
            LayoutOrder = 7
        }
    }

    local t21 = {}

    createElement = #t21
    v71 = {}
    v66 = v16.minClanWarLeaderRankSetting

    if v66 == nil then
        v66 = ClanMemberRank.MEMBER
    end

    v71.Value = t2[v66]

    v71.OnChange = function(p14) -- line: 568
        -- upvalues: v16 (copy), v17 (copy), t3 (copy)
        local t22 = {}

        for v74, v75 in v16 do
            t22[v74] = v75
        end

        t22.minClanWarLeaderRankSetting = t3[p14]
        v17(t22)
    end

    v51 = function(p15) -- line: 576
        -- upvalues: src (copy), ToggleButton (copy)
        return src.createElement(ToggleButton, {
            Value = p15,
            Text = p15
        })
    end

    v61 = table.create(#t1)

    for v76, v77 in t1 do
        local _ = v76 - 1

        v61[v76] = src.createElement(ToggleButton, {
            Value = v77,
            Text = v77
        })
    end

    local v78 = {}

    v7 = #v78

    for v79, v80 in v61 do
        v78[v7 + v79] = v80
    end

    t21[createElement + 1] = src.createElement(ToggleButtonGroup, v71, v78)
    v50[v52 + 5] = src.createElement(SettingRow, v54, t21)
    v54 = {
        LayoutOrder = 8,
        Size = UDim2.new(1, 0, 0, 35)
    }
    t21 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Right",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.05, 0)
        })
    }
    createElement = #t21
    v71 = v20 ~= "" and src.createElement("Frame", {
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

    if v71 then
        t21[createElement + 1] = v71
    end

    v61 = #t21 + 1
    createElement2 = src.createElement
    v55 = {
        Text = "<b>Save Changes</b>",
        Selectable = false,
        LayoutOrder = 2,
        Position = UDim2.fromScale(1, 0),
        AnchorPoint = Vector2.new(1, 0),
        Size = UDim2.new(0.25, 0, 0, 30),
        BackgroundColor3 = Theme.backgroundSuccess
    }

    if v18 then
        v13 = function() -- line: 647
        end
    end

    v55.OnClick = v13
    v55.Loading = v18
    t21[v61] = createElement2(ButtonComponent, v55)
    v50.FormActions = src.createElement(Empty, v54, t21)
    v50[v52 + 6] = src.createElement(DividerComponent, {
        Direction = "X",
        LayoutOrder = 9,
        BarColor = {
            Transparency = 0.8
        }
    })
    v54 = {
        LayoutOrder = 10,
        AutomaticSize = "Y",
        Size = UDim2.new(1, 0, 0, 200)
    }
    t21 = {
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
    createElement = #t21
    v71 = p1.Clan.borders

    if v71 ~= nil then
        v78 = function(p16) -- line: 691
            -- upvalues: v10 (copy), v44 (copy), Empty (copy), src (copy), ClanBorderMeta (copy), Theme (copy)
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
                    [src.Event.TouchTap] = function() -- line: 702
                        -- upvalues: p16 (copy), v44 (copy)
                        v44(p16)
                    end,
                    [src.Event.MouseButton1Click] = function() -- line: 705
                        -- upvalues: p16 (copy), v44 (copy)
                        v44(p16)
                    end
                })
            })
        end

        createElement2 = #v71
        v61 = table.create(createElement2)

        for v82, v83 in v71 do
            v61[v82] = v78(v83, v82 - 1, v71)
        end

        v71 = v61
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
    v66 = #v13

    if v71 then
        for v84, v85 in v71 do
            v13[v66 + v84] = v85
        end
    end

    v66 = #v13
    v71 = p1.Clan.borders == nil and src.createElement("TextLabel", {
        Text = "No clan borders owned",
        BackgroundTransparency = 1
    })

    if v71 then
        v13[v66 + 1] = v71
    end

    t21[createElement + 1] = src.createElement(Empty, v18, v13)
    v50.ClanBorderSelection = src.createElement(Empty, v54, t21)
    v50[v52 + 7] = src.createElement(DividerComponent, {
        Direction = "X",
        LayoutOrder = 11,
        BarColor = {
            Transparency = 0.8
        }
    })
    v54 = {
        LayoutOrder = 12,
        Size = UDim2.new(1, 0, 0, 100)
    }
    t21 = {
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
    createElement = #t21
    v71 = {
        Size = UDim2.new(1, 0, 0, 66)
    }
    v18 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            Padding = UDim.new(0, 6)
        })
    }
    v13 = #v18
    v66 = {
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

    v66.Text = "Currently Selected: " .. getClanHqBackgroundMusicMeta(v7).title
    v66.TextScaled = true
    v66.RichText = true
    v66.FontFace = Font.new(Font.fromEnum(Enum.Font.Roboto).Family)
    v66.TextColor3 = ColorUtil.WHITE
    v66.BackgroundTransparency = 1
    v66.TextXAlignment = "Left"
    v61 = {
        Size = UDim2.new(1, 0, 0, 30)
    }
    v7 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            Padding = UDim.new(0, 6)
        }),
        src.createElement(ButtonComponent, {
            Text = "<b>Select Music</b>",
            OnClick = function() -- OnClick | line: 824
                -- upvalues: Flamework (copy), BedwarsAppIds (copy), ClanHqSelectorType (copy)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.CLAN_HQ_SELECTOR_APP, {
                    type = ClanHqSelectorType.BACKGROUND_MUSIC
                })
            end,
            Size = UDim2.fromScale(0.25, 1),
            BackgroundColor3 = Theme.buttonPrimary
        })
    }
    v7[#v7 + 1] = src.createElement("TextLabel", v66, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = 18
        })
    })
    v18[v13 + 1] = src.createElement(Empty, v61, v7)
    createElement2 = {
        Size = UDim2.fromScale(0.75, 1)
    }
    v61 = p1.store.Clans.myClan

    if v61 ~= nil then
        v61 = v61.clanHq

        if v61 ~= nil then
            v61 = v61.selectedSykbox
        end
    end

    if v61 == nil then
        v61 = ClanHqSkyboxType.DEFAULT
    end

    createElement2.Text = "Currently Selected: " .. getClanHqSkyboxMeta(v61).title
    createElement2.TextScaled = true
    createElement2.RichText = true
    createElement2.FontFace = Font.new(Font.fromEnum(Enum.Font.Roboto).Family)
    createElement2.TextColor3 = ColorUtil.WHITE
    createElement2.BackgroundTransparency = 1
    createElement2.TextXAlignment = "Left"
    v61 = {
        Size = UDim2.new(1, 0, 0, 30)
    }
    v66 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            Padding = UDim.new(0, 6)
        }),
        src.createElement(ButtonComponent, {
            Text = "<b>Select Skybox</b>",
            OnClick = function() -- OnClick | line: 871
                -- upvalues: Flamework (copy), BedwarsAppIds (copy), ClanHqSelectorType (copy)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.CLAN_HQ_SELECTOR_APP, {
                    type = ClanHqSelectorType.SKYBOX
                })
            end,
            Size = UDim2.fromScale(0.25, 1),
            BackgroundColor3 = Theme.buttonPrimary
        })
    }
    v66[#v66 + 1] = src.createElement("TextLabel", createElement2, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = 18
        })
    })
    v18[v13 + 2] = src.createElement(Empty, v61, v66)
    t21[createElement + 1] = src.createElement(Empty, v71, v18)
    v50.ClanHQSettingsWrapper = src.createElement(Empty, v54, t21)
    v50[v52 + 8] = src.createElement(DividerComponent, {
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
    v61 = {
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
    v54 = #v61
    t21 = {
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

    t21.Text = "Currently Selected: " .. getClanPodiumBannerMeta(createElement).title
    t21.TextScaled = true
    t21.RichText = true
    t21.FontFace = Font.new(Font.fromEnum(Enum.Font.Roboto).Family)
    t21.TextColor3 = ColorUtil.WHITE
    t21.BackgroundTransparency = 1
    t21.TextXAlignment = Enum.TextXAlignment.Left
    createElement = {
        Size = UDim2.new(1, 0, 0, 30)
    }
    v71 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            Padding = UDim.new(0, 6)
        }),
        src.createElement(ButtonComponent, {
            Text = "<b>Select Podium Banner</b>",
            OnClick = function() -- OnClick | line: 956
                -- upvalues: Flamework (copy), BedwarsAppIds (copy), ClanLobbySelectorType (copy)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.CLAN_LOBBY_SELECTOR_APP, {
                    type = ClanLobbySelectorType.PODIUM_BANNER
                })
            end,
            Size = UDim2.fromScale(0.25, 1),
            BackgroundColor3 = Theme.buttonPrimary
        })
    }
    v71[#v71 + 1] = src.createElement("TextLabel", t21, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = 18
        })
    })
    v61[v54 + 1] = src.createElement(Empty, createElement, v71)
    t21 = {
        Size = UDim2.new(1, 0, 0, 30)
    }
    createElement = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            Padding = UDim.new(0, 6)
        }),
        src.createElement(ButtonComponent, {
            Text = "<b>Select Clan Tag Color</b>",
            OnClick = function() -- OnClick | line: 982
                -- upvalues: Flamework (copy), BedwarsAppIds (copy), ClanLobbySelectorType (copy)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.CLAN_LOBBY_SELECTOR_APP, {
                    type = ClanLobbySelectorType.CLAN_TAG_COLOR
                })
            end,
            Size = UDim2.fromScale(0.25, 1),
            BackgroundColor3 = Theme.buttonPrimary
        })
    }
    v71 = #createElement
    v18 = {
        Size = UDim2.fromScale(0.75, 1)
    }
    v66 = p1.store.Clans.myClan

    if v66 ~= nil then
        v66 = v66.selectedChatTagColor

        if v66 ~= nil then
            v66 = v66.chatTagColorOption
        end
    end

    if v66 == nil then
        v66 = ClanChatTagColorOptions.Default
    end

    v18.Text = "Currently Selected: " .. ChatTagColorDefinition[v66].name
    v18.TextScaled = true
    v18.RichText = true
    v18.FontFace = Font.new(Font.fromEnum(Enum.Font.Roboto).Family)
    v18.TextColor3 = ColorUtil.WHITE
    v18.BackgroundTransparency = 1
    v18.TextXAlignment = Enum.TextXAlignment.Left
    createElement[v71 + 1] = src.createElement("TextLabel", v18, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = 18
        })
    })
    v61[v54 + 2] = src.createElement(Empty, t21, createElement)
    v50.ClanLobbySettingsWrapper = src.createElement(Empty, createElement2, v61)
    v50[v52 + 9] = src.createElement(DividerComponent, {
        Direction = "X",
        LayoutOrder = 15,
        BarColor = {
            Transparency = 0.8
        }
    })

    local v86

    if v47 then
        local t26 = {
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

        t26.Disabled = Clan ~= nil
        v86 = src.createElement(ButtonComponent, t26)
    else
        v86 = v47
    end

    if v86 then
        v50[v52 + 10] = v86
    end

    v52 = #v50

    local v87

    if v47 then
        local Clan = p1.Clan

        if Clan ~= nil then
            Clan = Clan.timeToDelete
        end

        v87 = Clan ~= nil and src.createFragment({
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
        v87 = v47
    end

    if v87 then
        v50[v52 + 1] = v87
    end

    t14[v48 + 1] = src.createElement(AutoCanvasScrollingFrame, t15, v50)

    return src.createElement(ClanProfilePageLayout, v47, t14)
end

return {
    ClanProfileManagementTab = src2.new(src)(v5)
}
