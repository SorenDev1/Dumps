-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local BedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").BedwarsKitMeta

return {
    KitContractEmoteDefinitions = {
        [BedwarsKit.BARBARIAN] = {
            imageId = BedwarsKitMeta.barbarian.renderImage,
            imageLabelOffset = UDim2.new(0, 5, 0, -5)
        },
        [BedwarsKit.SPIRIT_ASSASSIN] = {
            imageId = BedwarsKitMeta.spirit_assassin.renderImage,
            imageLabelOffset = UDim2.new(0, 5, 0, -5)
        },
        [BedwarsKit.GRIM_REAPER] = {
            imageId = BedwarsKitMeta.grim_reaper.renderImage,
            imageLabelOffset = UDim2.new(0, 5, 0, -5)
        },
        [BedwarsKit.DASHER] = {
            imageId = BedwarsKitMeta.dasher.renderImage,
            imageLabelOffset = UDim2.new(0, 5, 0, -5)
        },
        [BedwarsKit.AERY] = {
            imageId = BedwarsKitMeta.aery.renderImage,
            imageLabelOffset = UDim2.new(0, 5, 0, -5)
        },
        [BedwarsKit.BAKER] = {
            imageId = BedwarsKitMeta.baker.renderImage,
            imageLabelOffset = UDim2.new(0, 5, 0, -5)
        },
        [BedwarsKit.OWL] = {
            imageId = BedwarsKitMeta.owl.renderImage,
            imageLabelOffset = UDim2.new(0, 5, 0, -5)
        },
        [BedwarsKit.COWGIRL] = {
            imageId = BedwarsKitMeta.cowgirl.renderImage,
            imageLabelOffset = UDim2.new(0, 5, 0, -5)
        },
        [BedwarsKit.AIRBENDER] = {
            imageId = BedwarsKitMeta.airbender.renderImage,
            imageLabelOffset = UDim2.new(0, 5, 0, -5)
        },
        [BedwarsKit.JELLYFISH] = {
            imageId = BedwarsKitMeta.jellyfish.renderImage,
            imageLabelOffset = UDim2.new(0, 5, 0, -5)
        },
        [BedwarsKit.SUMMONER] = {
            imageId = BedwarsKitMeta.summoner.renderImage,
            imageLabelOffset = UDim2.new(0, 5, 0, -5)
        },
        [BedwarsKit.ELEKTRA] = {
            imageId = BedwarsKitMeta.elektra.renderImage,
            imageLabelOffset = UDim2.new(0, 5, 0, -5)
        },
        [BedwarsKit.MIMIC] = {
            imageId = BedwarsKitMeta.mimic.renderImage,
            imageLabelOffset = UDim2.new(0, 5, 0, -5)
        },
        [BedwarsKit.FROSTY_HAMMER] = {
            imageId = BedwarsKitMeta.frost_hammer_kit.renderImage,
            imageLabelOffset = UDim2.new(0, 5, 0, -5)
        },
        [BedwarsKit.VOID_KNIGHT] = {
            imageId = BedwarsKitMeta.void_knight.renderImage,
            imageLabelOffset = UDim2.new(0, 5, 0, -5)
        }
    }
}
