-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local KitViewport = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "kit-shop", "ui", "misc", "kit-viewport").KitViewport
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local GiftingCore = RuntimeLib.import(script, script.Parent, "gifting-core").GiftingCore

return function(p1) -- line: 8
    -- upvalues: src (copy), KitViewport (copy), CreateRoduxApp (copy), BedwarsKit (copy), GiftingCore (copy)
    local v1 = CreateRoduxApp("GiftingApp", GiftingCore, {
        Gift = {
            name = "Grim Reaper",
            price = 399,
            devProductId = 123,
            customImage = src.createElement(KitViewport, {
                BackgroundTransparency = 1,
                SizeConstraint = "RelativeYY",
                Kit = BedwarsKit.GRIM_REAPER,
                Size = UDim2.fromScale(1, 1),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5)
            })
        }
    }, {}, {
        Parent = p1
    })

    return function() -- line: 26
        -- upvalues: v1 (copy), src (copy)
        return src.unmount(v1)
    end
end
