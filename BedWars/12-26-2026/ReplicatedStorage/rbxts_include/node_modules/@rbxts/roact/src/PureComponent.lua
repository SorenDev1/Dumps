-- https://lua.expert

local Component = require(script.Parent.Component)
local PureComponent = Component:extend("PureComponent")

PureComponent.extend = Component.extend

function PureComponent.shouldUpdate(p1, p2, p3) -- line: 15
    if p3 ~= p1.state then
        return true
    end

    if p2 ~= p1.props then
        for v1, v2 in pairs(p2) do
            if p1.props[v1] ~= v2 then
                return true
            end
        end

        for v3, v4 in pairs(p1.props) do
            if p2[v3] ~= v4 then
                return true
            end
        end
    end

    return false
end

return PureComponent
