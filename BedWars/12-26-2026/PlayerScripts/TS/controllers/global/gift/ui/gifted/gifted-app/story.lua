-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local KitViewport = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "kit-shop", "ui", "misc", "kit-viewport").KitViewport
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local OfflinePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "offline-player-util").OfflinePlayerUtil
local GiftedApp = RuntimeLib.import(script, script.Parent, "gifted-app").GiftedApp

return function(p1) -- line: 9
    -- upvalues: src (copy), KitViewport (copy), CreateRoduxApp (copy), BedwarsKit (copy), OfflinePlayerUtil (copy), GiftedApp (copy)
    local v1 = CreateRoduxApp("GiftedApp", GiftedApp, {
        giftName = "Grim Reaper",
        message = "Happy birthday buddy xd 🎂",
        giftCustomImage = src.createElement(KitViewport, {
            BackgroundTransparency = 1,
            SizeConstraint = "RelativeYY",
            Kit = BedwarsKit.GRIM_REAPER,
            Size = UDim2.fromScale(1, 1),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5)
        }),
        fromPlayer = OfflinePlayerUtil.Dummy.LongNameMan
    }, {}, {
        Parent = p1
    })

    return function() -- line: 25
        -- upvalues: v1 (copy), src (copy)
        return src.unmount(v1)
    end
end
