-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Empty, ScaleComponent, AudioManager, WidgetComponent = out.Empty, out.ScaleComponent, out.AudioManager, out.WidgetComponent
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local ClanCreateTab = RuntimeLib.import(script, script.Parent, "create", "clan-create-tab").ClanCreateTab
local ClanMenuInvites = RuntimeLib.import(script, script.Parent, "invites", "clan-menu-invites").ClanMenuInvites
local ClanMenuSearchTab = RuntimeLib.import(script, script.Parent, "search", "clan-menu-search-tab").ClanMenuSearchTab
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.SEARCH = "search"
t1.search = "SEARCH"
self.INVITES = "invites"
t1.invites = "INVITES"
self.CREATE = "create"
t1.create = "CREATE"

local t4 = {
    {
        text = "Search",
        layoutOrder = 1,
        value = self.SEARCH
    },
    {
        text = "Invites",
        layoutOrder = 2,
        value = self.INVITES
    },
    {
        text = "Create",
        layoutOrder = 3,
        value = self.CREATE
    }
}

local function v3(p1, p2) -- line: 43
    -- upvalues: Flamework (copy), Empty (copy), ScaleComponent (copy), AudioManager (copy), WidgetComponent (copy), v1 (copy), src (copy), GameSound (copy), Theme (copy), ClanCreateTab (copy), ClanMenuInvites (copy), ClanMenuSearchTab (copy), self (copy), t4 (copy)
    local useState, _ = p2.useState, p2.useEffect
    local v4, v5 = useState(p1.StartingTab or self.SEARCH)
    local v6 = v1.values(t4)
    local t5 = {}
    local n1 = 0

    for v7, v8 in v6 do
        local _ = v7 - 1

        if (v8.value == self.SEARCH or p1.store.Clans.myClanId == nil) == true then
            n1 += 1
            t5[n1] = v8
        end
    end

    local t6 = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = Theme.widgetSize
    }
    local t7 = {
        src.createElement(ScaleComponent, {
            MaximumSize = Theme.widgetScaleComponentMaxSize,
            ScreenPadding = Theme.widgetScaleComponentScreenPadding
        })
    }
    local v9 = #t7
    local t8 = {
        ClipsDescendents = true,
        Title = "Clan Menu",
        AppId = p1.AppId,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        OnClose = function() -- OnClose | line: 86
            -- upvalues: p1 (copy), Flamework (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(p1.AppId)
        end,
        Navbar = {
            Value = v4,
            Tabs = t5,
            UIListLayout = {
                Padding = UDim.new(0.09, 0)
            },
            OnChange = function(p3) -- OnChange | line: 95
                -- upvalues: v5 (copy), AudioManager (copy), GameSound (copy)
                v5(p3.value)
                AudioManager:playAudio(GameSound.UI_CLICK)
            end
        }
    }
    local t10 = {}
    local _ = #t10
    local t11 = {
        Size = UDim2.fromScale(1, 1)
    }
    local t12 = {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0.03, 0),
            PaddingBottom = UDim.new(0.04, 0),
            PaddingLeft = UDim.new(0.05, 0),
            PaddingRight = UDim.new(0.05, 0)
        })
    }
    local v10 = #t12
    local v11 = v4 == self.SEARCH and src.createElement(ClanMenuSearchTab)

    if v11 then
        t12[v10 + 1] = v11
    end

    local v12 = #t12
    local v13 = v4 == self.INVITES and p1.store.Clans.myClanId == nil and src.createElement(ClanMenuInvites, {
        AppId = "ClanMenuInvites"
    })

    if v13 then
        t12[v12 + 1] = v13
    end

    local v14 = #t12
    local v15 = v4 == self.CREATE and p1.store.Clans.myClanId == nil and src.createElement(ClanCreateTab, {
        store = p1.store
    })

    if v15 then
        t12[v14 + 1] = v15
    end

    t10.Content = src.createElement(Empty, t11, t12)
    t7[v9 + 1] = src.createElement(WidgetComponent, t8, t10)

    return src.createElement("Frame", t6, t7)
end

return {
    ClanMenuTab = self,
    ClanMenu = src2.new(src)(v3)
}
