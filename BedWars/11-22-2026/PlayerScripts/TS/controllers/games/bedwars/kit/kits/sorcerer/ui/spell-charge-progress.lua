-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ProgressBar = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ProgressBar
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local RunService, Workspace = services.RunService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local SorcererBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "sorcerer-balance").SorcererBalance
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 12
    -- upvalues: ProgressBar (copy), src (copy), RunService (copy), Workspace (copy), ClientSyncEvents (copy), SorcererBalance (copy), Theme (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(0)

    useEffect(function() -- line: 16
        -- upvalues: p1 (copy), v3 (copy), RunService (copy), Workspace (copy), ClientSyncEvents (copy), SorcererBalance (copy)
        local ServerTimeNow = Workspace:GetServerTimeNow()
        local v4 = SorcererBalance.getSorcererTierData(SorcererBalance.HIGHEST_TIER)
        local v5 = ServerTimeNow + ClientSyncEvents.CastTimeModifierCheck:fire(v4.secCharge).castTime - ServerTimeNow
        local castTime = ClientSyncEvents.CastTimeModifierCheck:fire(SorcererBalance.getSorcererTierData(p1.maxTier).secCharge).castTime
        local v6 = castTime / ClientSyncEvents.CastTimeModifierCheck:fire(v4.secCharge).castTime
        local connection

        connection = RunService.Heartbeat:Connect(function(_) -- line: 24
            -- upvalues: ServerTimeNow (copy), v5 (copy), castTime (copy), v6 (copy), connection (ref), v3 (copy), Workspace (copy)
            local v7 = Workspace:GetServerTimeNow() - ServerTimeNow

            if castTime <= v7 then
                v3(v6)
                connection:Disconnect()
            end

            v3((math.clamp(v7 / v5, 0, 1)))
        end)

        return function() -- line: 33
            -- upvalues: connection (ref)
            connection:Disconnect()
        end
    end, {})

    return src.createElement(ProgressBar, {
        GradientRotation = 0,
        AcceptZero = true,
        Pills = 3,
        DividerTransparency = 0.5,
        Size = Theme.actionBarProgressBarSize:Lerp(UDim2.fromScale(0, 0), 0.3),
        Progress = v2,
        BarGradient = ColorSequence.new(Color3.fromRGB(250, 171, 255), Color3.fromRGB(235, 23, 255))
    })
end

return {
    SpellChargeComponent = src2.new(src)(v1)
}
