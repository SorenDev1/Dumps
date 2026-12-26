-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local DeviceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").DeviceUtil
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local getPlayerKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "kit-util").getPlayerKitSkin

return {
    useCardUiTheme = function(p1, p2) -- useCardUiTheme | line: 8
        -- upvalues: DeviceUtil (copy), Players (copy), BedwarsKitSkin (copy), BedwarsKitSkinMeta (copy), getPlayerKitSkin (copy)
        local useState, useEffect = p1.useState, p1.useEffect
        local v1, v2 = useState(if DeviceUtil.isHoarceKat() then BedwarsKitSkin.DEFAULT else getPlayerKitSkin(Players.LocalPlayer))

        useEffect(function() -- line: 12
            -- upvalues: p2 (copy), v2 (copy), DeviceUtil (copy), Players (copy), getPlayerKitSkin (copy)
            if DeviceUtil.isHoarceKat() or p2 ~= nil then
                return nil
            end

            local LocalPlayer = Players.LocalPlayer

            local function v3() -- line: 17
                -- upvalues: LocalPlayer (copy), v2 (copy), getPlayerKitSkin (copy)
                return v2(getPlayerKitSkin(LocalPlayer))
            end

            local connection = LocalPlayer:GetAttributeChangedSignal("KitSkin"):Connect(v3)

            v2(getPlayerKitSkin(LocalPlayer))

            return function() -- line: 22
                -- upvalues: connection (copy)
                return connection:Disconnect()
            end
        end, { p2 })

        local card = BedwarsKitSkinMeta[p2 or v1].card

        if card ~= nil then
            card = card.ui
        end

        return card
    end
}
