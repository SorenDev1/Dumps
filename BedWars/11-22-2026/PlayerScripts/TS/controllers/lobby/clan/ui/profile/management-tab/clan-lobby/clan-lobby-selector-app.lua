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
local ClanLobbySelectorType = RuntimeLib.import(script, script.Parent, "clan-lobby-selector-type").ClanLobbySelectorType
local ClanTagSelectorWidget = RuntimeLib.import(script, script.Parent, "clan-tag-selector-widget").ClanTagSelectorWidget
local PodiumBannerSelectorWidget = RuntimeLib.import(script, script.Parent, "podium-banner-selector-widget").PodiumBannerSelectorWidget

local function v1(p1) -- line: 16
    -- upvalues: Flamework (copy), DarkBackground (copy), DeviceUtil (copy), SlideIn (copy), src (copy), BedwarsAppIds (copy), ClanProfileTab (copy), ClanLobbySelectorType (copy), ClanTagSelectorWidget (copy), PodiumBannerSelectorWidget (copy)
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
            OnClick = function() -- OnClick | line: 28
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
        v3 = if p1.type == ClanLobbySelectorType.PODIUM_BANNER then src.createElement(PodiumBannerSelectorWidget, {
            AppId = p1.AppId,
            store = p1.store
        })
            elseif p1.type == ClanLobbySelectorType.CLAN_TAG_COLOR then src.createElement(ClanTagSelectorWidget, {
                AppId = p1.AppId,
                store = p1.store
            })
            else src.createFragment()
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
    ClanLobbySelectorApp = src3.connect(function(p2, p3) -- line: 48
        local t5 = {}

        for v6, v7 in p3 do
            t5[v6] = v7
        end

        t5.store = p2
        t5.myClanId = p2.Clans.myClanId

        return t5
    end)(v5)
}
