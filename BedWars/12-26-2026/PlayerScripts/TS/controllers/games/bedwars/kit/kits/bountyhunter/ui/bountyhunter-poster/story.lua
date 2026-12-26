-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local BountyHunterPoster = RuntimeLib.import(script, script.Parent, "bountyhunter-poster").BountyHunterPoster

return function(p1) -- line: 9
    -- upvalues: src (copy), Players (copy), CreateRoduxApp (copy), ClientStore (copy), BedwarsKit (copy), BountyHunterPoster (copy)
    local t1 = {
        UserId = 1,
        Name = "Vulcan"
    }

    ClientStore:dispatch({
        type = "KitBountyHunterSetTarget",
        bountyHunterTarget = Players.LocalPlayer or t1
    })
    ClientStore:dispatch({
        type = "BedwarsSetKits",
        userId = 1,
        kit = BedwarsKit.VULCAN
    })

    local v1 = CreateRoduxApp("BountyHunterPoster", BountyHunterPoster, {}, {}, {
        Parent = p1
    })

    return function() -- line: 26
        -- upvalues: v1 (copy), src (copy)
        return src.unmount(v1)
    end
end
