-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local ServerBrowser = RuntimeLib.import(script, script.Parent, "server-browser").ServerBrowser

return function(p1) -- line: 5
    -- upvalues: src (copy), ServerBrowser (copy)
    local v1 = src.mount(src.createElement(ServerBrowser), p1)

    return function() -- line: 7
        -- upvalues: v1 (copy), src (copy)
        return src.unmount(v1)
    end
end
