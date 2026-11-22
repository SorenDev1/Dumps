-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ConfettiGroup, DarkBackground, DeviceUtil, SlideIn = out.ConfettiGroup, out.DarkBackground, out.DeviceUtil, out.SlideIn
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local ClanProfileCore = RuntimeLib.import(script, script.Parent, "clan-profile-core").ClanProfileCore
local ClanProfileBase = src.PureComponent:extend("ClanProfileBase")

function ClanProfileBase.init(_) -- line: 14
end

function ClanProfileBase.render(p2) -- line: 16
    -- upvalues: ConfettiGroup (copy), DarkBackground (copy), DeviceUtil (copy), SlideIn (copy), src (copy), ClanProfileCore (copy)
    local t1 = {
        DisplayOrder = 20,
        ResetOnSpawn = false,
        IgnoreGuiInset = DeviceUtil.isSmallScreen()
    }
    local t2 = {
        src.createElement(DarkBackground, {
            AppId = p2.props.AppId
        })
    }
    local v1 = #t2
    local t3 = {}
    local v2 = #t3
    local v3 = p2.props.newClan and src.createElement(ConfettiGroup, {
        Lifetime = 10
    })

    if v3 then
        t3[v2 + 1] = v3
    end

    local v4 = #t3
    local t4 = {}

    for v5, v6 in p2.props do
        t4[v5] = v6
    end

    t3[v4 + 1] = src.createElement(ClanProfileCore, t4)
    t2[v1 + 1] = src.createElement(SlideIn, {}, t3)

    return src.createElement("ScreenGui", t1, t2)
end

return {
    ClanProfileApp = src2.connect(function(p3, p4) -- line: 46
        local t5 = {
            store = p3
        }

        for v7, v8 in p4 do
            t5[v7] = v8
        end

        return t5
    end)(ClanProfileBase)
}
