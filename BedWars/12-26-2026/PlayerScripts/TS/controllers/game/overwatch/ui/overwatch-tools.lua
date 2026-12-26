-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Button = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Button
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local KitResourceMarkers = RuntimeLib.import(script, script.Parent, "kit-resource-markers").KitResourceMarkers

local function v1(p1, p2) -- line: 10
    -- upvalues: Button (copy), KnitClient (copy), src (copy), default (copy), Theme (copy), KitResourceMarkers (copy)
    local target, resourceKit = p1.target, p1.resourceKit
    local useState, useEffect = p2.useState, p2.useEffect
    local v2 = KnitClient.Controllers.OverwatchController:canObserve()
    local v3, v4 = useState(true)
    local v5, v6 = useState(false)
    local v7, v8 = useState({
        target = target
    })

    useEffect(function() -- line: 21
        -- upvalues: v6 (copy)
        v6(false)
    end, { target, resourceKit })
    useEffect(function() -- line: 24
        -- upvalues: target (copy), v2 (copy), v3 (copy), v8 (copy), default (copy)
        if not (v2 and v3) then
            return nil
        end

        v8({
            target = target
        })

        local v9 = true
        local v10

        task.spawn(function() -- line: 33
            -- upvalues: v9 (ref), v10 (ref), target (copy), v8 (copy), default (copy)
            local WatchCameraPerspective = default.Client:Get("WatchCameraPerspective")
            local SpectatedCameraPerspective = default.Client:Get("SpectatedCameraPerspective")

            if not v9 then
                return nil
            end

            local connection = SpectatedCameraPerspective:Connect(function(p3, p4) -- line: 39
                -- upvalues: target (copy), v8 (copy)
                if p3 == target then
                    v8({
                        target = target,
                        firstPerson = p4
                    })
                end
            end)

            WatchCameraPerspective:SendToServer(target)

            v10 = function() -- line: 48
                -- upvalues: WatchCameraPerspective (copy), connection (copy)
                connection:Disconnect()
                WatchCameraPerspective:SendToServer()
            end
        end)

        return function() -- line: 53
            -- upvalues: v9 (ref), v10 (ref)
            v9 = false

            local v11 = v10

            if v11 ~= nil then
                v11()
            end
        end
    end, { v2, v3, target })

    if not v2 then
        return src.createFragment()
    end

    local firstPerson = if v7.target == target then v7.firstPerson else nil
    local v12 = if firstPerson == nil then "CAMERA UNKNOWN" elseif firstPerson then "1ST PERSON" else "3RD PERSON"
    local t1 = {}
    local createFragment = src.createFragment
    local t2 = {}
    local createElement = src.createElement
    local t3 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(0.17, 1)
    }

    if not v3 then
        v12 = "CAMERA OFF"
    end

    t3.Text = "<b>" .. v12 .. "</b>"
    t3.BackgroundColor3 = if v3 then Theme.backgroundPrimary else Theme.backgroundTertiaryCard

    function t3.OnClick() -- line: 72
        -- upvalues: v4 (copy)
        return v4(function(p5) -- line: 73
            return not p5
        end)
    end

    t2.CameraPerspective = createElement(Button, t3)
    t1.CameraPerspective = createFragment(t2)

    local v13 = #t1
    local v14 = resourceKit and src.createFragment({
        KitResources = src.createElement(Button, {
            LayoutOrder = 3,
            Size = UDim2.fromScale(0.23, 1),
            Text = "<b>KIT RESOURCES " .. (v5 and "ON" or "OFF") .. "</b>",
            BackgroundColor3 = if v5 then Theme.backgroundPrimary else Theme.backgroundTertiaryCard,
            OnClick = function() -- OnClick | line: 87
                -- upvalues: v6 (copy)
                return v6(function(p6) -- line: 88
                    return not p6
                end)
            end
        })
    })

    if v14 then
        t1[v13 + 1] = v14
    end

    local v15 = #t1
    local v16 = resourceKit and v5 and src.createElement(KitResourceMarkers, {
        target = target
    })

    if v16 then
        t1[v15 + 1] = v16
    end

    return src.createFragment(t1)
end

return {
    OverwatchTools = src2.new(src)(v1, {
        componentType = "PureComponent"
    })
}
