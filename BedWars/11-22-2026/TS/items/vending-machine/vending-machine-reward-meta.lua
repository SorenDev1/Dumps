-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local VendingMachineRarity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "items", "vending-machine", "vending-machine-rarity").VendingMachineRarity
local VendingMachineRewardId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "items", "vending-machine", "vending-machine-reward").VendingMachineRewardId
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

return {
    VendingMachineRewardMeta = {
        [VendingMachineRewardId.NONE] = {
            id = VendingMachineRewardId.NONE,
            rarity = VendingMachineRarity.COMMON
        },
        [VendingMachineRewardId.DODO_BIRD] = {
            disabled = true,
            id = VendingMachineRewardId.DODO_BIRD,
            rarity = VendingMachineRarity.COMMON,
            custom = {
                title = "Dodo Bird",
                image = images.items.vending_machine.dodo_bird_custom_image
            }
        },
        [VendingMachineRewardId.PAINT_BLASTER] = {
            id = VendingMachineRewardId.PAINT_BLASTER,
            rarity = VendingMachineRarity.COMMON,
            item = {
                amount = 1,
                itemType = ItemType.PAINT_SHOTGUN
            }
        },
        [VendingMachineRewardId.TWIRLBLADE] = {
            disabled = true,
            id = VendingMachineRewardId.TWIRLBLADE,
            rarity = VendingMachineRarity.COMMON,
            item = {
                amount = 1,
                itemType = ItemType.TWIRLBLADE
            }
        },
        [VendingMachineRewardId.CARROT_CANNON] = {
            id = VendingMachineRewardId.CARROT_CANNON,
            rarity = VendingMachineRarity.COMMON,
            item = {
                amount = 1,
                itemType = ItemType.CARROT_CANNON
            }
        },
        [VendingMachineRewardId.BEAR_CLAWS] = {
            id = VendingMachineRewardId.BEAR_CLAWS,
            rarity = VendingMachineRarity.COMMON,
            item = {
                amount = 1,
                itemType = ItemType.BEAR_CLAWS
            }
        },
        [VendingMachineRewardId.SPEED_BOOTS] = {
            id = VendingMachineRewardId.SPEED_BOOTS,
            rarity = VendingMachineRarity.COMMON,
            item = {
                amount = 1,
                itemType = ItemType.SPEED_BOOTS
            }
        },
        [VendingMachineRewardId.JUMP_BOOTS] = {
            id = VendingMachineRewardId.JUMP_BOOTS,
            rarity = VendingMachineRarity.COMMON,
            item = {
                amount = 1,
                itemType = ItemType.JUMP_BOOTS
            }
        },
        [VendingMachineRewardId.BOBA_BLASTER] = {
            id = VendingMachineRewardId.BOBA_BLASTER,
            rarity = VendingMachineRarity.COMMON,
            item = {
                amount = 1,
                itemType = ItemType.BOBA_BLASTER
            }
        }
    }
}
