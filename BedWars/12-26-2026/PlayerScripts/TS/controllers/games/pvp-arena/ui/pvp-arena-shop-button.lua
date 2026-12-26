-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, ComponentUtil, GameCoreClientSyncEvents, GameTheme = out.ColorUtil, out.ComponentUtil, out.GameCoreClientSyncEvents, out.GameTheme
local ShineEffect, ShineEffectVariation, AudioManager = out.ShineEffect, out.ShineEffectVariation, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "components", "shop-component").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound

local function v1(_, p2) -- line: 18
    -- upvalues: Flamework (copy), ColorUtil (copy), ComponentUtil (copy), GameCoreClientSyncEvents (copy), GameTheme (copy), ShineEffect (copy), ShineEffectVariation (copy), AudioManager (copy), src (copy), BedwarsAppIds (copy), default (copy), GameSound (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(false)

    useEffect(function() -- line: 22
        -- upvalues: v3 (copy), GameCoreClientSyncEvents (copy), BedwarsAppIds (copy)
        GameCoreClientSyncEvents.AppClose:connect(function(p3) -- line: 23
            -- upvalues: v3 (copy), BedwarsAppIds (copy)
            if p3.appId ~= BedwarsAppIds.BEDWARS_ITEM_SHOP then
                return nil
            end

            v3(false)
        end)
        GameCoreClientSyncEvents.AppOpen:connect(function(p4) -- line: 29
            -- upvalues: v3 (copy), BedwarsAppIds (copy)
            if p4.appId ~= BedwarsAppIds.BEDWARS_ITEM_SHOP then
                return nil
            end

            v3(true)
        end)
    end, {})

    local mcGold = GameTheme.mcGold
    local WHITE = ColorUtil.WHITE
    local t1 = {
        ResetOnSpawn = false,
        DisplayOrder = 900
    }
    local t2 = {}
    local v4 = #t2
    local v5 = not v2 and src.createElement("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.fromOffset(200, 50),
        Position = UDim2.fromScale(0.5, 0.8),
        AnchorPoint = Vector2.new(0.5, 1)
    }, {
        src.createElement("Frame", {
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 1),
            Position = UDim2.new(0.5, 0, 0.5, 10),
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundColor3 = ColorUtil.darken(mcGold, 0.5)
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 8)
            })
        }),
        src.createElement("ImageButton", {
            Size = UDim2.new(1, -4, 1, -4),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundColor3 = mcGold,
            [src.Event.MouseButton1Click] = function() -- line: 67
                -- upvalues: Flamework (copy), ComponentUtil (copy), AudioManager (copy), BedwarsAppIds (copy), default (copy), GameSound (copy)
                local v6 = ComponentUtil:getAllComponents(default)

                if Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):isAppOpen(BedwarsAppIds.BEDWARS_ITEM_SHOP) then
                    return
                end

                local v7 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController")
                local BEDWARS_ITEM_SHOP = BedwarsAppIds.BEDWARS_ITEM_SHOP
                local v8 = v6[1]

                if v8 ~= nil then
                    v8 = v8.attributes.Id
                end

                local t3 = {
                    shopId = v8
                }

                t3.IsHomeBase = false
                v7:openApp(BEDWARS_ITEM_SHOP, t3)
                AudioManager:playAudio(GameSound.UI_CLICK_2)
            end,
            [src.Event.MouseEnter] = function() -- line: 84
                -- upvalues: AudioManager (copy), GameSound (copy)
                AudioManager:playAudio(GameSound.UI_HOVER)
            end,
            [src.Event.MouseLeave] = function() -- line: 87
                -- upvalues: AudioManager (copy), GameSound (copy)
                AudioManager:playAudio(GameSound.UI_HOVER)
            end,
            LayoutOrder = 2
        }, {
            src.createElement(ShineEffect, {
                OnHover = true,
                ZIndex = 100,
                Variation = ShineEffectVariation.solid
            }),
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 8)
            }),
            src.createElement("UIStroke", {
                Thickness = 2,
                Color = ColorUtil.brighten(mcGold, 0.5)
            }),
            src.createElement("TextLabel", {
                Text = "<b>Purchase Items</b>",
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                TextScaled = true,
                RichText = true,
                Font = "Roboto",
                Size = UDim2.fromScale(0.8, 0.45),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                TextColor3 = WHITE
            })
        })
    })

    if v5 then
        t2[v4 + 1] = v5
    end

    return src.createElement("ScreenGui", t1, t2)
end

local v9 = src2.new(src)(v1)

return {
    PvPArenaShopButton = src3.connect(function(_, p6) -- line: 124
        local t4 = {}

        for v10, v11 in p6 do
            t4[v10] = v11
        end

        return t4
    end)(v9)
}
