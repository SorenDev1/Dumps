-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, Empty, ImageId, ScaleComponent = out.DeviceUtil, out.Empty, out.ImageId, out.ScaleComponent
local Party = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "lobby", "out").Party
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local HotbarKitViewport = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "hotbar", "ui", "kit", "hotbar-kit-viewport").HotbarKitViewport
local HotbarPartyMemberList = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "hotbar", "ui", "party", "hotbar-party-member-list").HotbarPartyMemberList
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local Badge = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "components", "badge").Badge
local LobbyHudMainButton = RuntimeLib.import(script, script.Parent, "lobby-hud-main-button").LobbyHudMainButton
local LobbyHudPlayButton = RuntimeLib.import(script, script.Parent, "lobby-hud-play-button").LobbyHudPlayButton
local LobbyDataLoadingIndicator = RuntimeLib.import(script, script.Parent.Parent, "lobby-data-loading-indicator").LobbyDataLoadingIndicator

local function v1(p1, p2) -- line: 22
    -- upvalues: Flamework (copy), DeviceUtil (copy), Empty (copy), ImageId (copy), ScaleComponent (copy), Party (copy), src (copy), Players (copy), HotbarKitViewport (copy), HotbarPartyMemberList (copy), ClientStore (copy), BedwarsAppIds (copy), Badge (copy), LobbyHudMainButton (copy), LobbyHudPlayButton (copy), LobbyDataLoadingIndicator (copy)
    local _ = p2.useState
    local t1 = {
        ResetOnSpawn = false
    }
    local t2 = { src.createElement(LobbyDataLoadingIndicator) }
    local v2 = #t2
    local t3 = {
        Size = UDim2.fromOffset(700, 60),
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.fromScale(0.5, DeviceUtil.isSmallScreen() and 0.8 or 0.9)
    }
    local t5 = {
        src.createElement(ScaleComponent, {
            MaximumSize = Vector2.new(DeviceUtil.isSmallScreen() and 450 or 700, DeviceUtil.isSmallScreen() and 40 or 60)
        }),
        src.createElement(HotbarPartyMemberList, {
            LayoutOrder = 1,
            store = p1.store,
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.fromScale(0.03, 0.5)
        })
    }
    local _ = #t5
    local t6 = {
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }
    local t7 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Center",
            HorizontalAlignment = "Center",
            Padding = UDim.new(0.03, 0)
        })
    }
    local v3 = #t7
    local t8 = {
        store = p1.store,
        Icon = ImageId.PARTY,
        Text = if p1.partyMemberCount > 1 then "Party (" .. tostring(p1.partyMemberCount) .. "/" .. tostring(Party.MAX_SIZE) .. ")" else "Create Party",
        OnClick = function() -- OnClick | line: 66
            -- upvalues: Flamework (copy), Players (copy), BedwarsAppIds (copy)
            local ResolvingMatchDisconnect = Players.LocalPlayer:GetAttribute("ResolvingMatchDisconnect")

            if ResolvingMatchDisconnect ~= 0 and ResolvingMatchDisconnect == ResolvingMatchDisconnect and ResolvingMatchDisconnect ~= "" and ResolvingMatchDisconnect then
                return nil
            end

            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.PARTY, {})
        end,
        FrameProps = {
            Size = UDim2.fromScale(0.25, 0.7)
        }
    }
    local t9 = {}
    local v5 = #t9
    local v6 = p1.numIncomingInvites > 0 and src.createElement(Badge, {
        Text = tostring(p1.numIncomingInvites)
    })

    if v6 then
        t9[v5 + 1] = v6
    end

    t7[v3 + 1] = src.createElement(LobbyHudMainButton, t8, t9)
    t7[v3 + 2] = src.createElement(LobbyHudPlayButton, {
        FrameProps = {
            Size = UDim2.fromScale(0.35, 1)
        }
    })
    t7[v3 + 3] = src.createElement(LobbyHudMainButton, {
        Text = "Kits",
        store = p1.store,
        OnClick = function() -- OnClick | line: 94
            -- upvalues: Flamework (copy), Players (copy), ClientStore (copy), BedwarsAppIds (copy)
            local ResolvingMatchDisconnect = Players.LocalPlayer:GetAttribute("ResolvingMatchDisconnect")

            if ResolvingMatchDisconnect ~= 0 and ResolvingMatchDisconnect == ResolvingMatchDisconnect and ResolvingMatchDisconnect ~= "" and ResolvingMatchDisconnect then
                return nil
            end

            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.KIT_SHOP_APP, {
                SelectedKit = ClientStore:getState().Bedwars.kit
            })
        end,
        FrameProps = {
            Size = UDim2.fromScale(0.25, 0.7)
        }
    }, {
        src.createElement(HotbarKitViewport, {
            store = p1.store,
            Size = UDim2.fromScale(1.5, 1.5),
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.fromScale(0.02, 0.48)
        })
    })
    t5.ButtonList = src.createElement(Empty, t6, t7)
    t2[v2 + 1] = src.createElement(Empty, t3, t5)

    return src.createElement("ScreenGui", t1, t2)
end

local v7 = src2.new(src)(v1)

return {
    LobbyHudMain = src3.connect(function(p3, p4) -- line: 119
        local t11 = {}

        for v8, v9 in p4 do
            t11[v8] = v9
        end

        t11.store = p3
        t11.partyMemberCount = #p3.Party.members + 1
        t11.numIncomingInvites = #p3.PartyInvites.incomingInvites

        return t11
    end)(v7)
}
