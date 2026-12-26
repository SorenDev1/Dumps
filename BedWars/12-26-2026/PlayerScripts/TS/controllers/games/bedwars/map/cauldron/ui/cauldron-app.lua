-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, DarkBackground, Empty, SlideIn = out.AudioCategory, out.DarkBackground, out.Empty, out.SlideIn
local AudioManager = out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local BrewablePotions = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "map", "cauldron-types").BrewablePotions
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local CauldronCard = RuntimeLib.import(script, script.Parent, "cauldron-card").CauldronCard
local CauldronApp = src.Component:extend("CauldronApp")

function CauldronApp.init(_) -- line: 19
end

function CauldronApp.render(p2) -- line: 21
    -- upvalues: AudioCategory (copy), DarkBackground (copy), Empty (copy), SlideIn (copy), AudioManager (copy), src (copy), getItemMeta (copy), ItemType (copy), BrewablePotions (copy), default (copy), GameSound (copy), CauldronCard (copy)
    local t1 = {
        src.createElement(DarkBackground, {
            AppId = p2.props.AppId
        })
    }
    local v1 = #t1
    local t2 = {}
    local v2 = #t2

    local function v3(p3, p4) -- line: 30
        -- upvalues: p2 (copy), AudioCategory (copy), AudioManager (copy), src (copy), getItemMeta (copy), ItemType (copy), default (copy), GameSound (copy), CauldronCard (copy)
        local v4 = getItemMeta(p3)
        local t3 = {
            MenuPosition = "main"
        }
        local displayName = v4.displayName

        t3.Name = if displayName == nil then "brokey" else displayName
        t3.Price = 3
        t3.Currency = ItemType.DIAMOND

        t3.Purchased = function() -- line: 42
            -- upvalues: p3 (copy), p2 (copy), AudioCategory (copy), AudioManager (copy), default (copy), GameSound (copy)
            default.Client:WaitFor("BrewPotionInCauldron"):andThen(function(p5) -- line: 44
                -- upvalues: p3 (copy), p2 (copy), AudioCategory (copy), AudioManager (copy), GameSound (copy)
                p5:CallServerAsync({
                    cauldron = p2.props.cauldron,
                    potion = p3
                }):andThen(function(p6) -- line: 49
                    -- upvalues: AudioCategory (copy), AudioManager (copy), GameSound (copy)
                    if p6 == true then
                        AudioManager:playAudio(GameSound.BEDWARS_UPGRADE_SUCCESS, {
                            category = AudioCategory.UI
                        })
                    else
                        AudioManager:playAudio(GameSound.ERROR_NOTIFICATION)
                    end
                end)
            end)
        end

        t3.LayoutOrder = p4
        t3.ButtonTextOverride = "<b>Buy Potion</b>"
        t3.QueueType = p2.props.store.Game.queueType
        t3.ObservedInventory = p2.props.store.Inventory.observedInventory
        t3.AutoSelect = p4 == 0
        t3.IsHomeBase = false

        return src.createElement(CauldronCard, t3)
    end

    local v6 = table.create(#BrewablePotions)

    for v7, v8 in BrewablePotions do
        v6[v7] = v3(v8, v7 - 1, BrewablePotions)
    end

    local t4 = {
        Size = UDim2.fromScale(0.98, 0.45),
        Position = UDim2.fromScale(0.5, 0.1),
        AnchorPoint = Vector2.new(0.5, 0)
    }
    local t5 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Center",
            VerticalAlignment = "Top",
            Padding = UDim.new(0.008, 0)
        })
    }
    local v9 = #t5

    for v10, v11 in v6 do
        t5[v9 + v10] = v11
    end

    t2[v2 + 1] = src.createElement(Empty, t4, t5)
    t1[v1 + 1] = src.createElement(SlideIn, {}, t2)

    return src.createFragment(t1)
end

return {
    CauldronWrapper = function(p7) -- CauldronWrapper | line: 98
        -- upvalues: src (copy), CauldronApp (copy)
        return src.createElement("ScreenGui", {}, {
            src.createElement(CauldronApp, {
                AppId = "CauldronApp",
                store = p7.store,
                cauldron = p7.cauldron
            })
        })
    end,
    CauldronApp = CauldronApp
}
