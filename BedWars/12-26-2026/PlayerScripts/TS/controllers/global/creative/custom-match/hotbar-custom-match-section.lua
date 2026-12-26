-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Button, ColorUtil, Empty, AudioManager = out.Button, out.ColorUtil, out.Empty, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "host-panel", "host-panel-settings.dto")
local HostPanelToggle, HostPanelToggleValue = v1.HostPanelToggle, v1.HostPanelToggleValue
local _ = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local LiveServerVisibilityMode = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "map", "server-browser", "server-browser-types").LiveServerVisibilityMode
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weapon-util")
local KitWithCustomWeapon, WeaponType = v2.KitWithCustomWeapon, v2.WeaponType
local HotbarKitViewport = RuntimeLib.import(script, script.Parent.Parent.Parent, "hotbar", "ui", "kit", "hotbar-kit-viewport").HotbarKitViewport
local WeaponViewport = RuntimeLib.import(script, script.Parent.Parent.Parent, "hotbar", "ui", "weapon-selection", "weapon-viewport").WeaponViewport
local CustomMatchStartButton = RuntimeLib.import(script, script.Parent, "custom-match-start-button").CustomMatchStartButton
local CustomMatchTeamButton = RuntimeLib.import(script, script.Parent, "custom-match-team-button").CustomMatchTeamButton

local function v3(p1, p2) -- line: 34
    -- upvalues: Flamework (copy), Button (copy), ColorUtil (copy), Empty (copy), AudioManager (copy), KnitClient (copy), src (copy), Players (copy), ClientStore (copy), BedwarsAppIds (copy), GameType (copy), getQueueMeta (copy), BedwarsKit (copy), HostPanelToggle (copy), HostPanelToggleValue (copy), LiveServerVisibilityMode (copy), default (copy), GameSound (copy), Theme (copy), KitWithCustomWeapon (copy), WeaponType (copy), HotbarKitViewport (copy), WeaponViewport (copy), CustomMatchStartButton (copy), CustomMatchTeamButton (copy)
    local _ = p2.useState

    if p1.QueueType == nil then
        return src.createFragment()
    end

    local v4 = getQueueMeta(p1.QueueType)
    local v5 = not Players.LocalPlayer or Players.LocalPlayer.UserId == p1.HostUserId
    local v7 = KitWithCustomWeapon[ClientStore:getState().Bedwars.kit or BedwarsKit.NONE] == nil
    local weapon = ClientStore:getState().Bedwars.weapon
    local t1 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 0.5),
        Position = UDim2.fromScale(0.5, -0.2),
        AnchorPoint = Vector2.new(0.5, 1)
    }
    local t2 = {}
    local v8 = #t2
    local t3 = {
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(0, -1.2)
    }
    local t4 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Center",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.02, 0)
        })
    }
    local v9 = #t4
    local v10 = not v4.noKits

    v10 = v10 and src.createElement(Button, {
        Text = "<b>KITS</b>",
        LayoutOrder = 10,
        OnClick = function() -- OnClick | line: 73
            -- upvalues: v4 (copy), Flamework (copy), KnitClient (copy), ClientStore (copy), BedwarsAppIds (copy), GameType (copy)
            if v4.game == GameType.COMBINED_KIT then
                KnitClient.Controllers.CombinedKitDraftController:mountUI()
            else
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.KIT_DETAILS_APP, {
                    SelectedKit = ClientStore:getState().Bedwars.kit
                })
            end
        end,
        Size = UDim2.fromScale(0.28, 1)
    }, {
        src.createElement(HotbarKitViewport, {
            store = p1.store,
            Size = UDim2.fromScale(1.5, 1.5),
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.fromScale(0.02, 0.48)
        }),
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 3.795918367346939,
            DominantAxis = "Height"
        })
    })

    if v10 then
        t4[v9 + 1] = v10
    end

    local v11 = #t4
    local enableWeapons = v4.enableWeapons

    if enableWeapons then
        local t6 = {
            LayoutOrder = 10,
            Text = v7 and "<b>Weapons</b>" or "<b>Unavailable For Kit</b>",
            OnClick = function() -- OnClick | line: 104
                -- upvalues: Flamework (copy), BedwarsAppIds (copy)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.WEAPON_SELECTION_APP, {})
            end,
            Size = UDim2.fromScale(0.28, 1),
            Interactable = v7
        }
        local t7 = {}
        local v12 = #t7

        v7 = v7 and src.createElement(WeaponViewport, {
            WeaponType = weapon or WeaponType.SWORD,
            Size = UDim2.fromScale(0.4, 1.75),
            Position = UDim2.fromScale(-0.1, -0.8),
            image = nil
        })

        if v7 then
            t7[v12 + 1] = v7
        end

        t7[#t7 + 1] = src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 3.795918367346939,
            DominantAxis = "Height"
        })
        enableWeapons = src.createElement(Button, t6, t7)
    end

    if enableWeapons then
        t4[v11 + 1] = enableWeapons
    end

    local v13 = #t4

    if v5 then
        local t9 = {}
        local t12 = {
            src.createElement(Button, {
                LayoutOrder = 3,
                Text = "<b>SERVER VISIBILITY: <font color=\"" .. ColorUtil.richTextColor(if p1.VisibilityMode == LiveServerVisibilityMode.PUBLIC then Theme.mcGreen else Theme.mcRed) .. "\">" .. string.upper(p1.VisibilityMode) .. "</font></b>",
                Size = UDim2.fromScale(2, 1),
                OnClick = function() -- OnClick | line: 139
                    -- upvalues: p1 (copy), AudioManager (copy), KnitClient (copy), HostPanelToggle (copy), HostPanelToggleValue (copy), LiveServerVisibilityMode (copy), GameSound (copy)
                    AudioManager:playAudio(GameSound.UI_CLICK)

                    local v14 = if p1.VisibilityMode == LiveServerVisibilityMode.PUBLIC then HostPanelToggleValue.OFF else HostPanelToggleValue.ON

                    KnitClient.Controllers.CustomMatchController:setToggle(HostPanelToggle.GameVisibilityMode, v14)
                end,
                BackgroundColor3 = Theme.backgroundSecondary
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 8,
                    DominantAxis = "Height"
                })
            }),
            src.createElement(CustomMatchStartButton, {
                LayoutOrder = 3
            })
        }

        for v16, v17 in t12 do
            t9[v16] = v17
        end

        local v18 = #t9
        local CustomMatchJoinCode = p1.CustomMatchJoinCode

        if CustomMatchJoinCode ~= nil then
            CustomMatchJoinCode = string.upper(CustomMatchJoinCode)
        end

        local t13 = {
            Text = "Join Code: " .. tostring(CustomMatchJoinCode),
            Size = UDim2.fromScale(1, 1),
            OnClick = function() -- line: 164
            end,
            BackgroundColor3 = Theme.backgroundTertiary,
            LayoutOrder = 4
        }

        t9[v18 + 1] = src.createElement(Button, t13, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 4
            })
        })
        v5 = src.createFragment(t9)
    end

    if v5 then
        t4[v13 + 1] = v5
    end

    t4[#t4 + 1] = src.createElement(Button, {
        Text = "<b>LOBBY</b>",
        LayoutOrder = 5,
        BackgroundColor3 = Theme.mcRed,
        Size = UDim2.fromScale(0.4, 1),
        OnClick = function() -- OnClick | line: 182
            -- upvalues: default (copy)
            default.Client:Get("TeleportToLobby"):SendToServer()
        end
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 3.795918367346939,
            DominantAxis = "Height"
        })
    })
    t2[v8 + 1] = src.createElement(Empty, t3, t4)

    local Teams = p1.Teams
    local v20 = table.create(#Teams)

    for v21, v22 in Teams do
        local v23 = v21 - 1

        v20[v21] = src.createElement(CustomMatchTeamButton, {
            AppId = "CustomMatchTeamButton_" .. v22.id,
            Team = v22,
            QueueMeta = v4,
            LayoutOrder = v23
        })
    end

    local t14 = {
        Size = UDim2.fromScale(1, 1)
    }
    local t15 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Center",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.02, 0)
        }),
        src.createElement(Button, {
            Text = "<b>EVENLY SPLIT TEAMS</b>",
            LayoutOrder = -2,
            Size = UDim2.fromScale(1, 1),
            OnClick = function() -- OnClick | line: 222
                -- upvalues: AudioManager (copy), KnitClient (copy), GameSound (copy)
                AudioManager:playAudio(GameSound.UI_CLICK)
                KnitClient.Controllers.CustomMatchController:autoSplitTeams()
            end,
            BackgroundColor3 = Theme.backgroundSecondary
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 4,
                DominantAxis = "Height"
            })
        }),
        src.createElement(CustomMatchTeamButton, {
            AppId = "CustomMatchTeamButton_spectators",
            Team = nil,
            LayoutOrder = -1,
            QueueMeta = v4
        })
    }
    local v24 = #t15

    for v25, v26 in v20 do
        t15[v24 + v25] = v26
    end

    t2[v8 + 2] = src.createElement(Empty, t14, t15)

    return src.createElement("Frame", t1, t2)
end

local v27 = src2.new(src)(v3)

return {
    HotbarCustomMatchSection = src3.connect(function(p3, p4) -- line: 249
        -- upvalues: HostPanelToggleValue (copy), LiveServerVisibilityMode (copy)
        local t16 = {}

        for v28, v29 in p4 do
            t16[v28] = v29
        end

        t16.store = p3
        t16.Teams = p3.Game.teams
        t16.QueueType = p3.Game.queueType

        local customMatch = p3.Game.customMatch

        t16.HostUserId = if customMatch ~= nil then customMatch.hostUserId else customMatch

        local customMatch2 = p3.Game.customMatch

        t16.CustomMatchJoinCode = if customMatch2 ~= nil then customMatch2.joinCode else customMatch2
        t16.VisibilityMode = if p3.CustomMatch.generalToggles.GameVisibilityMode == HostPanelToggleValue.ON then LiveServerVisibilityMode.PUBLIC else LiveServerVisibilityMode.PRIVATE

        return t16
    end)(v27)
}
