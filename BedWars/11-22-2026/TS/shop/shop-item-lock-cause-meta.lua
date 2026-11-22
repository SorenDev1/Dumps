-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local ShopItemLockCause = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shop", "shop-item-lock-cause").ShopItemLockCause
local backgroundPrimary = Theme.backgroundPrimary

return {
    ShopItemLockCauseMeta = {
        [ShopItemLockCause.DOWNGRADE] = {
            purchaseButtonTitle = "Downgrade",
            purchaseButtonColor = backgroundPrimary
        },
        [ShopItemLockCause.LOCKED] = {
            purchaseButtonTitle = "Locked",
            lockIcon = BedwarsImageId.LOCK_ART
        }
    }
}
