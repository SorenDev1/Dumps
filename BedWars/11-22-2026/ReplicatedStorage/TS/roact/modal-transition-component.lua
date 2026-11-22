-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "flipper", "src")
local SingleMotor, Spring = src.SingleMotor, src.Spring
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local BindingFromMotor = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "binding-util").BindingFromMotor
local ModalTransitionComponent = src2.Component:extend("ModalTransitionComponent")

function ModalTransitionComponent.init(p1, p2) -- line: 12
    -- upvalues: SingleMotor (copy), Spring (copy), Maid (copy), BindingFromMotor (copy)
    p1._maid = Maid.new()
    p1.ScaleMotor = SingleMotor.new(0)
    p1.ScaleBinding = BindingFromMotor(p1.ScaleMotor)
    p1._maid:GiveTask(p2.Close:Connect(function(p3) -- line: 16
        -- upvalues: p1 (copy), p2 (copy), Spring (copy)
        p1.ScaleMotor:setGoal(Spring.new(0, {
            dampingRatio = 1,
            frequency = p2.CloseSpeed
        }))
        p1.ScaleMotor:onComplete(function() -- line: 21
            -- upvalues: p3 (copy), p1 (copy)
            p1._maid:DoCleaning()

            if p3 then
                p3()
            end
        end)
    end))
end

function ModalTransitionComponent.didMount(p4) -- line: 29
    -- upvalues: Spring (copy)
    local ScaleMotor = p4.ScaleMotor
    local OpenSpeed = p4.props.OpenSpeed
    local v1, v2

    if OpenSpeed == 0 then
        v2 = false
    elseif OpenSpeed == OpenSpeed and OpenSpeed then
        v1 = OpenSpeed
        v2 = true
    else
        v2 = false
    end

    if not v2 then
        v1 = 3.5
    end

    local t1 = {
        frequency = v1
    }

    t1.dampingRatio = 0.8
    ScaleMotor:setGoal(Spring.new(1, t1))
end

function ModalTransitionComponent.render(p5) -- line: 41
    -- upvalues: src2 (copy)
    local t2 = {
        Active = true,
        BackgroundTransparency = 1,
        AnchorPoint = p5.props.AnchorPoint,
        Position = p5.props.Position,
        Size = p5.props.Size
    }
    local t3 = {
        src2.createElement("UIScale", {
            Scale = p5.ScaleBinding
        })
    }
    local v3 = #t3
    local v4 = p5.props[src2.Children]

    if v4 then
        for v5, v6 in v4 do
            if type(v5) == "number" then
                t3[v3 + v5] = v6
            else
                t3[v5] = v6
            end
        end
    end

    return src2.createElement("Frame", t2, t3)
end

function ModalTransitionComponent.willUnmount(p6) -- line: 67
    p6._maid:DoCleaning()
end

ModalTransitionComponent.defaultProps = {
    CloseSpeed = 6
}

return ModalTransitionComponent
