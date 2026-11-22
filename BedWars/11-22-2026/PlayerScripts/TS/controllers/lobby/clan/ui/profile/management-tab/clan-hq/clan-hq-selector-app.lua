-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DarkBackground, DeviceUtil, SlideIn = out.DarkBackground, out.DeviceUtil, out.SlideIn
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local ClanProfileTab = RuntimeLib.import(script, script.Parent.Parent.Parent, "clan-profile-core").ClanProfileTab
local BackgroundMusicSelectorWidget = RuntimeLib.import(script, script.Parent, "background-music-selector-widget").BackgroundMusicSelectorWidget
local ClanHqSelectorType = RuntimeLib.import(script, script.Parent, "clan-hq-selector-type").ClanHqSelectorType
local SkyboxSelectorWidget = RuntimeLib.import(script, script.Parent, "skybox-selector-widget").SkyboxSelectorWidget

local function v1(p1, p2) -- line: 16
    -- upvalues: Flamework (copy), DarkBackground (copy), DeviceUtil (copy), SlideIn (copy), src (copy), BedwarsAppIds (copy), ClanProfileTab (copy), BackgroundMusicSelectorWidget (copy), ClanHqSelectorType (copy), SkyboxSelectorWidget (copy)
    local _ = p2.useState
    local myClanId = p1.myClanId
    local createElement, t1, v2, createElement2, SlideIn2, t2, t3, v3, v4

    if myClanId == "" then
        v4 = true
    elseif myClanId then
        createElement = src.createElement
        t1 = {
            DisplayOrder = 20,
            ResetOnSpawn = false,
            IgnoreGuiInset = DeviceUtil.isSmallScreen()
        }
        v2 = src.createElement(DarkBackground, {
            AppId = p1.AppId,
            OnClick = function() -- OnClick | line: 29
                -- upvalues: p1 (copy), Flamework (copy), BedwarsAppIds (copy), ClanProfileTab (copy)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.CLAN_PROFILE, {
                    ClanId = p1.myClanId,
                    tab = ClanProfileTab.MANAGEMENT
                })

                return true
            end
        })
        createElement2 = src.createElement
        SlideIn2 = SlideIn
        t2 = {}
        t3 = {}
        v3 = if p1.type == ClanHqSelectorType.BACKGROUND_MUSIC then src.createElement(BackgroundMusicSelectorWidget, {
            AppId = p1.AppId,
            store = p1.store
        }) else src.createElement(SkyboxSelectorWidget, {
            AppId = p1.AppId,
            store = p1.store
        })
        v4 = false
    else
        v4 = true
    end

    if v4 then
        return src.createFragment()
    end

    t3[1] = v3

    return createElement("ScreenGui", t1, {
        v2,
        createElement2(SlideIn2, t2, t3)
    })
end

local v5 = src2.new(src)(v1)

return {
    ClanHqSelectorApp = src3.connect(function(p3, p4) -- line: 49
        local t5 = {}

        for v6, v7 in p4 do
            t5[v6] = v7
        end

        t5.store = p3
        t5.myClanId = p3.Clans.myClanId

        local myClan = p3.Clans.myClan

        t5.clanHq = if myClan ~= nil then myClan.clanHq else myClan

        return t5
    end)(v5)
}
