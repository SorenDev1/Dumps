-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local IClientBlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out", "client", "client-block-engine").IClientBlockEngine
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local BedwarsUI = RuntimeLib.import(script, script.Parent.Parent.Parent, "ui", "bedwars-ui").BedwarsUI
local BlockEngineCharacter = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-engine-character").BlockEngineCharacter
local network = RuntimeLib.import(script, script.Parent.Parent, "network")
local BreakBlockEventZap, PlaceBlockEventZap = network.BreakBlockEventZap, network.PlaceBlockEventZap
local t1 = {
    mobileActionButtonPosition = BedwarsUI:getActionMobileButtonPosition() - UDim2.fromScale(0.08, 0),
    breakBlockRemoteZap = BreakBlockEventZap
}

t1.placeBlockRemoteZap = PlaceBlockEventZap

local v1 = IClientBlockEngine.new(t1)

BlockEngineCharacter.setup()
RuntimeLib.Promise.defer(function() -- line: 20
    -- upvalues: default (copy), Workspace (copy), v1 (copy)
    local v2 = Workspace:WaitForChild("BlockHandlersReady", 10)

    if v2 then
        if v2:IsA("BoolValue") then
            if v2.Value then
                v1:startBlockReplication()
            end

            return
        end

        default.Warn("[ClientBlockEngine] Workspace.BlockHandlersReady is not a BoolValue")
    else
        default.Warn("[ClientBlockEngine] Timed out waiting for Workspace.BlockHandlersReady")
    end

    return nil
end)

return {
    ClientBlockEngine = v1
}
