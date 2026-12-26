-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local BedHealthBarUi = RuntimeLib.import(script, script.Parent, "bed-health-bar-ui").BedHealthBarUi

return function(_) -- line: 7
    -- upvalues: make (copy), src (copy), Workspace (copy), BedHealthBarUi (copy)
    local v2 = make("Part", {
        Children = {
            (make("BillboardGui", {
                StudsOffsetWorldSpace = Vector3.new(0, 3, 0),
                MaxDistance = 110,
                Size = UDim2.fromScale(10, 3)
            }))
        },
        Parent = Workspace
    })

    v2:SetAttribute("BedPlatingAmount", 80)
    v2:SetAttribute("BedPlatingTotal", 100)
    v2:SetAttribute("Health", 100)
    v2:SetAttribute("MaxHealth", 100)

    local v3 = src.mount(src.createElement(BedHealthBarUi, {
        ShieldExpireTime = 20,
        BedBlock = v2,
        PlatingExpireTime = os.time() + 300
    }), v2)

    return function() -- line: 26
        -- upvalues: v2 (copy), v3 (copy), src (copy)
        src.unmount(v3)
        v2:Destroy()
    end
end
