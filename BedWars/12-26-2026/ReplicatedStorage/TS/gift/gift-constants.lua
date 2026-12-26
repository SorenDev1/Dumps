-- https://lua.expert

local DevProduct = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "place", "devproduct").DevProduct

return {
    GIFT_HISTORY_DIRECTIONS = {
        "sent",
        "received"
    },
    GiftConstants = {
        GIFT_RECEIVING_DISABLED_ERROR_MESSAGE = "This player has gifting disabled.",
        CONTENT_CREATOR_MONTHLY_GIFT_TOKEN_ALLOWANCE = 20,
        CONTENT_CREATOR_GIFT_MAX_PRICE_EXCLUSIVE = 1000,
        FIRST_REGIONAL_PRICING_PRODUCT_ID = DevProduct.TRINITY_ICECREAM_KIT_SKIN,
        GIFT_PROFILE_SAVE_RECEIPT_META_TAG = "GiftServiceSaveReceipt",
        GIFT_PROFILE_SAVE_TIMEOUT_SECONDS = 30,
        GIFT_HISTORY_PAGE_SIZE = 25,
        GIFT_HISTORY_RATE_LIMIT_WINDOW_SECONDS = 2,
        GIFT_HISTORY_MAX_REQUESTS_PER_WINDOW = 6
    }
}
