-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local RunService, Workspace = services.RunService, services.Workspace
local SurvivalUi = RuntimeLib.import(script, script.Parent, "survival-ui").SurvivalUi

return function(p1) -- line: 8
    -- upvalues: src (copy), RunService (copy), Workspace (copy), SurvivalUi (copy)
    local v1 = Workspace:GetServerTimeNow() + 30
    local n1 = 100
    local n2 = 0
    local v2 = os.clock() + 12
    local v3 = src.mount(src.createElement(SurvivalUi, {
        maxHealth = 100,
        waveCount = 10,
        state = 1,
        health = 100,
        endTime = v1
    }), p1)
    local connection = RunService.Heartbeat:Connect(function() -- line: 20
        -- upvalues: v1 (copy), n1 (ref), n2 (ref), v2 (copy), v3 (ref), src (copy), SurvivalUi (copy)
        if not (os.clock() - n2 > 0.2 and os.clock() < v2) then
            return
        end

        n2 = os.clock()
        n1 -= 2
        v3 = src.update(v3, src.createElement(SurvivalUi, {
            maxHealth = 100,
            waveCount = 10,
            state = 1,
            health = n1,
            endTime = v1
        }))
    end)

    return function() -- line: 33
        -- upvalues: v3 (ref), connection (copy), src (copy)
        connection:Disconnect()
        src.unmount(v3)
    end
end
