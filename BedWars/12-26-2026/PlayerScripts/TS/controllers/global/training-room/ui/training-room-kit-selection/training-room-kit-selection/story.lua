-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local TrainingRoomKitSelectionApp = RuntimeLib.import(script, script.Parent, "training-room-kit-selection-app").TrainingRoomKitSelectionApp

return function(p1) -- line: 10
    -- upvalues: v1 (copy), src (copy), CreateRoduxApp (copy), ClientStore (copy), BedwarsKitSkin (copy), BedwarsKit (copy), TrainingRoomKitSelectionApp (copy)
    local function v2() -- line: 11
        -- upvalues: v1 (copy), BedwarsKitSkin (copy), BedwarsKit (copy)
        local v3 = v1.values(BedwarsKit)

        local function v4(p2) -- line: 13
            -- upvalues: BedwarsKitSkin (copy)
            return {
                p2,
                BedwarsKitSkin.DEFAULT
            }
        end

        local v6 = table.create(#v3)

        for v7, v8 in v3 do
            local _ = v7 - 1

            v6[v7] = {
                v8,
                BedwarsKitSkin.DEFAULT
            }
        end

        return (v1.fromEntries(v6))
    end

    ClientStore:dispatch({
        type = "SetEquippedKitSkins",
        equippedKitSkins = v2()
    })
    ClientStore:dispatch({
        type = "AddOwnedKits",
        kits = { BedwarsKit.FROSTY_HAMMER }
    })
    ClientStore:dispatch({
        type = "BedwarsSetSome",
        data = {
            playerLevel = 20,
            freeKitLevel = 20
        }
    })

    local v9 = CreateRoduxApp("TrainingRoomKitSelectionApp", TrainingRoomKitSelectionApp, {}, {}, {
        Parent = p1
    })

    return function() -- line: 44
        -- upvalues: v9 (copy), src (copy)
        src.unmount(v9)
    end
end
