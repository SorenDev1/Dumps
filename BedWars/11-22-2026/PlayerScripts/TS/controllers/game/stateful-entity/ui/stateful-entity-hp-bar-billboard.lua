-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local StatefulEntityHpBar = RuntimeLib.import(script, script.Parent, "stateful-entity-hp-bar").StatefulEntityHpBar

local function v1(p1, p2) -- line: 7
    -- upvalues: src (copy), StatefulEntityHpBar (copy)
    local _ = p2.useState
    local maxDistance = p1.maxDistance
    local v2 = if maxDistance ~= 0 and maxDistance == maxDistance and maxDistance then p1.maxDistance else 35

    return src.createFragment({
        StatefulEntityHpBar = src.createElement("BillboardGui", {
            AlwaysOnTop = true,
            Adornee = if p1.adornee then p1.adornee elseif p1.gameEntity:IsA("Model") then p1.gameEntity.PrimaryPart else p1.gameEntity,
            StudsOffset = p1.hpBarOffset,
            Size = p1.size or UDim2.fromScale(5, 0.35),
            MaxDistance = v2,
            DistanceLowerLimit = v2,
            DistanceUpperLimit = v2
        }, {
            src.createElement(StatefulEntityHpBar, {
                AppId = "StatefulEntityHpBar_" .. p1.gameEntity.Name,
                gameEntity = p1.gameEntity,
                serverInstance = p1.serverInstance,
                barColor = p1.barColor
            })
        })
    })
end

local v3 = src2.new(src)(v1)

return {
    StatefulEntityHpBarBillboard = src3.connect(function(_, p4) -- line: 31
        local t3 = {}

        for v4, v5 in p4 do
            t3[v4] = v5
        end

        return t3
    end)(v3)
}
