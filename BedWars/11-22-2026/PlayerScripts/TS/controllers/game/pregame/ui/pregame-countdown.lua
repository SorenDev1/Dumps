-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BasicCountdownCard = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").BasicCountdownCard
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local PregameCountdown = src.Component:extend("PregameCountdown")

function PregameCountdown.init(_) -- line: 9
end

function PregameCountdown.render(p2) -- line: 11
    -- upvalues: BasicCountdownCard (copy), src (copy), Theme (copy)
    return src.createElement(BasicCountdownCard, {
        EndOSTime = p2.props.store.Game.startTime,
        Text = p2.props.store.Game.kitSelectionEnded and "Loading... Match starting in {0}" or "Match starting in {0}",
        Size = Theme.centerTopAnnouncementCardSize,
        Position = UDim2.new(0.5, 0, 0, 1),
        AnchorPoint = Vector2.new(0.5, 0)
    })
end

return {
    PregameCountdownWrapper = function(p3) -- PregameCountdownWrapper | line: 21
        -- upvalues: src (copy), PregameCountdown (copy)
        return src.createElement("ScreenGui", {
            ResetOnSpawn = false
        }, {
            src.createElement(PregameCountdown, {
                store = p3.store
            })
        })
    end,
    PregameCountdown = PregameCountdown
}
