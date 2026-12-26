-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Empty, ProgressBar = out.Empty, out.ProgressBar
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local BeastKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "beast", "beast-util").BeastKit
local BeastBloodlustBar = src.Component:extend("BeastBloodlustBar")

function BeastBloodlustBar.init(p1, _) -- line: 12
    p1.state = {
        bloodlust = p1:getBloodlust()
    }
end

function BeastBloodlustBar.getBloodlust(_) -- line: 17
    -- upvalues: Players (copy)
    local BeastBloodlust = Players.LocalPlayer:GetAttribute("BeastBloodlust")

    if type(BeastBloodlust) == "number" then
        return BeastBloodlust
    end

    return 0
end

function BeastBloodlustBar.didMount(p4) -- line: 21
    -- upvalues: Players (copy)
    p4.bloodlustSignal = Players.LocalPlayer:GetAttributeChangedSignal("BeastBloodlust"):Connect(function() -- line: 22
        -- upvalues: p4 (copy)
        p4:setState({
            bloodlust = p4:getBloodlust()
        })
    end)
end

function BeastBloodlustBar.willUnmount(p5) -- line: 28
    local bloodlustSignal = p5.bloodlustSignal

    if bloodlustSignal ~= nil then
        bloodlustSignal:Disconnect()
    end
end

function BeastBloodlustBar.render(p6) -- line: 34
    -- upvalues: Empty (copy), ProgressBar (copy), src (copy), BeastKit (copy)
    local v2 = math.clamp(p6.state.bloodlust / BeastKit.BloodlustRequired, 0.001, 1)
    local t1 = {
        Size = p6.props.Size,
        Position = p6.props.Position,
        AnchorPoint = p6.props.AnchorPoint
    }
    local t2 = {}
    local v3 = #t2
    local t3 = {
        Hide = false,
        Progress = v2,
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }
    local ProgressBarConfig = p6.props.ProgressBarConfig

    if ProgressBarConfig then
        for v4, v5 in ProgressBarConfig do
            t3[v4] = v5
        end
    end

    local t4 = {}
    local v6 = #t4
    local v7 = p6.props[src.Children]

    if v7 then
        for v8, v9 in v7 do
            if type(v8) == "number" then
                t4[v6 + v8] = v9
            else
                t4[v8] = v9
            end
        end
    end

    t2[v3 + 1] = src.createElement(ProgressBar, t3, t4)

    return src.createElement(Empty, t1, t2)
end

return {
    BeastBloodlustBar = BeastBloodlustBar
}
