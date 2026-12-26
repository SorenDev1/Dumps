-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, ColorUtil, DeviceUtil, ElementGrid = out.AudioCategory, out.ColorUtil, out.DeviceUtil, out.ElementGrid
local Empty, GridElement, AudioManager = out.Empty, out.GridElement, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local AchievementIcon = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "achievements", "ui", "achievement-icon").AchievementIcon
local EmoteShowcase = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "battle-pass", "ui", "RewardShowcase", "emote-showcase").EmoteShowcase
local LobbyTitle = RuntimeLib.import(script, script.Parent.Parent.Parent, "title", "ui", "lobby-title").LobbyTitle
local v2 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "screen-space")
local AutoCompleteSearchbar = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "components", "auto-complete-searchbar").AutoCompleteSearchbar
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local getConsumableMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "consumable", "consumable-type-meta").getConsumableMeta
local BadgeType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "badge", "badge-type").BadgeType
local EmoteMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-meta").EmoteMeta
local LockerItemCategory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "locker-item-types").LockerItemCategory
local LockerTab = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "locker-tab").LockerTab
local TitleMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "title", "title-meta").TitleMeta
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local LockerConstants = RuntimeLib.import(script, script.Parent.Parent, "locker-constants").LockerConstants
local v3 = RuntimeLib.import(script, script.Parent, "locker-catalog-grid")
local createLockerCatalogGridSlots, LockerCatalogGridPlaceholder = v3.createLockerCatalogGridSlots, v3.LockerCatalogGridPlaceholder
local v4 = RuntimeLib.import(script, script.Parent, "locker-catalog-filter")
local LockerCatalogFilterDropdown, matchesLockerCatalogFilter = v4.LockerCatalogFilterDropdown, v4.matchesLockerCatalogFilter
local LockerEquippedOverlay = RuntimeLib.import(script, script.Parent, "locker-equipped-overlay").LockerEquippedOverlay
local LockerUnownedOverlay = RuntimeLib.import(script, script.Parent, "locker-unowned-overlay").LockerUnownedOverlay
local LockerUtil = RuntimeLib.import(script, script.Parent, "locker-util").LockerUtil

local function getRandomSelectionData(p1, p2) -- line: 39
    -- upvalues: LockerItemCategory (copy), LockerTab (copy)
    if p1 == LockerTab.KILL_EFFECTS then
        return {
            category = LockerItemCategory.KILL_EFFECT,
            randomized = p2
        }
    end

    if p1 == LockerTab.WIN_EFFECTS then
        return {
            category = LockerItemCategory.WIN_EFFECT,
            randomized = p2
        }
    end

    if p1 == LockerTab.BREAK_BED_EFFECTS then
        return {
            category = LockerItemCategory.BED_BREAK_EFFECT,
            randomized = p2
        }
    end

    if p1 == LockerTab.BED_SKIN then
        return {
            category = LockerItemCategory.BED_SKIN,
            randomized = p2
        }
    end
end

local function v5(p3, p4) -- line: 65
    -- upvalues: AudioCategory (copy), ColorUtil (copy), DeviceUtil (copy), ElementGrid (copy), Empty (copy), GridElement (copy), AudioManager (copy), KnitClient (copy), v1 (copy), src (copy), AchievementIcon (copy), EmoteShowcase (copy), LobbyTitle (copy), v2 (copy), AutoCompleteSearchbar (copy), ClientStore (copy), getConsumableMeta (copy), BadgeType (copy), EmoteMeta (copy), LockerTab (copy), TitleMeta (copy), GameSound (copy), Theme (copy), LockerConstants (copy), createLockerCatalogGridSlots (copy), LockerCatalogGridPlaceholder (copy), LockerCatalogFilterDropdown (copy), matchesLockerCatalogFilter (copy), LockerEquippedOverlay (copy), LockerUnownedOverlay (copy), LockerUtil (copy), getRandomSelectionData (copy)
    local useState, useEffect, useMemo = p4.useState, p4.useEffect, p4.useMemo
    local v6, v7 = useState(p3.Elements)
    local v8, v9 = useState("")
    local all, all2 = useState("all")

    useEffect(function() -- line: 72
        -- upvalues: p3 (copy), v7 (copy), v9 (copy), all2 (copy)
        v7(p3.Elements)
        v9("")
        all2("all")
    end, { p3.Elements })

    local v10 = if DeviceUtil.isSmallScreen() then LockerConstants.SEARCH_BAR_HEIGHT_SMALL else LockerConstants.SEARCH_BAR_HEIGHT
    local SearchBarPadding = p3.SearchBarPadding

    if SearchBarPadding == nil then
        SearchBarPadding = 13
    end

    local Elements = p3.Elements

    local function v11(p5) -- line: 84
        return p5.owned == false
    end

    local t1 = {}
    local n1 = 0

    for v12, v13 in Elements do
        local _ = v12 - 1

        if v13.owned == false == true then
            n1 += 1
            t1[n1] = v13
        end
    end

    local v14 = #t1
    local v15 = LockerUtil.isPreviewTab(p3.Tab)
    local v16, v17

    if DeviceUtil.isSmallScreen() then
        v16 = 70
        v17 = 70
    else
        v17 = if v15 then v2.ViewSizeX() * 0.55 / 5.5 else v2.ViewSizeX() * 0.75 / 5.5
        v16 = v17
    end

    if p3.Tab == LockerTab.TITLES then
        v16 = v17 / 2
    end

    local v18 = {}
    local v19 = useMemo(function() -- line: 104
        -- upvalues: p3 (copy), v6 (copy), v8 (copy), all (copy), SearchBarPadding (ref), v15 (copy), v16 (ref), v18 (ref), v10 (copy), AudioCategory (copy), ColorUtil (copy), DeviceUtil (copy), ElementGrid (copy), Empty (copy), GridElement (copy), AudioManager (copy), KnitClient (copy), v1 (copy), src (copy), AchievementIcon (copy), EmoteShowcase (copy), LobbyTitle (copy), ClientStore (copy), getConsumableMeta (copy), BadgeType (copy), EmoteMeta (copy), LockerTab (copy), GameSound (copy), Theme (copy), LockerConstants (copy), createLockerCatalogGridSlots (copy), LockerCatalogGridPlaceholder (copy), matchesLockerCatalogFilter (copy), LockerEquippedOverlay (copy), LockerUnownedOverlay (copy), LockerUtil (copy), getRandomSelectionData (copy)
        local t2 = {}
        local n2 = 0

        for v20, v21 in v6 do
            local _ = v20 - 1

            if matchesLockerCatalogFilter(v21.owned ~= false, v21.availabilityStatus, all) == true then
                n2 += 1
                t2[n2] = v21
            end
        end

        if p3.Tab == LockerTab.CONSUMABLES then
            local function v22(p6, p7) -- line: 121
                -- upvalues: getConsumableMeta (copy)
                local itemEnum = p7.itemEnum
                local displayInLocker = getConsumableMeta(itemEnum).displayInLocker

                if displayInLocker ~= nil then
                    displayInLocker = displayInLocker.merge
                end

                local v23 = not not displayInLocker
                local v24

                for v25, v26 in p6 do
                    local _ = v25 - 1

                    if v26.id == itemEnum == true then
                        v24 = v26
                        break
                    end

                    v24 = nil
                end

                if v24 and v23 then
                    local amount = v24.amount

                    if amount == nil then
                        amount = 0
                    end

                    v24.amount = amount + 1

                    return p6
                end

                local t3 = {
                    id = if v23 then itemEnum else p7.consumableId,
                    imageId = p7.imageId,
                    alt = p7.name,
                    altFont = Enum.Font.Roboto,
                    altFontWeight = Enum.FontWeight.Bold,
                    altColor = Color3.fromRGB(255, 255, 255)
                }
                local amount = p7.amount

                t3.amount = if amount == nil then 1 else amount
                t3.expireTime = p7.expireTime
                t3.lockerItem = p7
                table.insert(p6, t3)

                return p6
            end

            local v27 = {}

            for i = 1, #t2 do
                v27 = v22(v27, t2[i], i - 1, t2)
            end

            v18 = v27
        else
            local function v28(p8) -- line: 179
                return {
                    id = p8.itemEnum,
                    imageId = p8.imageId,
                    alt = p8.name,
                    altFont = Enum.Font.Roboto,
                    altFontWeight = Enum.FontWeight.Bold,
                    altColor = Color3.fromRGB(255, 255, 255),
                    lockerItem = p8
                }
            end

            local v30 = table.create(#t2)

            for v31, v32 in t2 do
                v30[v31] = v28(v32, v31 - 1, t2)
            end

            v18 = v30
        end

        local function v33(p9) -- line: 198
            -- upvalues: p3 (copy), DeviceUtil (copy), KnitClient (copy), v1 (copy), ClientStore (copy), getConsumableMeta (copy), LockerTab (copy), getRandomSelectionData (copy)
            local v34 = getRandomSelectionData(p3.Tab, p9 == "random")

            if p9 == "random" then
                if v34 then
                    if DeviceUtil.isHoarceKat() then
                        ClientStore:dispatch({
                            type = "LockerSetRandomSelection",
                            selection = v34
                        })
                    else
                        KnitClient.Controllers.LockerController:setRandomLockerSelection(v34)
                    end
                end

                return nil
            end

            if DeviceUtil.isHoarceKat() and v34 then
                ClientStore:dispatch({
                    type = "LockerSetRandomSelection",
                    selection = v34
                })
            end

            if p3.Tab == LockerTab.KILL_EFFECTS then
                if DeviceUtil.isHoarceKat() then
                    ClientStore:dispatch({
                        type = "LockerSetKillEffect",
                        killEffect = p9
                    })
                else
                    KnitClient.Controllers.LockerController:setKillEffect(p9)
                end
            elseif p3.Tab == LockerTab.WIN_EFFECTS then
                if DeviceUtil.isHoarceKat() then
                    ClientStore:dispatch({
                        type = "LockerSetWinEffect",
                        winEffect = p9
                    })
                else
                    KnitClient.Controllers.LockerController:setWinEffect(p9)
                end
            elseif p3.Tab == LockerTab.TITLES then
                if DeviceUtil.isHoarceKat() then
                    ClientStore:dispatch({
                        type = "LockerSetTitle",
                        title = p9
                    })
                else
                    KnitClient.Controllers.LockerController:setTitle(p9)
                end
            elseif p3.Tab == LockerTab.LOBBY_GADGETS then
                if DeviceUtil.isHoarceKat() then
                    ClientStore:dispatch({
                        type = "LockerSetLobbyGadget",
                        lobbyGadget = p9
                    })
                else
                    KnitClient.Controllers.LockerController:setLobbyGadget(p9)
                end
            elseif p3.Tab == LockerTab.PETS then
                if DeviceUtil.isHoarceKat() then
                    ClientStore:dispatch({
                        type = "LockerSetPet",
                        pet = p9
                    })
                else
                    KnitClient.Controllers.LockerController:setPet(p9)
                end
            elseif p3.Tab == LockerTab.CONSUMABLES then
                local v35

                for v36, v37 in (v1.entries(p3.ConsumableInventory)) do
                    local _ = v36 - 1
                    local _ = v37[1]
                    local v38 = v37[2]

                    if (v38.consumable == p9 or v38.id == p9) == true then
                        v35 = v37
                        break
                    end

                    v35 = nil
                end

                if v35 == nil then
                    return nil
                end

                local _ = v35[1]
                local v40 = getConsumableMeta(v35[2].consumable)

                if not v40 then
                    return nil
                end

                local v41

                for v42, v43 in p3.Elements do
                    local _ = v42 - 1
                    local displayInLocker = v40.displayInLocker

                    if displayInLocker ~= nil then
                        displayInLocker = displayInLocker.merge
                    end

                    if (if displayInLocker or v40.mergeInventory then v43.itemEnum == p9 else v43.consumableId == p9) == true then
                        v41 = v43
                        break
                    end

                    v41 = nil
                end

                if v41 then
                    p3.SetElement(v41)
                end
            elseif p3.Tab == LockerTab.BREAK_BED_EFFECTS then
                if DeviceUtil.isHoarceKat() then
                    ClientStore:dispatch({
                        type = "LockerSetBreakBedEffect",
                        breakBedEffect = p9
                    })
                else
                    KnitClient.Controllers.LockerController:setBreakBedEffect(p9)
                end
            elseif p3.Tab == LockerTab.BADGES then
                if DeviceUtil.isHoarceKat() then
                    ClientStore:dispatch({
                        type = "LockerSetFeaturedBadge",
                        badge = p9
                    })
                else
                    KnitClient.Controllers.LockerController:setFeaturedBadge(p9)
                end
            elseif p3.Tab == LockerTab.BED_SKIN then
                local v44 = if p9 == "none" then nil else p9

                if DeviceUtil.isHoarceKat() then
                    ClientStore:dispatch({
                        type = "LockerSetBedSkin",
                        bedSkin = p9
                    })
                else
                    KnitClient.Controllers.LockerController:setBedSkin(v44)
                end
            end
        end

        local v45 = if not DeviceUtil.isSmallScreen() then 5 elseif v15 then 3 else 4
        local v46 = v18
        local v47 = createLockerCatalogGridSlots(v46, function(p10) -- line: 350
            return p10.lockerItem.owned ~= false
        end, v45, all == "all")
        local n3 = -1

        for v48, v49 in v47 do
            local _ = v48 - 1
            local v50 = v49.kind == "item"

            if v50 then
                local id = v49.item.id
                local SelectedElement = p3.SelectedElement

                if SelectedElement ~= nil then
                    SelectedElement = SelectedElement.itemEnum
                end

                v50 = id == SelectedElement

                if not v50 then
                    local id = v49.item.id
                    local SelectedElement = p3.SelectedElement

                    if SelectedElement ~= nil then
                        SelectedElement = SelectedElement.consumableId
                    end

                    v50 = id == SelectedElement
                end
            end

            if v50 == true then
                n3 = v48 - 1
                break
            end

            n3 = -1
        end

        local function v51(p11) -- line: 384
            if p11.kind == "item" then
                return string.lower(p11.item.alt) ~= "none"
            end

            return false
        end

        local n4 = -1

        for v52, v53 in v47 do
            local _ = v52 - 1

            if (v53.kind == "item" and string.lower(v53.item.alt) ~= "none") == true then
                n4 = v52 - 1
                break
            end
        end

        local v54 = if not (n3 >= 0 and n3 < LockerConstants.LAZY_LOAD_INITIAL_ITEM_COUNT) then math.max(n4, 0) else n3

        local function v55(p12, p13) -- line: 398
            -- upvalues: v33 (copy), v45 (copy), n3 (ref), v54 (copy), p3 (copy), AudioCategory (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), GridElement (copy), AudioManager (copy), src (copy), AchievementIcon (copy), EmoteShowcase (copy), LobbyTitle (copy), BadgeType (copy), EmoteMeta (copy), LockerTab (copy), GameSound (copy), Theme (copy), LockerConstants (copy), LockerCatalogGridPlaceholder (copy), LockerEquippedOverlay (copy), LockerUnownedOverlay (copy), LockerUtil (copy)
            if p12.kind == "item" then
                local item = p12.item
                local v56 = item.lockerItem.owned == false
                local v57 = item.lockerItem.availabilityStatus == "unobtainable"
                local id = item.id
                local EquippedElement = p3.EquippedElement

                if EquippedElement ~= nil then
                    EquippedElement = EquippedElement.itemEnum
                end

                local v58 = id == EquippedElement

                if not v58 then
                    local id = item.id
                    local EquippedElement = p3.EquippedElement

                    if EquippedElement ~= nil then
                        EquippedElement = EquippedElement.consumableId
                    end

                    v58 = id == EquippedElement
                end

                local v59 = false

                if p3.Tab == LockerTab.EMOTES then
                    local v60 = EmoteMeta[item.id]

                    if v60 ~= nil then
                        v60 = v60.animation
                    end

                    v59 = v60 ~= nil
                end

                local expireTime = item.expireTime

                if expireTime == nil then
                    expireTime = 0
                end

                local v61 = expireTime - os.time()
                local v63 = math.floor(v61 / 3600)
                local v65 = math.floor(v61 / 86400)
                local v66 = if v61 <= 0 then nil
                    elseif v63 < 1 then "Expires SOON"
                    elseif v65 < 1 then "Expires in " .. tostring(v63) .. " hour" .. (if v63 > 1 then "s" else "")
                    else "Expires in " .. tostring((math.floor(v61 / 86400))) .. " day" .. (if v65 > 1 then "s" else "")
                local t4 = {
                    Index = p13,
                    CurrentIndex = if v58 then -1 else n3,
                    Image = item.imageId,
                    ImageButtonProps = {
                        ScaleType = if item.id == LockerUtil.RANDOM_LOCKER_ITEM_ID then Enum.ScaleType.Fit else Enum.ScaleType.Crop,
                        ImageColor3 = if v56 then Color3.fromRGB(145, 145, 145) else ColorUtil.WHITE,
                        ImageTransparency = v56 and 0.25 or 0
                    },
                    TextElement = {
                        ZIndex = 5,
                        Text = if p3.Tab ~= LockerTab.TITLES or item.alt == "None" then item.alt else "",
                        TextColor3 = if v56 then Color3.fromRGB(175, 175, 175) else item.altColor,
                        FontFace = if item.altFont then Font.new(Font.fromEnum(item.altFont).Family, item.altFontWeight or Enum.FontWeight.Regular) else nil,
                        TextStrokeTransparency = item.altStrokeColor == nil and 0.5 or 0,
                        TextStrokeColor3 = item.altStrokeColor or ColorUtil.BLACK,
                        TextSize = if DeviceUtil.isSmallScreen() then LockerConstants.ELEMENT_TEXT_SIZE_SMALL else LockerConstants.ELEMENT_TEXT_SIZE
                    },
                    OnClick = function() -- OnClick | line: 458
                        -- upvalues: item (copy), v56 (copy), v33 (copy), p3 (copy), AudioCategory (copy), AudioManager (copy), GameSound (copy)
                        if p3.ViewOnly then
                            return nil
                        end

                        if v56 then
                            p3.SetElement(item.lockerItem)

                            return nil
                        end

                        local id = item.id
                        local EquippedElement, v69

                        if id == "" then
                            v69 = true
                        elseif id then
                            EquippedElement = p3.EquippedElement

                            if EquippedElement ~= nil then
                                EquippedElement = EquippedElement.itemEnum
                            end

                            v69 = false
                        else
                            v69 = true
                        end

                        if v69 then
                            return
                        end

                        if EquippedElement == item.id then
                            return nil
                        end

                        v33(item.id)
                        AudioManager:playAudio(GameSound.ARMOR_EQUIP, {
                            category = AudioCategory.COSMETICS
                        })
                    end,
                    ViewOnly = p3.ViewOnly,
                    GamepadShouldAutoSelect = p13 == v54
                }
                local t7 = {}
                local v70 = #t7

                v59 = v59 and src.createElement(EmoteShowcase, {
                    Emote = item.id,
                    Transparency = if v56 then 0.55 else nil
                })

                if v59 then
                    t7[v70 + 1] = v59
                end

                local v71 = #t7
                local v72 = p3.Tab == LockerTab.TITLES and src.createElement(Empty, {
                    Size = UDim2.fromScale(0.7, 0.7),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.6)
                }, {
                    src.createElement(LobbyTitle, {
                        TitleType = item.id,
                        TextLabelProps = {
                            ZIndex = 1
                        }
                    })
                })

                if v72 then
                    t7[v71 + 1] = v72
                end

                local v73 = #t7
                local v74 = p3.Tab == LockerTab.BADGES and src.createElement(AchievementIcon, {
                    Simple = true,
                    Id = if item.id == BadgeType.NONE then nil else item.id,
                    Darkened = v56,
                    FrameProps = {
                        ZIndex = -1,
                        Size = UDim2.fromScale(0.8, 0.8),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.fromScale(0.5, 0.5)
                    }
                })

                if v74 then
                    t7[v73 + 1] = v74
                end

                local v75 = #t7
                local v76 = v58 and src.createElement(LockerEquippedOverlay)

                if v76 then
                    t7[v75 + 1] = v76
                end

                local v77 = #t7
                local v78

                if v56 then
                    local availabilityDescription

                    if v57 then
                        availabilityDescription = item.lockerItem.availabilityDescription

                        if availabilityDescription == nil then
                            availabilityDescription = "This reward is no longer obtainable."
                        end
                    end

                    local t10 = {
                        UnobtainableDescription = availabilityDescription
                    }

                    v78 = src.createElement(LockerUnownedOverlay, t10)
                else
                    v78 = v56
                end

                if v78 then
                    t7[v77 + 1] = v78
                end

                local v79 = #t7
                local v80 = item.amount ~= nil and src.createElement(Empty, {
                    BorderSizePixel = 0,
                    Size = UDim2.fromScale(0.2, 0.2),
                    AnchorPoint = Vector2.new(1, 0),
                    Position = UDim2.fromScale(0.95, 0.05)
                }, {
                    src.createElement("UIAspectRatioConstraint", {
                        AspectRatio = 1
                    }),
                    src.createElement("UICorner", {
                        CornerRadius = UDim.new(1, 0)
                    }),
                    src.createElement("TextLabel", {
                        Font = "GothamBold",
                        TextScaled = true,
                        BackgroundTransparency = 1,
                        Size = UDim2.fromScale(1, 1),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.fromScale(0.5, 0.5),
                        Text = "x" .. tostring(item.amount),
                        TextColor3 = Color3.fromRGB(255, 255, 255)
                    }, {
                        src.createElement("UIStroke", {
                            Thickness = 1,
                            Color = Color3.fromRGB(0, 0, 0)
                        })
                    })
                })

                if v80 then
                    t7[v79 + 1] = v80
                end

                local v83 = #t7
                local v84 = v66 ~= nil and src.createFragment({
                    ExpireText = src.createElement(Empty, {
                        BorderSizePixel = 0,
                        Interactable = false,
                        Size = UDim2.fromScale(0.8, 0.2),
                        AnchorPoint = Vector2.new(0.5, 0),
                        Position = UDim2.fromScale(0.5, 0.65)
                    }, {
                        src.createElement("TextLabel", {
                            Font = "GothamBold",
                            TextScaled = true,
                            BackgroundTransparency = 1,
                            Size = UDim2.fromScale(1, 1),
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            Position = UDim2.fromScale(0.5, 0.5),
                            Text = v66,
                            TextColor3 = Theme.textPrimary
                        }, {
                            src.createElement("UIStroke", {
                                Thickness = 1,
                                Color = Color3.fromRGB(0, 0, 0)
                            })
                        })
                    })
                })

                if v84 then
                    t7[v83 + 1] = v84
                end

                return src.createElement(GridElement, t4, t7)
            end

            return src.createElement(LockerCatalogGridPlaceholder, {
                Index = p13,
                ColumnCount = if p12.kind == "divider" then v45 else nil
            })
        end

        local v86 = table.create(#v47)

        for v87, v88 in v47 do
            v86[v87] = v55(v88, v87 - 1, v47)
        end

        local t14 = {
            LazyLoad = {
                LoadThresholdScale = 0.5,
                InitialItemCount = LockerConstants.LAZY_LOAD_INITIAL_ITEM_COUNT,
                ResetKey = p3.Tab .. ":" .. v8 .. ":" .. all
            },
            ElementSize = UDim2.new(if not DeviceUtil.isSmallScreen() then 0.187 elseif v15 then 0.31 else 0.23, 0, 0, v16),
            DefaultElement = n3,
            ScrollingFrameProps = {
                Size = UDim2.new(1, 0, 1, -40),
                Position = UDim2.fromOffset(0, v10 + SearchBarPadding),
                ScrollBarImageColor3 = Color3.fromRGB(255, 255, 255),
                VerticalScrollBarPosition = Enum.VerticalScrollBarPosition.Left
            },
            UIPaddingProps = {
                PaddingLeft = UDim.new(0, 10),
                PaddingTop = UDim.new(0, 2),
                PaddingBottom = UDim.new(0, 65)
            },
            UIGridLayoutProps = {}
        }
        local t15 = {}
        local v89 = #t15

        for v90, v91 in v86 do
            t15[v89 + v90] = v91
        end

        return src.createFragment({
            [p3.Tab .. "List"] = src.createElement(ElementGrid, t14, t15)
        })
    end, {
        v6,
        v8,
        p3.Tab,
        p3.SelectedElement,
        p3.EquippedElement,
        p3.ViewOnly,
        all
    })

    local function v92(p14, p15) -- line: 648
        -- upvalues: p3 (copy)
        if p14 == "" then
            return p3.Elements
        end

        local Elements = p3.Elements
        local t16 = {}
        local n5 = 0

        for v93, v94 in Elements do
            local _ = v93 - 1
            local name = v94.name

            if table.find(p15, name) ~= nil == true then
                n5 += 1
                t16[n5] = v94
            end
        end

        return t16
    end

    local t17 = {
        BackgroundTransparency = 1,
        Size = p3.Size or UDim2.fromScale(1, 1),
        LayoutOrder = p3.LayoutOrder
    }
    local FrameProps = p3.FrameProps

    if FrameProps then
        for v95, v96 in FrameProps do
            t17[v95] = v96
        end
    end

    t17.ClipsDescendants = true

    local t18 = {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 14)
        }),
        src.createElement("UISizeConstraint", {
            MinSize = p3.MinSize,
            MaxSize = p3.MaxSize
        })
    }
    local v97 = #t18
    local t19 = {
        Size = UDim2.new(1, 0, 0, v10)
    }
    local t21 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Center",
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(v14 > 0 and 0.025 or 0.05, 0)
        })
    }
    local v98 = #t21
    local t22 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(v14 > 0 and 0.3 or 0.4, 0, 0, 16)
    }

    if p3.Tab == LockerTab.CONSUMABLES then
        t22.Text = ""
    else
        local SelectedElement = p3.SelectedElement

        if SelectedElement ~= nil then
            SelectedElement = SelectedElement.owned
        end

        local v99 = "<b>" .. (if SelectedElement == false then "Previewing" else "Equipped") .. ":</b> "
        local SelectedElement2 = p3.SelectedElement

        if SelectedElement2 ~= nil then
            SelectedElement2 = SelectedElement2.name
        end

        if SelectedElement2 == nil then
            SelectedElement2 = ""
        end

        t22.Text = v99 .. "<font transparency=\".3\">(" .. SelectedElement2 .. ")</font>"
    end

    t22.TextXAlignment = Enum.TextXAlignment.Left
    t22.TextColor3 = ColorUtil.WHITE
    t22.RichText = true
    t22.Font = Enum.Font.Roboto
    t22.TextSize = DeviceUtil.isSmallScreen() and 18 or 24
    t22.Visible = not p3.ViewOnly
    t22.LayoutOrder = 1
    t21[v98 + 1] = src.createElement("TextLabel", t22)

    local t23 = {
        LayoutOrder = 2,
        Size = UDim2.new(v14 > 0 and 0.45 or 0.55, 0, 1, 0)
    }
    local t24 = {}
    local v100 = #t24
    local t25 = {
        Size = UDim2.new(1, -2, 1, 0),
        Position = UDim2.fromScale(0.5, 0),
        AnchorPoint = Vector2.new(0.5, 0)
    }
    local Elements2 = p3.Elements

    local function v101(p16, p17) -- line: 749
        -- upvalues: p3 (copy), LockerTab (copy), TitleMeta (copy)
        local name = p17.name

        if p3.Tab == LockerTab.TITLES then
            table.insert(p16, {
                key = name,
                aliases = { TitleMeta[p17.itemEnum].text }
            })
        elseif name ~= "" and name then
            table.insert(p16, {
                key = name
            })
        end

        return p16
    end

    local v102 = {}

    for i = 1, #Elements2 do
        v102 = v101(v102, Elements2[i], i - 1, Elements2)
    end

    t25.Items = v102
    t25.InputText = v8

    t25.OnTextChange = function(p18, p19) -- line: 778
        -- upvalues: v7 (copy), v9 (copy), v92 (copy)
        v7((v92(p18, p19)))
        v9(p18)
    end

    t25.PlaceHolderText = "Search " .. tostring(if #v18 == 0 then #p3.Elements else #v18) .. " " .. p3.Tab
    t25.MaxCharLength = 30
    t25.BarColor = ColorUtil.BLACK
    t25.BarTransparency = 0.5
    t24[v100 + 1] = src.createElement(AutoCompleteSearchbar, t25, {
        src.createElement("UIStroke", {
            Transparency = 0.5,
            Thickness = 1,
            Color = ColorUtil.WHITE
        })
    })
    t21[v98 + 2] = src.createElement(Empty, t23, t24)

    local v104 = v14 > 0 and src.createElement(LockerCatalogFilterDropdown, {
        LayoutOrder = 3,
        Filter = all,
        SetFilter = all2,
        Size = UDim2.new(0.2, 0, 1, 0)
    })

    if v104 then
        t21[v98 + 3] = v104
    end

    t18.ListHeader = src.createElement(Empty, t19, t21)
    t18[v97 + 1] = v19

    return src.createFragment({
        Items = src.createElement("Frame", t17, t18)
    })
end

return {
    LockerItemsGrid = src2.new(src)(v5)
}
