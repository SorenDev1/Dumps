-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, TabsComponent = out.DeviceUtil, out.TabsComponent
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BadgeType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "badge", "badge-type").BadgeType
local BedBreakEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "bed-break-effect", "bed-break-effect-type").BedBreakEffectType
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local KillEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "kill-effect", "kill-effect-type").KillEffectType
local LobbyGadgetType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "lobby-gadget", "lobby-gadget-type").LobbyGadgetType
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "locker-tab")
local LockerTab, LockerTabOrder = v2.LockerTab, v2.LockerTabOrder
local TitleType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "title", "title-type").TitleType
local WinEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "win-effect", "win-effect-type").WinEffectType
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local LockerItemsGrid = RuntimeLib.import(script, script.Parent.Parent.Parent, "locker", "ui", "locker-items-grid").LockerItemsGrid
local LockerUtil = RuntimeLib.import(script, script.Parent.Parent.Parent, "locker", "ui", "locker-util").LockerUtil
local PlayerProfileEmpty = RuntimeLib.import(script, script.Parent, "player-profile-empty").PlayerProfileEmpty

local function v3(p1, p2) -- line: 23
    -- upvalues: DeviceUtil (copy), TabsComponent (copy), v1 (copy), src (copy), BadgeType (copy), BedBreakEffectType (copy), EmoteType (copy), KillEffectType (copy), LobbyGadgetType (copy), LockerTab (copy), LockerTabOrder (copy), TitleType (copy), WinEffectType (copy), Theme (copy), LockerItemsGrid (copy), LockerUtil (copy), PlayerProfileEmpty (copy)
    local useState, _ = p2.useState, p2.useEffect
    local t1 = {
        inventory = {},
        record = {}
    }
    local t2 = {
        selectedKillEffect = KillEffectType.NONE,
        killEffects = p1.ProfileData.locker.killEffects,
        selectedEmotes = {
            EmoteType.BED_BREAK
        },
        emotes = p1.ProfileData.locker.emotes,
        selectedTitle = TitleType.NONE,
        titles = p1.ProfileData.locker.titles,
        selectedLobbyGadget = LobbyGadgetType.NONE,
        selectedPet = LobbyGadgetType.NONE,
        lobbyGadgets = p1.ProfileData.locker.lobbyGadgets,
        selectedWinEffect = WinEffectType.NONE,
        winEffects = p1.ProfileData.locker.winEffects,
        selectedBreakBedEffect = BedBreakEffectType.NONE,
        breakBedEffects = p1.ProfileData.locker.breakBedEffect,
        featuredBadges = { BadgeType.NONE },
        badges = {},
        bedSkin = p1.ProfileData.equipped.bedSkin,
        bedSkins = p1.ProfileData.locker.bedSkins,
        itemSkins = {},
        selectedItemSkins = {},
        randomSelections = {
            bedSkin = false,
            killEffect = false,
            winEffect = false,
            bedBreakEffect = false,
            itemSkins = {}
        },
        limitedReward = {}
    }
    local v4, v5 = useState(LockerTab.TITLES)
    local v6, v7 = useState(nil)
    local v8 = LockerUtil.buildElementGrid(v4, t2, nil, true)
    local v9 = if DeviceUtil.isSmallScreen() then 0.14 else 0.1
    local v10 = 1 - v9
    local t3 = {
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Theme.backgroundPrimary
    }
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v11, v12 in FrameProps do
            t3[v11] = v12
        end
    end

    local t4 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    local v13 = #t4
    local t5 = {
        Value = v4
    }
    local v14 = v1.values(LockerTab)

    local function v15(p3) -- line: 90
        -- upvalues: LockerTab (copy), LockerTabOrder (copy)
        return if p3 ~= LockerTab.CONSUMABLES then {
            value = p3,
            text = p3,
            layoutOrder = LockerTabOrder[p3]
        } else nil
    end

    local t6 = {}
    local n1 = 0

    for v16, v17 in v14 do
        local _ = v16 - 1
        local t7 = if v17 == LockerTab.CONSUMABLES then nil else {
            value = v17,
            text = v17,
            layoutOrder = LockerTabOrder[v17]
        }

        if t7 ~= nil then
            n1 += 1
            t6[n1] = t7
        end
    end

    t5.Tabs = t6

    t5.OnChange = function(p4) -- line: 112
        -- upvalues: v5 (copy)
        v5(p4.value)
    end

    t5.FrameProps = {
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        LayoutOrder = 1,
        Size = UDim2.new(1, 0, v9, 0),
        BackgroundColor3 = Theme.backgroundTertiary
    }
    t4[v13 + 1] = src.createElement(TabsComponent, t5, {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0.1, 0),
            PaddingBottom = UDim.new(0.1, 0)
        })
    })

    local v18

    if #v8 == 0 then
        v18 = src.createElement(PlayerProfileEmpty, {
            Size = UDim2.fromScale(1, v10),
            Text = "No " .. string.lower(v4) .. " owned."
        })
    else
        local t8 = {
            Size = UDim2.fromScale(0.95, v10) - UDim2.fromScale(0, 0.1),
            Tab = v4,
            ConsumableInventory = t1.inventory,
            MinSize = Vector2.new(0, 0),
            MaxSize = Vector2.new(1e999, 1e999),
            Elements = v8,
            SelectedElement = v6,
            EquippedElement = nil,
            SetElement = v7,
            LayoutOrder = 2,
            ViewOnly = true,
            SearchBarHeight = if DeviceUtil.isSmallScreen() then 20 else nil,
            SearchBarPadding = if DeviceUtil.isSmallScreen() then 5 else nil
        }

        v18 = src.createElement(LockerItemsGrid, t8)
    end

    t4[v13 + 2] = v18

    return src.createElement("Frame", t3, t4)
end

return {
    PlayerProfileLocker = src2.new(src)(v3)
}
