-- https://lua.expert

local Workspace = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace

return {
    ManageShipsBehavior = {
        name = "Manage ships",
        priority = 100,
        event = "Heartbeat",
        func = function(_, p2, p3) -- func | line: 8
            -- upvalues: Workspace (copy)
            local v1 = if p3 == nil then p3 else p3:get("ships")
            local ships = p2:get("ships")

            if ships == nil then
                ships = {}
                p2:set("ships", ships)
            end

            for v2, v3 in ships do
                v3.instance:PivotTo(v3.cframe)

                if not v3.instance:IsDescendantOf(Workspace) then
                    ships[v2] = nil
                end
            end

            if v1 then
                for v4, v5 in v1 do
                    if not ships[v4] then
                        v5.instance:Destroy()
                    end
                end
            end

            p2:set("ships", ships)
        end
    }
}
