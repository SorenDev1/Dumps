-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local resolve = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src", "Knit", "Util", "Promise").resolve
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local isBeginnerTutorialShopItem = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "tutorial", "beginner-tutorial-shop").isBeginnerTutorialShopItem
local t1 = {}

return {
    shopPurchaseItem = function(p1, p2) -- shopPurchaseItem | line: 14
        -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), resolve (copy), ClientStore (copy), QueueType (copy), default (copy), GameSound (copy), isBeginnerTutorialShopItem (copy), t1 (copy)
        local function v1() -- line: 15
        end

        if KnitClient.Controllers.BedwarsShopController.alreadyPurchasedMap[p1.itemType] ~= nil and not p1.canDowngrade then
            return resolve(false)
        end

        local v2 = KnitClient.Controllers.MatchController:getQueueType() == QueueType.BEGINNER_TUTORIAL and isBeginnerTutorialShopItem(p1.itemType)

        if v2 and t1[p1.itemType] ~= nil then
            return resolve(false)
        end

        if v2 then
            t1[p1.itemType] = true
        end

        local v4 = default.Client:Get("BedwarsPurchaseItem"):CallServerAsync({
            itemType = p1.itemType,
            shopId = p2
        }):andThen(function(p3) -- line: 40
            -- upvalues: p1 (copy), AudioCategory (copy), AudioManager (copy), ClientStore (copy), GameSound (copy)
            if not p3 then
                return false
            end

            AudioManager:playAudio(GameSound.BEDWARS_PURCHASE_ITEM, {
                category = AudioCategory.UI
            })
            ClientStore:dispatch({
                type = "BedwarsAddItemPurchased",
                itemType = p1.itemType
            })

            return true
        end)

        if not v2 then
            return v4
        end

        return (v4:finally(function() -- line: 56
            -- upvalues: p1 (copy), t1 (copy)
            local itemType = p1.itemType
            local v5 = t1[itemType] ~= nil

            t1[itemType] = nil

            return v5
        end))
    end
}
