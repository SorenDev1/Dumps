-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local SuspectDetections = RuntimeLib.import(script, script.Parent, "suspect-detections").SuspectDetections

return function(p1) -- line: 5
    -- upvalues: src (copy), SuspectDetections (copy)
    local v1 = os.time()
    local t1 = {
        {
            name = "Shop exploit",
            description = "A short explanation of what this detection covers.",
            count = 2,
            countsSessions = true,
            thisMatch = 3,
            lastTime = v1
        },
        {
            name = "Blacklisted animation",
            description = "A short explanation of what this detection covers.",
            count = 4,
            countsSessions = true,
            thisMatch = 0,
            lastTime = v1 - 86400
        },
        {
            name = "Fake block break",
            description = "A short explanation of what this detection covers.",
            count = 1,
            countsSessions = true,
            thisMatch = 0,
            lastTime = v1 - 259200
        }
    }
    local v2 = src.mount(src.createElement("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.fromOffset(750, 300)
    }, {
        src.createElement("UIListLayout", {
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 12)
        }),
        src.createElement(SuspectDetections, {
            LayoutOrder = 1,
            Detections = t1
        }),
        src.createElement(SuspectDetections, {
            LayoutOrder = 2,
            Detections = {}
        })
    }), p1)

    return function() -- line: 47
        -- upvalues: v2 (copy), src (copy)
        return src.unmount(v2)
    end
end
