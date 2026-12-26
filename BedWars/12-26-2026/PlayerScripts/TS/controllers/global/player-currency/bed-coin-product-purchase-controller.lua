-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager, ColorUtil, StringUtil = out.AudioCategory, out.AudioManager, out.ColorUtil, out.StringUtil
local UILayers = out.UILayers
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local BedCoinProductList = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "bed-coin", "bed-coin-product-list").BedCoinProductList
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local DailyStoreUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "store", "robux-daily-store", "daily-store-util").DailyStoreUtil
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 24
        return "BedCoinProductPurchaseController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 30
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 34
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "BedCoinProductPurchaseController"
end

function self.KnitStart(p2) -- line: 38
    -- upvalues: KnitController (copy)
    KnitController.KnitStart(p2)
end

function self.purchase(_, p4, p5) -- line: 41
    -- upvalues: Flamework (copy), AudioCategory (copy), AudioManager (copy), ColorUtil (copy), StringUtil (copy), UILayers (copy), Players (copy), ClientStore (copy), BedwarsAppIds (copy), BedCoinProductList (copy), default (copy), GameSound (copy), DailyStoreUtil (copy), Theme (copy)
    local v3 = BedCoinProductList.getProductInfo(p4.productId)

    if not v3 then
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
            message = "Product does not exist"
        })

        return nil
    end

    local v4 = p4.productId == DailyStoreUtil.REFRESH_PRODUCT_ID
    local Attribute

    if v4 then
        Attribute = Players.LocalPlayer:GetAttribute(DailyStoreUtil.REFRESH_PRICE_ATTRIBUTE)

        if Attribute == nil then
            Attribute = DailyStoreUtil.BASE_REFRESH_COST
        end
    else
        Attribute = v3.cost
    end

    local t4 = {
        productId = p4.productId,
        selectedKit = p4.selectedKit,
        dailyStoreItem = p4.dailyStoreItem,
        expectedCost = if v4 then Attribute else nil
    }
    local v5 = Attribute <= ClientStore:getState().Bedwars.bedCoins

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.CONFIRMATION_MODAL, {
        Title = "Confirm Purchase",
        Body = "Are you sure you want to purchase <font transparency=\"0\" color=\"" .. ColorUtil.richTextColor(Theme.mcAqua) .. "\"><b>[" .. v3.name .. "]</b></font> with <font transparency=\"0\" color=\"" .. ColorUtil.richTextColor(Theme.mcGold) .. "\"><b>" .. StringUtil.formatNumberWithCommas(Attribute) .. " Bed Coins</b></font>?",
        PrimaryBtnProps = {
            Text = v5 and "PURCHASE" or "CAN'T AFFORD",
            BackgroundColor3 = if v5 then Theme.backgroundSuccess else Theme.backgroundError
        },
        SecondaryBtnProps = {
            Text = "CANCEL"
        },
        OnPrimaryBtnClick = function() -- OnPrimaryBtnClick | line: 78
            -- upvalues: p5 (copy), Attribute (ref), t4 (copy), v5 (copy), Flamework (copy), AudioCategory (copy), AudioManager (copy), StringUtil (copy), ClientStore (copy), default (copy), GameSound (copy)
            if v5 then
                default.Client:Get("PromptBedCoinPurchase"):CallServerAsync(t4):andThen(function(p6) -- line: 81
                    -- upvalues: p5 (copy), AudioCategory (copy), AudioManager (copy), GameSound (copy)
                    if not p6 then
                        return nil
                    end

                    AudioManager:playAudio(GameSound.BEDWARS_PURCHASE_ITEM, {
                        category = AudioCategory.UI
                    })

                    if p5 ~= nil then
                        p5()
                    end
                end):catch(function(p7) -- line: 93
                    print("[BED COIN PURCHASE] ", p7)
                end)
            else
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                    message = "Not enough <b>Bed Coins</b>\n(Missing: " .. StringUtil.formatNumberWithCommas(Attribute - ClientStore:getState().Bedwars.bedCoins) .. ")"
                })
            end
        end,
        OnSecondaryBtnClick = function() -- OnSecondaryBtnClick | line: 102
            -- upvalues: Flamework (copy), UILayers (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeLayer(UILayers.OVERLAY)
        end
    })
end

KnitClient.CreateController(self.new())

return nil
