-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local TravelingMerchantUnlockCountdown = RuntimeLib.import(script, script.Parent, "traveling-merchant-unlock-countdown").TravelingMerchantUnlockCountdown

return function(p1) -- line: 7
    -- upvalues: make (copy), src (copy), Workspace (copy), TravelingMerchantUnlockCountdown (copy)
    local v1 = make("MeshPart", {
        Position = Vector3.new(0, 0, 0),
        Size = Vector3.new(1, 1, 1),
        Anchored = true,
        CanCollide = false,
        CanTouch = false,
        Parent = Workspace
    })
    local v2 = src.mount(src.createElement(TravelingMerchantUnlockCountdown, {
        shopOpensIn = 20,
        wagonInstance = v1
    }), p1)

    return function() -- line: 24
        -- upvalues: v1 (copy), v2 (copy), src (copy)
        src.unmount(v2)
        v1:Destroy()
    end
end
