-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local QueueCard = RuntimeLib.import(script, script.Parent, "queue-card").QueueCard
local QueueApp = src.Component:extend("QueueApp")

function QueueApp.init(_) -- line: 9
end

function QueueApp.render(p2) -- line: 11
    -- upvalues: KnitClient (copy), src (copy), QueueCard (copy)
    return src.createFragment({
        src.createElement(QueueCard, {
            QueueData = p2.props.store.Party.queueData,
            QueueState = p2.props.store.Party.queueState,
            OnLeaveQueue = function() -- OnLeaveQueue | line: 16
                -- upvalues: KnitClient (copy)
                KnitClient.Controllers.QueueController:leaveQueue()
            end
        })
    })
end

return {
    QueueAppWrapper = function(p3) -- QueueAppWrapper | line: 23
        -- upvalues: src (copy), QueueApp (copy)
        return src.createFragment({
            QueueApp = src.createElement("ScreenGui", {
                IgnoreGuiInset = true,
                DisplayOrder = 1000,
                ResetOnSpawn = false
            }, {
                src.createElement(QueueApp, {
                    store = p3.store
                })
            })
        })
    end,
    QueueApp = QueueApp
}
