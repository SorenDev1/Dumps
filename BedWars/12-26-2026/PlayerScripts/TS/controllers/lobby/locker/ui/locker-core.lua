-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local DeviceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").DeviceUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local AchievementUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "achievement", "achievement-util").AchievementUtil
local getConsumableMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "consumable", "consumable-type-meta").getConsumableMeta
local Consumable = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "consumable", "consumable-types").Consumable
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "item-skin", "item-skin-meta")
local getItemSkinDisplayName, getItemSkinMeta = v2.getItemSkinDisplayName, v2.getItemSkinMeta
local BadgeType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "badge", "badge-type").BadgeType
local BedBreakEffectMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "bed-break-effect", "bed-break-effect-meta").BedBreakEffectMeta
local BedBreakEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "bed-break-effect", "bed-break-effect-type").BedBreakEffectType
local EmoteMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-meta").EmoteMeta
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local KillEffectMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "kill-effect", "kill-effect-meta").KillEffectMeta
local KillEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "kill-effect", "kill-effect-type").KillEffectType
local LobbyGadgetMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "lobby-gadget", "lobby-gadget-meta").LobbyGadgetMeta
local LobbyGadgetType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "lobby-gadget", "lobby-gadget-type").LobbyGadgetType
local getLobbyGadgetImage = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "lobby-gadget", "lobby-gadget-utils").getLobbyGadgetImage
local LockerItemCategory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "locker-item-types").LockerItemCategory
local LockerTab = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "locker-tab").LockerTab
local TitleMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "title", "title-meta").TitleMeta
local TitleType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "title", "title-type").TitleType
local WinEffectMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "win-effect", "win-effect-meta").WinEffectMeta
local WinEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "win-effect", "win-effect-type").WinEffectType
local CollectionCore = RuntimeLib.import(script, script.Parent.Parent.Parent, "collection", "collection-core").CollectionCore
local LockerConstants = RuntimeLib.import(script, script.Parent.Parent, "locker-constants").LockerConstants
local LockerEmoteItemsGrid = RuntimeLib.import(script, script.Parent, "emote", "locker-emote-items-grid").LockerEmoteItemsGrid
local LockerEmoteRadialWheel = RuntimeLib.import(script, script.Parent, "emote", "locker-emote-radial-wheel").LockerEmoteRadialWheel
local LockerItemsGrid = RuntimeLib.import(script, script.Parent, "locker-items-grid").LockerItemsGrid
local LockerTabList = RuntimeLib.import(script, script.Parent, "locker-tab-list").LockerTabList
local LockerUtil = RuntimeLib.import(script, script.Parent, "locker-util").LockerUtil
local LockerShowcase = RuntimeLib.import(script, script.Parent, "showcase", "locker-showcase").LockerShowcase

local function v3(p1, p2) -- line: 39
    -- upvalues: DeviceUtil (copy), KnitClient (copy), v1 (copy), src (copy), ClientStore (copy), AchievementUtil (copy), getConsumableMeta (copy), Consumable (copy), getItemSkinDisplayName (copy), getItemSkinMeta (copy), BadgeType (copy), BedBreakEffectMeta (copy), BedBreakEffectType (copy), EmoteMeta (copy), EmoteType (copy), KillEffectMeta (copy), KillEffectType (copy), LobbyGadgetMeta (copy), LobbyGadgetType (copy), getLobbyGadgetImage (copy), LockerItemCategory (copy), LockerTab (copy), TitleMeta (copy), TitleType (copy), WinEffectMeta (copy), WinEffectType (copy), CollectionCore (copy), LockerConstants (copy), LockerEmoteItemsGrid (copy), LockerEmoteRadialWheel (copy), LockerItemsGrid (copy), LockerTabList (copy), LockerUtil (copy), LockerShowcase (copy)
    local useState, useEffect, _ = p2.useState, p2.useEffect, p2.useValue
    local v4, v5 = useState(p1.InitialTab or LockerTab.COLLECTION)
    local v6, v7 = useState(1)
    local v8, v9 = useState(nil)
    local v10, v11 = useState(nil)
    local v12, v13 = useState(if DeviceUtil.isHoarceKat() then v4 else nil)
    local v14 = if LockerUtil.isPreviewTab(v4) then 0.45 else 0.25
    local v15 = if DeviceUtil.isSmallScreen() then LockerConstants.TAB_WIDTH_SMALL else LockerConstants.TAB_WIDTH
    local v16 = if DeviceUtil.isSmallScreen() then 30 else 60
    local v17 = #v1.values(LockerTab) * v16 + 80

    local function v18() -- line: 53
        -- upvalues: p1 (copy), v4 (copy), v6 (copy), v10 (copy), v1 (copy), AchievementUtil (copy), getConsumableMeta (copy), Consumable (copy), getItemSkinDisplayName (copy), getItemSkinMeta (copy), BadgeType (copy), BedBreakEffectMeta (copy), BedBreakEffectType (copy), EmoteMeta (copy), EmoteType (copy), KillEffectMeta (copy), KillEffectType (copy), LobbyGadgetMeta (copy), LobbyGadgetType (copy), getLobbyGadgetImage (copy), LockerTab (copy), TitleMeta (copy), TitleType (copy), WinEffectMeta (copy), WinEffectType (copy), LockerUtil (copy)
        if v4 == LockerTab.COLLECTION then
            return nil
        end

        if LockerUtil.isLockerTabRandomized(v4, p1.LockerDto) and LockerUtil.hasRandomCandidate(v4, p1.LockerDto) then
            return LockerUtil.createRandomLockerItemDisplay(v4)
        end

        if v4 == LockerTab.EMOTES then
            local v19 = p1.LockerDto.selectedEmotes[v6] or EmoteType.NONE
            local v20 = EmoteMeta[v19]
            local t1 = {
                name = v20.name
            }
            local image = v20.image

            t1.imageId = if image == nil then "" else image
            t1.itemEnum = v19
            t1.lockerTab = v4
            t1.none = v19 == EmoteType.NONE

            return t1
        end

        if v4 == LockerTab.KILL_EFFECTS then
            local v21 = KillEffectMeta[p1.LockerDto.selectedKillEffect]
            local t2 = {
                name = v21.name
            }
            local image = v21.image

            t2.imageId = if image == nil then "" else image
            t2.itemEnum = p1.LockerDto.selectedKillEffect
            t2.lockerTab = v4
            t2.none = p1.LockerDto.selectedKillEffect == KillEffectType.NONE

            return t2
        end

        if v4 == LockerTab.WIN_EFFECTS then
            local v22 = WinEffectMeta[p1.LockerDto.selectedWinEffect]
            local t3 = {
                name = v22.name
            }
            local image = v22.image

            t3.imageId = if image == nil then "" else image
            t3.itemEnum = p1.LockerDto.selectedWinEffect
            t3.lockerTab = v4
            t3.none = p1.LockerDto.selectedWinEffect == WinEffectType.NONE

            return t3
        end

        if v4 == LockerTab.TITLES then
            local v23 = TitleMeta[p1.LockerDto.selectedTitle]
            local name = v23.name

            if name == nil then
                name = v23.text
            end

            local t4 = {
                name = name,
                imageId = "",
                itemEnum = p1.LockerDto.selectedTitle,
                lockerTab = v4
            }

            t4.none = p1.LockerDto.selectedTitle == TitleType.NONE

            return t4
        end

        if v4 == LockerTab.LOBBY_GADGETS or v4 == LockerTab.PETS then
            local v24 = if v4 == LockerTab.PETS then p1.LockerDto.selectedPet else p1.LockerDto.selectedLobbyGadget
            local t5 = {
                name = LobbyGadgetMeta[v24].name
            }
            local v25 = getLobbyGadgetImage(v24)

            t5.imageId = if v25 == nil then "" else v25
            t5.itemEnum = v24
            t5.lockerTab = v4
            t5.none = v24 == LobbyGadgetType.NONE

            return t5
        end

        if v4 == LockerTab.CONSUMABLES then
            local v26 = v1.values(Consumable)
            local v27 = v10

            if v10 ~= nil then
                v27 = v10.itemEnum
            end

            if v27 == nil or (table.find(v26, v27) or 0) - 1 == -1 then
                return nil
            end

            local v28 = getConsumableMeta(v27)
            local t6 = {
                name = v28.displayName,
                imageId = v28.image,
                itemEnum = v27
            }

            t6.consumableId = if v10 ~= nil then v10.consumableId else v10
            t6.lockerTab = v4

            return t6
        end

        if v4 == LockerTab.BREAK_BED_EFFECTS then
            local v30 = BedBreakEffectMeta[p1.LockerDto.selectedBreakBedEffect]
            local t7 = {}

            t7.name = if v30 == nil then v30 else v30.name

            if v30 ~= nil then
                v30 = v30.image
            end

            t7.imageId = if v30 == nil then "" else v30
            t7.itemEnum = p1.LockerDto.selectedBreakBedEffect
            t7.lockerTab = v4
            t7.none = p1.LockerDto.selectedBreakBedEffect == BedBreakEffectType.NONE

            return t7
        end

        if v4 == LockerTab.BADGES then
            local v31 = p1.LockerDto.featuredBadges[1]

            if v31 == BadgeType.NONE then
                return {
                    name = "None",
                    imageId = "",
                    none = true,
                    itemEnum = BadgeType.NONE,
                    lockerTab = v4
                }
            end

            local v32 = AchievementUtil.getMeta(v31)
            local v33 = if v32 == nil then v32 else v32.title

            if v33 == nil then
                v33 = ""
            end

            local t8 = {}

            t8.name = v33

            if v32 ~= nil then
                local goal = v32.goal

                if goal ~= nil then
                    goal = goal.value
                end

                v32 = v32.description(goal)
            end

            t8.description = if v32 == nil then "" else v32
            t8.imageId = ""
            t8.itemEnum = p1.LockerDto.featuredBadges[1]
            t8.lockerTab = v4

            return t8
        end

        if v4 ~= LockerTab.BED_SKIN then
            return
        end

        if not p1.LockerDto.bedSkin then
            return {
                name = "None",
                imageId = "",
                itemEnum = "none",
                none = true,
                lockerTab = v4
            }
        end

        local v34 = getItemSkinMeta(p1.LockerDto.bedSkin)
        local t9 = {
            name = getItemSkinDisplayName(p1.LockerDto.bedSkin)
        }
        local renderImage = v34.renderImage

        t9.imageId = if renderImage == nil then "" else renderImage
        t9.itemEnum = p1.LockerDto.bedSkin
        t9.lockerTab = v4

        return t9
    end

    local v35 = if v4 == LockerTab.CONSUMABLES then nil else v18()

    useEffect(function() -- line: 257
        -- upvalues: p1 (copy), v4 (copy), v9 (copy), v11 (copy), v12 (copy), v18 (copy), LockerTab (copy), LockerUtil (copy)
        if v4 == LockerTab.COLLECTION then
            v9(nil)
        else
            v9(LockerUtil.buildElementGrid(v4, p1.LockerDto, p1.ConsumableInventory, nil, true, v12 == v4))
        end

        v11(v18())
    end, {
        v4,
        p1.LockerDto,
        p1.ConsumableInventory,
        v12
    })
    useEffect(function() -- line: 265
        -- upvalues: v4 (copy), v13 (copy), DeviceUtil (copy), KnitClient (copy), LockerItemCategory (copy), LockerTab (copy)
        if not DeviceUtil.isHoarceKat() then
            v13(nil)

            if v4 == LockerTab.BREAK_BED_EFFECTS then
                KnitClient.Controllers.LockerController:getLockerCategoryItems(LockerItemCategory.BED_BREAK_EFFECT)
                KnitClient.Controllers.LockerController:getEquippedLockerItem(LockerItemCategory.BED_BREAK_EFFECT)
            elseif v4 == LockerTab.EMOTES then
                KnitClient.Controllers.LockerController:getLockerCategoryItems(LockerItemCategory.EMOTE)
                KnitClient.Controllers.LockerController:getEquippedLockerItem(LockerItemCategory.EMOTE)
            elseif v4 == LockerTab.KILL_EFFECTS then
                KnitClient.Controllers.LockerController:getLockerCategoryItems(LockerItemCategory.KILL_EFFECT)
                KnitClient.Controllers.LockerController:getEquippedLockerItem(LockerItemCategory.KILL_EFFECT)
            elseif v4 == LockerTab.LOBBY_GADGETS then
                KnitClient.Controllers.LockerController:getLockerCategoryItems(LockerItemCategory.LOBBY_GADGET)
                KnitClient.Controllers.LockerController:getEquippedLockerItem(LockerItemCategory.LOBBY_GADGET)
            elseif v4 == LockerTab.PETS then
                KnitClient.Controllers.LockerController:getLockerCategoryItems(LockerItemCategory.PET)
                KnitClient.Controllers.LockerController:getEquippedLockerItem(LockerItemCategory.PET)
            elseif v4 == LockerTab.TITLES then
                KnitClient.Controllers.LockerController:getLockerCategoryItems(LockerItemCategory.TITLE)
                KnitClient.Controllers.LockerController:getEquippedLockerItem(LockerItemCategory.TITLE)
            elseif v4 == LockerTab.WIN_EFFECTS then
                KnitClient.Controllers.LockerController:getLockerCategoryItems(LockerItemCategory.WIN_EFFECT)
                KnitClient.Controllers.LockerController:getEquippedLockerItem(LockerItemCategory.WIN_EFFECT)
            elseif v4 == LockerTab.BADGES then
                KnitClient.Controllers.LockerController:getLockerCategoryItems(LockerItemCategory.BADGE)
                KnitClient.Controllers.LockerController:getEquippedLockerItem(LockerItemCategory.BADGE)
            elseif v4 == LockerTab.BED_SKIN then
                KnitClient.Controllers.LockerController:getLockerCategoryItems(LockerItemCategory.BED_SKIN)
                KnitClient.Controllers.LockerController:getEquippedLockerItem(LockerItemCategory.BED_SKIN)
            elseif v4 == LockerTab.COLLECTION then
                KnitClient.Controllers.LockerController:getLockerCategoryItems(LockerItemCategory.ITEM_SKIN)

                local t10 = {
                    LockerItemCategory.TITLE,
                    LockerItemCategory.EMOTE,
                    LockerItemCategory.KILL_EFFECT,
                    LockerItemCategory.WIN_EFFECT,
                    LockerItemCategory.BED_BREAK_EFFECT,
                    LockerItemCategory.LOBBY_GADGET,
                    LockerItemCategory.PET,
                    LockerItemCategory.BED_SKIN,
                    LockerItemCategory.BADGE,
                    LockerItemCategory.ITEM_SKIN
                }

                local function v37(p3) -- line: 321
                    -- upvalues: KnitClient (copy)
                    KnitClient.Controllers.LockerController:getEquippedLockerItem(p3)
                end

                for v38, v39 in t10 do
                    local _ = v38 - 1

                    KnitClient.Controllers.LockerController:getEquippedLockerItem(v39)
                end
            end
        end

        v13(v4)
    end, { v4 })
    useEffect(function() -- line: 333
        -- upvalues: v11 (copy), v18 (copy)
        v11(v18())
    end, { v6 })
    useEffect(function() -- line: 336
        -- upvalues: v4 (copy), v10 (copy), DeviceUtil (copy), LockerUtil (copy)
        if DeviceUtil.isHoarceKat() then
            return nil
        end

        local v40 = false

        task.defer(function() -- line: 342
            -- upvalues: v40 (ref), v4 (copy), v10 (copy), LockerUtil (copy)
            if not v40 then
                LockerUtil.previewElement(v10, v4)
            end
        end)

        return function() -- line: 347
            -- upvalues: v40 (ref)
            v40 = true
        end
    end, { v10, v4 })
    useEffect(function() -- line: 352
        -- upvalues: p1 (copy), v4 (copy), v5 (copy), LockerTab (copy)
        if p1.FullScreenData.BackButton.ShouldShowBackButton and v4 ~= LockerTab.COLLECTION then
            v5(LockerTab.COLLECTION)
        end
    end, { p1.FullScreenData.BackButton.BackButtonClickCount })

    local t11 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        AnchorPoint = Vector2.new(0, 0),
        Position = UDim2.fromScale(0, 0)
    }
    local t12 = {}
    local v41 = #t12
    local v42 = v4 == LockerTab.COLLECTION and src.createElement(CollectionCore, {
        SetShouldShowBackButton = p1.FullScreenData.BackButton.SetShouldShowBackButton,
        BackButtonClickCount = p1.FullScreenData.BackButton.BackButtonClickCount,
        SelectedEmotes = p1.LockerDto.selectedEmotes,
        RandomSelectionsLoading = p1.RandomSelectionsLoading,
        OnLockerItemClick = function(_, p5) -- OnLockerItemClick | line: 370
            -- upvalues: p1 (copy), v5 (copy)
            if p5 then
                p1.FullScreenData.BackButton.SetShouldShowBackButton(true)
                v5(p5)
            end
        end
    })

    if v42 then
        t12[v41 + 1] = v42
    end

    local v43 = #t12

    if v8 then
        local t14 = {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5)
        }
        local t15 = {}
        local t18 = {
            src.createElement("UIPadding", {
                PaddingLeft = UDim.new(0, DeviceUtil.isSmallScreen() and 20 or 40),
                PaddingRight = UDim.new(0, DeviceUtil.isSmallScreen() and 20 or 40),
                PaddingTop = UDim.new(0, 60),
                PaddingBottom = UDim.new(0, DeviceUtil.isSmallScreen() and 30 or 60)
            }),
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0.01, 0)
            }),
            src.createElement(LockerTabList, {
                Size = UDim2.new(0, v15, 1, 0),
                Tab = v4,
                ButtonHeight = v16,
                CanvasHeight = v17,
                ChangeTab = function(p6) -- ChangeTab | line: 408
                    -- upvalues: v4 (copy), v5 (copy), v9 (copy)
                    if p6 ~= v4 then
                        v9({})
                        v5(p6)
                    end
                end
            })
        }

        for v46, v47 in t18 do
            t15[v46] = v47
        end

        local v48 = #t15
        local v49 = v4 == LockerTab.EMOTES and src.createElement(LockerEmoteRadialWheel, {
            LayoutOrder = 3,
            Size = UDim2.new(0.45, -(v15 / 2), 1, 0),
            SelectedEmotes = p1.LockerDto.selectedEmotes,
            SetSelectedSlot = function(p7) -- SetSelectedSlot | line: 421
                -- upvalues: v7 (copy)
                v7(p7)
            end,
            Element = v10
        })

        if v49 then
            t15[v48 + 1] = v49
        end

        local v50 = #t15
        local v51 = v4 == LockerTab.EMOTES and src.createElement(LockerEmoteItemsGrid, {
            LayoutOrder = 1,
            Size = UDim2.new(0.54, -(v15 / 2), 1, 0),
            Tab = v4,
            MinSize = Vector2.new(0, 400),
            MaxSize = Vector2.new(1e999, 1e999),
            Elements = v8,
            SelectedElement = v10,
            EquippedElement = v35,
            SelectedSlot = v6,
            SetElement = v11,
            OnSelectionChange = function(p8, p9) -- OnSelectionChange | line: 441
                -- upvalues: v11 (copy), DeviceUtil (copy), KnitClient (copy), ClientStore (copy), LockerUtil (copy)
                if DeviceUtil.isHoarceKat() then
                    ClientStore:dispatch({
                        type = "LockerSetEmote",
                        emote = p8,
                        slot = p9
                    })
                else
                    local v52 = LockerUtil.createLockerItemDisplay({
                        emote = p8
                    })

                    KnitClient.Controllers.LockerController:setEmote(p8, p9)
                    v11(v52)
                end
            end
        })

        if v51 then
            t15[v50 + 1] = v51
        end

        local v53 = #t15
        local v54 = v4 ~= LockerTab.EMOTES and src.createElement(LockerShowcase, {
            LayoutOrder = 3,
            Size = UDim2.new(v14, -(v15 / 2), 1, 0),
            Element = v10,
            Tab = v4,
            RebuildElements = function() -- RebuildElements | line: 465
                -- upvalues: p1 (copy), v4 (copy), v9 (copy), v12 (copy), LockerUtil (copy)
                v9(LockerUtil.buildElementGrid(v4, p1.LockerDto, p1.ConsumableInventory, nil, true, v12 == v4))
            end
        })

        if v54 then
            t15[v53 + 1] = v54
        end

        local v55 = #t15
        local v56 = v4 ~= LockerTab.EMOTES and src.createElement(LockerItemsGrid, {
            LayoutOrder = 1,
            Size = UDim2.new(1 - v14 - 0.01, -(v15 / 2), 1, 0),
            Tab = v4,
            ConsumableInventory = p1.ConsumableInventory,
            MinSize = Vector2.new(0, 400),
            MaxSize = Vector2.new(1e999, 1e999),
            Elements = v8,
            SelectedElement = v10,
            EquippedElement = v35,
            SetElement = v11
        })

        if v56 then
            t15[v55 + 1] = v56
        end

        v8 = src.createElement("Frame", t14, t15)
    end

    if v8 then
        t12[v43 + 1] = v8
    end

    return src.createElement("Frame", t11, t12)
end

return {
    LockerCore = src2.new(src)(v3)
}
