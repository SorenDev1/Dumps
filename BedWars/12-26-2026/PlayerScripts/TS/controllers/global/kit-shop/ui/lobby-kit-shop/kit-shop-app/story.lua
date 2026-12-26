-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local KitShopApp = RuntimeLib.import(script, script.Parent, "kit-shop-app").KitShopApp

return function(p1) -- line: 10
    -- upvalues: v1 (copy), src (copy), CreateRoduxApp (copy), ClientStore (copy), BedwarsKitSkin (copy), BedwarsKit (copy), KitShopApp (copy)
    local function v2() -- line: 11
        -- upvalues: v1 (copy), BedwarsKitSkin (copy), BedwarsKit (copy)
        local v3 = v1.values(BedwarsKit)

        local function v4(p2) -- line: 13
            -- upvalues: BedwarsKitSkin (copy), BedwarsKit (copy)
            if p2 == BedwarsKit.FROSTY_HAMMER then
                return {
                    p2,
                    BedwarsKitSkin.VOID_ADETUNDE
                }
            end

            return {
                p2,
                BedwarsKitSkin.DEFAULT
            }
        end

        local v6 = table.create(#v3)

        for v7, v8 in v3 do
            v6[v7] = v4(v8, v7 - 1, v3)
        end

        return (v1.fromEntries(v6))
    end

    ClientStore:dispatch({
        type = "SetEquippedKitSkins",
        equippedKitSkins = v2()
    })
    ClientStore:dispatch({
        type = "AddOwnedKits",
        kits = {
            BedwarsKit.FROSTY_HAMMER,
            BedwarsKit.CYBER,
            BedwarsKit.NAZAR,
            BedwarsKit.AERY,
            BedwarsKit.FARMER_CLETUS,
            BedwarsKit.SKELETON,
            BedwarsKit.VOID_DRAGON,
            BedwarsKit.EMBER
        }
    })
    ClientStore:dispatch({
        type = "BedwarsSetSome",
        data = {
            playerLevel = 20,
            freeKitLevel = 20,
            favoriteKits = {
                [BedwarsKit.CYBER] = true,
                [BedwarsKit.NAZAR] = true,
                [BedwarsKit.FROSTY_HAMMER] = true
            },
            kit = BedwarsKit.FROSTY_HAMMER
        }
    })

    local v9 = CreateRoduxApp("KitShop", KitShopApp, {
        SelectedKit = BedwarsKit.FROSTY_HAMMER
    }, {}, {
        Parent = p1
    })

    return function() -- line: 55
        -- upvalues: v9 (copy), src (copy)
        src.unmount(v9)
    end
end
