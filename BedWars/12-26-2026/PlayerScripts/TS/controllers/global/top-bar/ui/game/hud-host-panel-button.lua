-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, AudioManager = out.DeviceUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "custom-match", "custom-match-role")
local CustomMatchRole, CustomMatchRoleAttribute = v1.CustomMatchRole, v1.CustomMatchRoleAttribute
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local TopBarButton = RuntimeLib.import(script, script.Parent.Parent, "top-bar-button").TopBarButton

local function v2(p1, p2) -- line: 18
    -- upvalues: Flamework (copy), DeviceUtil (copy), AudioManager (copy), KnitClient (copy), src (copy), Players (copy), BedwarsAppIds (copy), CustomMatchRole (copy), CustomMatchRoleAttribute (copy), GameSound (copy), TopBarButton (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v3, v4 = useState(false)

    useEffect(function() -- line: 22
        -- upvalues: v4 (copy), DeviceUtil (copy), KnitClient (copy), Players (copy), CustomMatchRole (copy), CustomMatchRoleAttribute (copy)
        if DeviceUtil.isHoarceKat() then
            return nil
        end

        local v5 = KnitClient.Controllers.PermissionController:hasAnyPermissions({ "anticheat_mod", "admin", "artist", "director", "tester" })

        if v5 then
            v4(true)

            return nil
        end

        local function v6() -- line: 32
            -- upvalues: v5 (copy), v4 (copy), Players (copy), CustomMatchRole (copy), CustomMatchRoleAttribute (copy)
            local Attribute = Players.LocalPlayer:GetAttribute(CustomMatchRoleAttribute)
            local v7 = v5

            if not v5 then
                v7 = Attribute == CustomMatchRole.COHOST or Attribute == CustomMatchRole.HOST
            end

            v4(v7)
        end

        local Attribute = Players.LocalPlayer:GetAttribute(CustomMatchRoleAttribute)

        v4(Attribute == CustomMatchRole.COHOST or Attribute == CustomMatchRole.HOST)

        local connection = Players.LocalPlayer:GetAttributeChangedSignal(CustomMatchRoleAttribute):Connect(v6)

        return function() -- line: 38
            -- upvalues: connection (copy)
            connection:Disconnect()
        end
    end, {})
    useEffect(function() -- line: 42
        -- upvalues: p1 (copy), v4 (copy), Players (copy)
        local LocalPlayerId = p1.LocalPlayerId

        if LocalPlayerId == nil then
            LocalPlayerId = Players.LocalPlayer.UserId
        end

        if LocalPlayerId == p1.CustomHostUserId then
            v4(true)
        end
    end, { p1.CustomHostUserId })

    local t1 = {}
    local v9 = #t1
    local v10 = v3 and src.createElement(TopBarButton, {
        Text = "HOST PANEL",
        LayoutOrder = p1.LayoutOrder,
        OnClick = function() -- OnClick | line: 58
            -- upvalues: Flamework (copy), AudioManager (copy), BedwarsAppIds (copy), GameSound (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.CUSTOM_MATCH_HOST_PANEL, {})
            AudioManager:playAudio(GameSound.UI_OPEN_2)
        end
    })

    if v10 then
        t1[v9 + 1] = v10
    end

    return src.createFragment(t1)
end

local v11 = src2.new(src)(v2)

return {
    HudHostPanelButton = src3.connect(function(p3, p4) -- line: 69
        local t2 = {}

        for v12, v13 in p4 do
            t2[v12] = v13
        end

        local customMatch = p3.Game.customMatch

        t2.CustomHostUserId = if customMatch ~= nil then customMatch.hostUserId else customMatch

        return t2
    end)(v11)
}
