-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local KitViewport = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "global", "kit-shop", "ui", "misc", "kit-viewport").KitViewport
local KitUpperViewport = src.Component:extend("KitUpperViewport")

function KitUpperViewport.init(_, _) -- line: 9
end

function KitUpperViewport.render(p3) -- line: 11
    -- upvalues: v1 (copy), src (copy), KitViewport (copy)
    local v2 = v1.copy(p3.props)

    v2.kit = nil
    v2[src.Children] = nil

    local t1 = {
        Kit = p3.props.kit
    }
    local t2 = {}
    local v3 = #t2
    local v4 = p3.props[src.Children]

    if v4 then
        for v5, v6 in v4 do
            if type(v5) == "number" then
                t2[v3 + v5] = v6
            else
                t2[v5] = v6
            end
        end
    end

    return src.createElement(KitViewport, t1, t2)
end

return {
    KitUpperViewport = KitUpperViewport
}
