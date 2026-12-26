-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DarkBackground, SlideIn = out.DarkBackground, out.SlideIn
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local ConfirmationModal = RuntimeLib.import(script, script.Parent, "confirmation-modal").ConfirmationModal
local ConfirmationModalBase = src.PureComponent:extend("ConfirmationModalBase")

function ConfirmationModalBase.init(_) -- line: 12
end

function ConfirmationModalBase.render(p2) -- line: 14
    -- upvalues: DarkBackground (copy), SlideIn (copy), src (copy), ConfirmationModal (copy)
    local t1 = {
        DisplayOrder = 1600,
        ResetOnSpawn = false
    }
    local t2 = {
        src.createElement(DarkBackground, {
            BackgroundTransparency = 0.2,
            AppId = p2.props.AppId
        })
    }
    local v1 = #t2
    local t3 = {}
    local v2 = #t3
    local t4 = {}

    for v3, v4 in p2.props do
        t4[v3] = v4
    end

    t3[v2 + 1] = src.createElement(ConfirmationModal, t4)
    t2[v1 + 1] = src.createElement(SlideIn, {}, t3)

    return src.createElement("ScreenGui", t1, t2)
end

return {
    ConfirmationModalApp = src2.connect(function(p3, p4) -- line: 37
        local t5 = {
            store = p3
        }

        for v5, v6 in p4 do
            t5[v5] = v6
        end

        return t5
    end)(ConfirmationModalBase)
}
