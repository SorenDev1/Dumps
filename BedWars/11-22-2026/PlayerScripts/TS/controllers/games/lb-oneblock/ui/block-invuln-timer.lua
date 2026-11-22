-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Countdown = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Countdown
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")

local function v1(p1, p2) -- line: 6
    -- upvalues: Countdown (copy), src (copy)
    local _ = p2.useState

    return src.createFragment({
        BlockInvuln = src.createElement("BillboardGui", {
            StudsOffsetWorldSpace = Vector3.new(0, 3, 0),
            ResetOnSpawn = false,
            MaxDistance = 150,
            Adornee = p1.Adornee,
            Size = UDim2.fromScale(8, 2)
        }, {
            src.createElement(Countdown, {
                EndTime = p1.EndTime,
                CountdownConfig = {
                    days = false,
                    hours = false,
                    minutes = false,
                    seconds = true
                }
            }, {
                src.createElement("UIStroke", {
                    Thickness = 2
                })
            })
        })
    })
end

return {
    BlockInvulnTimer = src2.new(src)(v1)
}
