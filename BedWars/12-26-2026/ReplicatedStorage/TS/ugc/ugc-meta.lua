-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ugc", "ugc-type")
local UgcCategory, UgcType = v1.UgcCategory, v1.UgcType

return {
    UgcMeta = {
        [UgcType.GRIM_REAPER_KIT_SHOULDER_BUDDY] = {
            name = "Grim Reaper Kit Shoulder Buddy",
            assetId = 17735885308,
            basePrice = 65,
            category = UgcCategory.SHOULDER_ACCESSORY,
            image = {
                render = BedwarsImageId.GRIM_REAPER_KIT_SHOULDER_BUDDY_UGC_RENDER,
                stroke = BedwarsImageId.SOLID_GRIM_REAPER_KIT_SHOULDER_BUDDY_UGC_STROKE
            }
        },
        [UgcType.AERY_KIT_SHOULDER_BUDDY] = {
            name = "Aery Kit Shoulder Buddy",
            assetId = 139207473906297,
            basePrice = 65,
            category = UgcCategory.SHOULDER_ACCESSORY,
            image = {
                render = BedwarsImageId.AERY_KIT_SHOULDER_BUDDY_UGC_RENDER,
                stroke = BedwarsImageId.SOLID_AERY_KIT_SHOULDER_BUDDY_UGC_STROKE
            }
        },
        [UgcType.MILO_KIT_SHOULDER_BUDDY] = {
            name = "Milo Kit Shoulder Buddy",
            assetId = 85878373312999,
            basePrice = 65,
            category = UgcCategory.SHOULDER_ACCESSORY,
            image = {
                render = BedwarsImageId.MILO_KIT_SHOULDER_BUDDY_UGC_RENDER,
                stroke = BedwarsImageId.SOLID_MILO_KIT_SHOULDER_BUDDY_UGC_STROKE
            }
        },
        [UgcType.NYX_KIT_SHOULDER_BUDDY] = {
            name = "Nyx Kit Shoulder Buddy",
            assetId = 137030930196196,
            basePrice = 65,
            category = UgcCategory.SHOULDER_ACCESSORY,
            image = {
                render = BedwarsImageId.NYX_KIT_SHOULDER_BUDDY_UGC_RENDER,
                stroke = BedwarsImageId.SOLID_NYX_KIT_SHOULDER_BUDDY_UGC_STROKE
            }
        },
        [UgcType.RAVEN_KIT_SHOULDER_BUDDY] = {
            name = "Raven Kit Shoulder Buddy",
            assetId = 87517201817150,
            basePrice = 100,
            robuxStoreDisablePurchase = true,
            category = UgcCategory.SHOULDER_ACCESSORY,
            image = {
                render = BedwarsImageId.RAVEN_KIT_SHOULDER_BUDDY_UGC_RENDER,
                stroke = BedwarsImageId.SOLID_RAVEN_KIT_SHOULDER_BUDDY_UGC_STROKE
            },
            limited = {
                quantity = 1000
            }
        },
        [UgcType.SKOLL_KIT_SHOULDER_BUDDY] = {
            name = "Skoll Kit Shoulder Buddy",
            assetId = 103770103510987,
            basePrice = 65,
            category = UgcCategory.SHOULDER_ACCESSORY,
            image = {
                render = BedwarsImageId.SKOLL_KIT_SHOULDER_BUDDY_UGC_RENDER,
                stroke = BedwarsImageId.SOLID_SKOLL_KIT_SHOULDER_BUDDY_UGC_STROKE
            }
        },
        [UgcType.VOID_KNIGHT_KIT_SHOULDER_BUDDY] = {
            name = "Void Knight Kit Shoulder Buddy",
            assetId = 128906372679170,
            basePrice = 65,
            category = UgcCategory.SHOULDER_ACCESSORY,
            image = {
                render = BedwarsImageId.VOID_KNIGHT_KIT_SHOULDER_BUDDY_UGC_RENDER,
                stroke = BedwarsImageId.SOLID_VOID_KNIGHT_KIT_SHOULDER_BUDDY_UGC_STROKE
            }
        },
        [UgcType.YUZI_KIT_SHOULDER_BUDDY] = {
            name = "Yuzi Kit Shoulder Buddy",
            assetId = 91502113426689,
            basePrice = 65,
            category = UgcCategory.SHOULDER_ACCESSORY,
            image = {
                render = BedwarsImageId.YUZI_KIT_SHOULDER_BUDDY_UGC_RENDER,
                stroke = BedwarsImageId.SOLID_YUZI_KIT_SHOULDER_BUDDY_UGC_STROKE
            }
        },
        [UgcType.DODO_BIRD_SHOULDER_BUDDY] = {
            name = "Dodo Bird Shoulder Buddy",
            assetId = 111333616336442,
            basePrice = 65,
            category = UgcCategory.SHOULDER_ACCESSORY,
            image = {
                render = BedwarsImageId.DODO_BIRD_SHOULDER_BUDDY_UGC_RENDER,
                stroke = BedwarsImageId.SOLID_DODO_BIRD_SHOULDER_BUDDY_UGC_STROKE
            }
        }
    }
}
