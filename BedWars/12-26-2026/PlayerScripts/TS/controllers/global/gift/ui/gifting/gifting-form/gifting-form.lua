-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager, ButtonComponent, ColorUtil = out.AudioCategory, out.AudioManager, out.ButtonComponent, out.ColorUtil
local DeviceUtil, DividerComponent, ImageId = out.DeviceUtil, out.DividerComponent, out.ImageId
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, Workspace = services.Players, services.Workspace
local showBundleWarning = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "store", "bundle-confirmation").showBundleWarning
local v1 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "auto-complete-searchbar")
local AutoCompleteSearchbar, SearchbarShowImageFunc = v1.AutoCompleteSearchbar, v1.SearchbarShowImageFunc
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local GiftMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "gift", "gift-meta").GiftMeta
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local MarketplaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "marketplace-util").MarketplaceUtil
local ContentCreatorGiftActions = RuntimeLib.import(script, script.Parent, "content-creator-gift-actions").ContentCreatorGiftActions
local GiftingMessageInput = RuntimeLib.import(script, script.Parent, "gifting-message-input").GiftingMessageInput
local Gift = default2.Client:GetNamespace("Gift")

local function getContentCreatorGiftTokenState() -- line: 31
    -- upvalues: Gift (copy)
    return Gift:WaitFor("GetContentCreatorGiftTokenState"):andThen(function(p1) -- line: 33
        return p1:CallServer()
    end)
end

local function getUserId(p2) -- line: 38
    -- upvalues: RuntimeLib (copy), default (copy), Players (copy)
    local v2, v3 = RuntimeLib.try(function() -- line: 39
        -- upvalues: p2 (copy), RuntimeLib (copy), Players (copy)
        return RuntimeLib.TRY_RETURN, { Players:GetUserIdFromNameAsync(p2) }
    end, function(p3) -- line: 41
        -- upvalues: RuntimeLib (copy), default (copy)
        default.Warn("[GiftingForm] Failed to resolve user ID: " .. tostring(p3))

        return RuntimeLib.TRY_RETURN, { nil }
    end)

    if v2 then
        return unpack(v3)
    end
end

local function v4(p4, p5) -- line: 49
    -- upvalues: RuntimeLib (copy), Flamework (copy), AudioCategory (copy), AudioManager (copy), ButtonComponent (copy), ColorUtil (copy), DeviceUtil (copy), DividerComponent (copy), ImageId (copy), default (copy), src (copy), Players (copy), Workspace (copy), showBundleWarning (copy), AutoCompleteSearchbar (copy), SearchbarShowImageFunc (copy), BedwarsAppIds (copy), GiftMeta (copy), GameSound (copy), Theme (copy), MarketplaceUtil (copy), ContentCreatorGiftActions (copy), GiftingMessageInput (copy), Gift (copy)
    local useState, useEffect, useMemo = p5.useState, p5.useEffect, p5.useMemo
    local v5 = GiftMeta[p4.GiftType]
    local v6, v7 = useState("")
    local v8, v9 = useState("")
    local v10, v11 = useState(v5.price)
    local v12, v13 = useState(nil)
    local v14, v15 = useState(false)
    local v16, v17 = useState(false)
    local v18, v19 = useState(p4.SelectedUser)
    local v20, v21 = useState("")
    local v22

    if v12 ~= nil then
        v22 = false

        for v23, v24 in v12.pendingGifts do
            local _ = v23 - 1

            if v24.giftType == p4.GiftType then
                v22 = true
                break
            end

            v22 = false
        end
    else
        v22 = v12
    end

    local v25 = v22 == true
    local v26 = (if v18 == nil then v18 else v18.userId) ~= nil

    if v26 then
        local v27

        if v12 ~= nil then
            v27 = false

            for v28, v29 in v12.pendingGifts do
                local _ = v28 - 1

                if v29.giftType == p4.GiftType and v29.recipientUserId == v18.userId then
                    v27 = true
                    break
                end

                v27 = false
            end
        else
            v27 = v12
        end

        v26 = v27 == true
    end

    local v30 = (if v12 == nil then v12 else v12.eligible) == true or v25
    local v31 = useMemo(function() -- line: 117
        -- upvalues: v21 (copy), v30 (copy), src (copy), GiftingMessageInput (copy)
        return src.createElement(GiftingMessageInput, {
            LayoutOrder = 4,
            Size = UDim2.fromScale(1, v30 and 0.28 or 0.35),
            SetMessage = v21
        })
    end, { v30 })

    local function v32(_, p7, p8) -- line: 133
        -- upvalues: p4 (copy), v19 (copy)
        if (if p8 == nil then p8 else p8.item) and p8.exactMatch then
            local v33

            for v34, v35 in p4.Players do
                local _ = v34 - 1
                local name = v35.name
                local item = p8.item

                if item ~= nil then
                    item = item.key
                end

                if name == item == true then
                    v33 = v35
                    break
                end

                v33 = nil
            end

            v19(v33)
        elseif p7 then
            v19({
                name = if p7 == nil then p7 else p7.Text
            })
        end
    end

    local v36

    v36 = function(p9, p10) -- line: 175
        -- upvalues: v36 (ref), p4 (copy), v5 (copy), v7 (copy), v9 (copy), v13 (copy), v15 (copy), v17 (copy), v18 (copy), v20 (copy), RuntimeLib (copy), Flamework (copy), AudioManager (copy), default (copy), Players (copy), showBundleWarning (copy), BedwarsAppIds (copy), GameSound (copy), Theme (copy), Gift (copy)
        local v37 = p10

        if p10 == nil then
            v37 = false
        end

        local v38

        if v18 == nil or not (#v18.name > 0) then
            AudioManager:playAudio(GameSound.ERROR_NOTIFICATION)
            v7("")
            v38 = false
            v9("Enter a recipient username before sending this gift.")
        else
            v38 = true
        end

        if not v38 or v18 == nil then
            return nil
        end

        v17(true)
        Gift:WaitFor("SendGift"):andThen(function(p11) -- line: 184
            -- upvalues: v37 (ref), p9 (copy), v36 (ref), p4 (copy), v5 (copy), v7 (copy), v9 (copy), v13 (copy), v15 (copy), v17 (copy), v18 (copy), v20 (copy), RuntimeLib (copy), Flamework (copy), AudioManager (copy), default (copy), Players (copy), showBundleWarning (copy), BedwarsAppIds (copy), GameSound (copy), Theme (copy)
            local userId = v18.userId

            if userId == nil then
                local name = v18.name
                local v39, v40 = RuntimeLib.try(function() -- line: 39
                    -- upvalues: name (copy), RuntimeLib (copy), Players (copy)
                    return RuntimeLib.TRY_RETURN, { Players:GetUserIdFromNameAsync(name) }
                end, function(p12) -- line: 41
                    -- upvalues: RuntimeLib (copy), default (copy)
                    default.Warn("[GiftingForm] Failed to resolve user ID: " .. tostring(p12))

                    return RuntimeLib.TRY_RETURN, { nil }
                end)

                userId = if v39 then unpack(v40) else nil
            end

            if userId ~= nil then
                local v41 = p11:CallServer({
                    username = v18.name,
                    userId = userId,
                    message = v20,
                    giftType = p4.GiftType,
                    giftTokenSource = p9,
                    confirmedGiftWarning = v37
                })

                v17(false)
                v15(false)

                if v41 then
                    if v41.contentCreatorGiftTokenState ~= nil then
                        v13(v41.contentCreatorGiftTokenState)
                    end

                    local v42 = not v41.success

                    if v42 then
                        local confirmation = v41.confirmation

                        if confirmation ~= nil then
                            confirmation = confirmation.type
                        end

                        v42 = confirmation == "recipient_owns_bundle_rewards"
                    end

                    if v42 then
                        v9("")
                        v7("")
                        showBundleWarning(v41.confirmation.owned, v41.confirmation.total, function() -- line: 230
                            -- upvalues: p9 (copy), v36 (ref)
                            return v36(p9, true)
                        end, v18.name)

                        return nil
                    end

                    local v43 = not v41.success

                    if v43 then
                        local confirmation = v41.confirmation

                        if confirmation ~= nil then
                            confirmation = confirmation.type
                        end

                        v43 = confirmation == "recipient_missing_kit"
                    end

                    if v43 then
                        v9("")
                        v7("")
                        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.CONFIRMATION_MODAL, {
                            Title = "Recipient Doesn't Own Kit",
                            Body = "<b>" .. v18.name .. "</b> does not own the <b>" .. v41.confirmation.kitName .. "</b> kit, so they cannot use <b>" .. v5.name .. "</b> until they own the kit.\n\nAre you sure you want to gift this skin anyway?",
                            TextBodyProps = {
                                TextWrapped = true
                            },
                            PrimaryBtnProps = {
                                Text = "GIFT ANYWAY",
                                BackgroundColor3 = Theme.backgroundSuccess
                            },
                            SecondaryBtnProps = {
                                Text = "CANCEL"
                            },
                            OnPrimaryBtnClick = function() -- OnPrimaryBtnClick | line: 259
                                -- upvalues: p9 (copy), v36 (ref)
                                return v36(p9, true)
                            end
                        })

                        return nil
                    end

                    if v41.success then
                        v9("")

                        if v41.outcome == "robux_prompted" then
                            v7("Confirm the purchase to gift the <font color=\"#FFFFFF\"><b>" .. v5.name .. "</b></font> to <font color=\"#FFFFFF\"><b>" .. v18.name .. "</b></font>")
                        else
                            v7("Your gift of the <font color=\"#FFFFFF\"><b>" .. v5.name .. "</b></font> has been sent to <font color=\"#FFFFFF\"><b>" .. v18.name .. "</b></font>!")
                        end
                    else
                        AudioManager:playAudio(GameSound.ERROR_NOTIFICATION)
                        v7("")
                        v9(v41.errorMessage)
                    end

                    return
                end

                AudioManager:playAudio(GameSound.ERROR_NOTIFICATION)
                v7("")
                v9("Unable to send this gift right now. Please try again later.")
            else
                v17(false)
                v15(false)
                AudioManager:playAudio(GameSound.ERROR_NOTIFICATION)
                v7("")
                v9("Could not find user ID for <font color=\"#FFFFFF\"><b>" .. v18.name .. "</b></font>. Please confirm the username is correct or try again later.")
            end

            return nil
        end):catch(function(p13) -- line: 278
            -- upvalues: v7 (copy), v9 (copy), v15 (copy), v17 (copy), AudioManager (copy), default (copy), GameSound (copy)
            v17(false)
            v15(false)
            AudioManager:playAudio(GameSound.ERROR_NOTIFICATION)
            v7("")
            v9("Unable to send this gift right now. Please try again later.")
            default.Warn("[GiftingForm] SendGift failed: " .. tostring(p13))
        end)
    end

    useEffect(function() -- line: 287
        -- upvalues: p4 (copy), v19 (copy)
        v19(p4.SelectedUser)
    end, { p4.SelectedUser })
    useEffect(function() -- line: 290
        -- upvalues: v18 (copy), v19 (copy), RuntimeLib (copy), default (copy), Players (copy)
        local v44 = v18

        if v18 ~= nil then
            v44 = v18.name
        end

        local v45 = v44 == nil or #v44 == 0

        if not v45 then
            local v46 = v18

            if v18 ~= nil then
                v46 = v18.userId
            end

            v45 = v46 ~= nil
        end

        if v45 then
            return nil
        end

        local v47 = false

        task.spawn(function() -- line: 308
            -- upvalues: v44 (ref), v47 (ref), v19 (copy), RuntimeLib (copy), default (copy), Players (copy)
            local v48, v49 = RuntimeLib.try(function() -- line: 39
                -- upvalues: v44 (ref), RuntimeLib (copy), Players (copy)
                return RuntimeLib.TRY_RETURN, { Players:GetUserIdFromNameAsync(v44) }
            end, function(p14) -- line: 41
                -- upvalues: RuntimeLib (copy), default (copy)
                default.Warn("[GiftingForm] Failed to resolve user ID: " .. tostring(p14))

                return RuntimeLib.TRY_RETURN, { nil }
            end)
            local v50 = if v48 then unpack(v49) else nil

            if not v47 and v50 ~= nil then
                v19({
                    name = v44,
                    userId = v50
                })
            end
        end)

        return function() -- line: 317
            -- upvalues: v47 (ref)
            v47 = true
        end
    end, {
        if v18 == nil then v18 else v18.name,
        if v18 == nil then v18 else v18.userId
    })
    useEffect(function() -- line: 330
        -- upvalues: v15 (copy)
        v15(false)
    end, {
        p4.GiftType,
        if v18 == nil then v18 else v18.name,
        if v18 == nil then v18 else v18.userId
    })
    useEffect(function() -- line: 343
        -- upvalues: v13 (copy), DeviceUtil (copy), default (copy), Gift (copy)
        if DeviceUtil.isHoarceKat() then
            return nil
        end

        local v51 = false
        local v52, v53

        v53 = function() -- line: 350
            -- upvalues: v53 (ref), v51 (ref), v52 (ref), v13 (copy), default (copy), Gift (copy)
            Gift:WaitFor("GetContentCreatorGiftTokenState"):andThen(function(p15) -- line: 33
                return p15:CallServer()
            end):andThen(function(p16) -- line: 352
                -- upvalues: v51 (ref), v13 (copy)
                if not v51 then
                    v13(p16)
                end
            end):catch(function(p17) -- line: 357
                -- upvalues: v53 (ref), v51 (ref), v52 (ref), default (copy)
                if not v51 then
                    default.Warn("[GiftingForm] Could not retrieve content creator gift token state: " .. tostring(p17))
                    v52 = task.delay(30, v53)
                end
            end)
        end

        v53()

        return function() -- line: 365
            -- upvalues: v51 (ref), v52 (ref)
            v51 = true

            if v52 ~= nil then
                task.cancel(v52)
            end
        end
    end, {})
    useEffect(function() -- line: 372
        -- upvalues: v7 (copy), v9 (copy), RuntimeLib (copy), AudioCategory (copy), AudioManager (copy), DeviceUtil (copy), Players (copy), GameSound (copy), Gift (copy)
        if DeviceUtil.isHoarceKat() then
            return nil
        end

        local function v54(p18) -- line: 376
            -- upvalues: RuntimeLib (copy), Players (copy)
            return RuntimeLib.Promise.defer(function(p19, _) -- line: 377
                -- upvalues: p18 (copy), Players (copy)
                p19(Players:GetNameFromUserIdAsync(p18))
            end)
        end

        local v55 = Gift:WaitFor("GiftSent"):andThen(function(p21) -- line: 382
            -- upvalues: v7 (copy), v9 (copy), RuntimeLib (copy), AudioCategory (copy), AudioManager (copy), Players (copy), GameSound (copy)
            return (p21:Connect(function(p22) -- line: 383
                -- upvalues: v7 (copy), v9 (copy), RuntimeLib (copy), AudioCategory (copy), AudioManager (copy), Players (copy), GameSound (copy)
                local giftedPlayerUserId = p22.giftedPlayerUserId

                RuntimeLib.Promise.defer(function(p23, _) -- line: 377
                    -- upvalues: giftedPlayerUserId (copy), Players (copy)
                    p23(Players:GetNameFromUserIdAsync(giftedPlayerUserId))
                end):andThen(function(p25) -- line: 385
                    -- upvalues: p22 (copy), v7 (copy), v9 (copy), AudioCategory (copy), AudioManager (copy), GameSound (copy)
                    AudioManager:playAudio(GameSound.BEDWARS_UPGRADE_SUCCESS, {
                        category = AudioCategory.UI
                    })
                    v9("")
                    v7("Your gift of the <font color=\"#FFFFFF\"><b>" .. p22.gift.name .. "</b></font> has been sent to <font color=\"#FFFFFF\"><b>" .. p25 .. "</b></font>!")
                end)
            end))
        end)

        return function() -- line: 397
            -- upvalues: v55 (copy)
            v55:andThen(function(p26) -- line: 398
                p26:Disconnect()
            end)
        end
    end, {})
    useEffect(function() -- line: 404
        -- upvalues: v5 (copy), v11 (copy), DeviceUtil (copy), default (copy), MarketplaceUtil (copy)
        local v57 = false

        v11(v5.price)

        if DeviceUtil.isHoarceKat() then
            return function() -- line: 408
                -- upvalues: v57 (ref)
                v57 = true

                return v57
            end
        end

        MarketplaceUtil.getDevProductInfoAsync(v5.devProductId):andThen(function(p27) -- line: 414
            -- upvalues: v57 (ref), v11 (copy)
            local v58 = not v57

            v58 = v58 and (if p27 == nil then p27 else p27.PriceInRobux) ~= nil

            if v58 then
                v11(p27.PriceInRobux)
            end
        end):catch(function(p28) -- line: 427
            -- upvalues: v57 (ref), v5 (copy), default (copy)
            if not v57 then
                default.Warn("[GiftingForm] Using configured price for " .. v5.name .. " after product info lookup failed: " .. tostring(p28))
            end
        end)

        return function() -- line: 432
            -- upvalues: v57 (ref)
            v57 = true

            return v57
        end
    end, {
        v5.devProductId,
        v5.price
    })
    useEffect(function() -- line: 437
        -- upvalues: v12 (copy), v13 (copy), default (copy), Workspace (copy), Gift (copy)
        local v59 = v12

        if v12 ~= nil then
            v59 = v12.eligible
        end

        if v59 ~= true then
            return nil
        end

        local v61 = math.max(1, v12.nextResetTime - Workspace:GetServerTimeNow() + 1)
        local v62 = false
        local v63, v64

        v64 = function(p29) -- line: 449
            -- upvalues: v64 (ref), v62 (ref), v63 (ref), v13 (copy), default (copy), Gift (copy)
            v63 = task.delay(p29, function() -- line: 450
                -- upvalues: v64 (ref), v62 (ref), v63 (ref), v13 (copy), default (copy), Gift (copy)
                v63 = nil
                Gift:WaitFor("GetContentCreatorGiftTokenState"):andThen(function(p30) -- line: 33
                    return p30:CallServer()
                end):andThen(function(p31) -- line: 453
                    -- upvalues: v62 (ref), v13 (copy)
                    if not v62 then
                        v13(p31)
                    end
                end):catch(function(p32) -- line: 458
                    -- upvalues: v64 (ref), v62 (ref), default (copy)
                    if not v62 then
                        default.Warn("[GiftingForm] Could not refresh content creator gift token state: " .. tostring(p32))
                        v64(30)
                    end
                end)
            end)
        end

        v64(v61)

        return function() -- line: 467
            -- upvalues: v62 (ref), v63 (ref)
            v62 = true

            if v63 ~= nil then
                task.cancel(v63)
            end
        end
    end, {
        if v12 == nil then v12 else v12.eligible,
        if v12 == nil then v12 else v12.nextResetTime
    })

    local t3, v65, v66

    if v12 ~= nil then
        if v30 then
            t3 = {
                TokenState = v12,
                GiftName = v5.name,
                GiftPrice = v10
            }
            v65 = if v18 ~= nil then v18.name else v18
            v66 = false
        else
            v66 = true
        end
    else
        v66 = true
    end

    local v67

    if v66 then
        v67 = src.createFragment({
            FormSubmit = src.createElement(ButtonComponent, {
                TextSize = 18,
                LayoutOrder = 5,
                Text = "Gift " .. v5.name,
                OnClick = function() -- OnClick | line: 520
                    -- upvalues: v36 (ref)
                    return v36()
                end,
                Size = UDim2.new(1, 0, 0, 32),
                Disabled = v16,
                Loading = v16
            })
        })
    else
        t3.RecipientName = v65
        t3.Submitting = v16
        t3.ConfirmingTokenGift = v14
        t3.PendingRetry = v26

        t3.OnRequestTokenGift = function() -- line: 498
            -- upvalues: v7 (copy), v9 (copy), v15 (copy), v18 (copy), AudioManager (copy), GameSound (copy)
            if v18 == nil or not (#v18.name > 0) then
                AudioManager:playAudio(GameSound.ERROR_NOTIFICATION)
                v7("")
                v9("Enter a recipient username before sending this gift.")

                return nil
            end

            v9("")
            v7("")
            v15(true)
        end

        t3.OnCancelTokenGift = function() -- line: 506
            -- upvalues: v15 (copy)
            return v15(false)
        end

        t3.OnConfirmTokenGift = function() -- line: 509
            -- upvalues: v36 (ref)
            return v36("content_creator")
        end

        t3.OnStandardGift = function() -- line: 512
            -- upvalues: v36 (ref)
            return v36()
        end

        v67 = src.createElement(ContentCreatorGiftActions, t3)
    end

    local t4 = {
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        Size = p4.Size
    }
    local t5 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 14)
        }),
        GiftingItemHeader = src.createElement("Frame", {
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0.13)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 10)
            }),
            if p4.CustomImage ~= nil then src.createFragment({
                GiftImageCustom = src.createElement("Frame", {
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(0.2, 1)
                }, { p4.CustomImage })
            })
                elseif v5.imageId == nil then src.createFragment()
                else src.createFragment({
                    GiftImage = src.createElement("ImageLabel", {
                        SizeConstraint = "RelativeXY",
                        ScaleType = "Fit",
                        BackgroundTransparency = 1,
                        Size = UDim2.fromScale(0.2, 1),
                        Image = v5.imageId
                    })
                }),
            src.createElement("Frame", {
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.fromScale(0.75, 0.9)
            }, {
                src.createElement("TextLabel", {
                    TextSize = 24,
                    BackgroundTransparency = 1,
                    RichText = true,
                    Text = "<b>" .. v5.name .. "</b>",
                    AnchorPoint = Vector2.new(0, 0),
                    Position = UDim2.fromScale(0, 0),
                    Size = UDim2.new(1, 0, 0, 19),
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Top,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    TextColor3 = ColorUtil.WHITE,
                    Font = Enum.Font.Roboto
                }),
                src.createElement("TextLabel", {
                    TextTransparency = 0.5,
                    TextSize = 21,
                    BackgroundTransparency = 1,
                    Text = tostring(v10) .. " Robux",
                    AnchorPoint = Vector2.new(0, 1),
                    Position = UDim2.fromScale(0, 1),
                    Size = UDim2.new(0, 0, 0, 16),
                    AutomaticSize = Enum.AutomaticSize.X,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Bottom,
                    TextColor3 = ColorUtil.WHITE,
                    FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
                })
            })
        }),
        src.createElement(DividerComponent, {
            Margin = 0,
            Thickness = 1.5,
            LayoutOrder = 2
        }),
        src.createElement("Frame", {
            BackgroundTransparency = 1,
            LayoutOrder = 3,
            Size = UDim2.fromScale(1, 0.15)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 12)
            }),
            src.createElement("TextLabel", {
                Text = "Recipient Username",
                TextTransparency = 0.3,
                TextSize = 20,
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 14),
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Top,
                TextColor3 = ColorUtil.WHITE,
                Font = Enum.Font.Roboto
            }),
            src.createElement("Frame", {
                BackgroundTransparency = 0,
                BorderSizePixel = 0,
                LayoutOrder = 1,
                Size = UDim2.new(1, 0, 1, -26),
                BackgroundColor3 = Theme.backgroundTertiary
            }, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0, 5)
                }),
                useMemo(function() -- line: 645
                    -- upvalues: p4 (copy), v32 (copy), src (copy), AutoCompleteSearchbar (copy), SearchbarShowImageFunc (copy)
                    local t6 = {}
                    local Players = p4.Players

                    local function v70(p33) -- line: 648
                        return {
                            key = p33.name,
                            aliases = { p33.name }
                        }
                    end

                    local v72 = table.create(#Players)

                    for v73, v74 in Players do
                        local _ = v73 - 1

                        v72[v73] = {
                            key = v74.name,
                            aliases = { v74.name }
                        }
                    end

                    t6.Items = v72
                    t6.Size = UDim2.new(1, 0, 1, 0)
                    t6.Position = UDim2.fromScale(0, 0.5)
                    t6.AnchorPoint = Vector2.new(0, 0.5)
                    t6.BackgroundTransparency = 1
                    t6.InputText = if p4.SelectedUser then p4.SelectedUser.name else ""
                    t6.PlaceHolderText = "Username"
                    t6.LayoutOrder = 2
                    t6.AutoLocalize = false

                    t6.OnTextChange = function() -- line: 669
                    end

                    t6.OnFocusLost = v32
                    t6.ShowImage = SearchbarShowImageFunc.ROBLOX_AVATAR

                    return src.createElement(AutoCompleteSearchbar, t6)
                end, { p4.SelectedUser })
            })
        }),
        v31
    }

    t5[#t5 + 1] = v67

    local v75 = #t5
    local v76 = v8 ~= "" and src.createFragment({
        ErrorMsgWrapper = src.createElement("Frame", {
            BackgroundTransparency = 1,
            LayoutOrder = 6,
            Size = UDim2.fromScale(1, 0.15)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 16)
            }),
            ErrorIcon = src.createElement("ImageLabel", {
                ScaleType = "Fit",
                SizeConstraint = "RelativeYY",
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.fromScale(0.6, 0.6),
                Image = ImageId.EXCLAMATION_TRIANGLE,
                ImageColor3 = Color3.fromRGB(255, 153, 0)
            }),
            ErrorMsg = src.createElement("TextLabel", {
                TextWrapped = true,
                TextScaled = true,
                RichText = true,
                BackgroundTransparency = 1,
                LayoutOrder = 2,
                AutoLocalize = false,
                Text = v8,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.new(0.8, 0, 0, 40),
                TextColor3 = Color3.fromRGB(255, 105, 105),
                TextXAlignment = Enum.TextXAlignment.Left,
                Font = Enum.Font.Roboto
            })
        })
    })

    if v76 then
        t5[v75 + 1] = v76
    end

    local v77 = #t5
    local v78 = v6 ~= "" and src.createFragment({
        SuccessMsgWrapper = src.createElement("Frame", {
            BackgroundTransparency = 1,
            LayoutOrder = 6,
            Size = UDim2.fromScale(1, 0.15)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 16)
            }),
            SuccessIcon = src.createElement("ImageLabel", {
                ScaleType = "Fit",
                SizeConstraint = "RelativeYY",
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.fromScale(0.6, 0.6),
                Image = ImageId.GIFTS_SOLID,
                ImageColor3 = Color3.fromRGB(255, 255, 255)
            }),
            SuccessMsg = src.createElement("TextLabel", {
                TextScaled = true,
                RichText = true,
                BackgroundTransparency = 1,
                LayoutOrder = 2,
                AutoLocalize = false,
                Text = v6,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.new(0.8, 0, 0, 40),
                TextColor3 = Theme.backgroundSuccess,
                TextXAlignment = Enum.TextXAlignment.Left,
                Font = Enum.Font.Roboto
            })
        })
    })

    if v78 then
        t5[v77 + 1] = v78
    end

    return src.createElement("Frame", t4, t5)
end

return {
    GiftingForm = src2.new(src)(v4)
}
