-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local EngineerFilmEffect = RuntimeLib.import(script, script.Parent, "engineer-film-effect").EngineerFilmEffect

return function(p1) -- line: 6
    -- upvalues: src (copy), CreateRoduxApp (copy), EngineerFilmEffect (copy)
    local v1 = CreateRoduxApp("EngineerFilmEffect", EngineerFilmEffect, {
        transparency = 0.9
    }, {}, {
        Parent = p1
    })

    return function() -- line: 12
        -- upvalues: v1 (copy), src (copy)
        return src.unmount(v1)
    end
end
