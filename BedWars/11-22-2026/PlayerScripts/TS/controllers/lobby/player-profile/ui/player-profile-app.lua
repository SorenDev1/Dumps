-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, CircularSpinner, DarkBackground, DeviceUtil = out.AutoCanvasScrollingFrame, out.CircularSpinner, out.DarkBackground, out.DeviceUtil
local EmptyButton, IconButton, ScaleComponent, SlideIn = out.EmptyButton, out.IconButton, out.ScaleComponent, out.SlideIn
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local PlayerProfileAchievements = RuntimeLib.import(script, script.Parent, "player-profile-achievements").PlayerProfileAchievements
local PlayerProfileEquipped = RuntimeLib.import(script, script.Parent, "player-profile-equipped").PlayerProfileEquipped
local PlayerProfileHeader = RuntimeLib.import(script, script.Parent, "player-profile-header").PlayerProfileHeader
local PlayerProfileKits = RuntimeLib.import(script, script.Parent, "player-profile-kits").PlayerProfileKits
local PlayerProfileLocker = RuntimeLib.import(script, script.Parent, "player-profile-locker").PlayerProfileLocker
local PlayerProfileMatchHistory = RuntimeLib.import(script, script.Parent, "player-profile-match-history").PlayerProfileMatchHistory
local PlayerProfileStats = RuntimeLib.import(script, script.Parent, "player-profile-stats").PlayerProfileStats
local PlayerProfileTabButton = RuntimeLib.import(script, script.Parent, "player-profile-tab-button").PlayerProfileTabButton
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.STATS = "STATS"
t1.STATS = "STATS"
self.KITS = "KITS"
t1.KITS = "KITS"
self.LOCKER = "LOCKER"
t1.LOCKER = "LOCKER"
self.EQUIPPED = "EQUIPPED"
t1.EQUIPPED = "EQUIPPED"
self.MATCH_HISTORY = "MATCH_HISTORY"
t1.MATCH_HISTORY = "MATCH_HISTORY"
self.ACHIEVEMENTS = "ACHIEVEMENTS"
t1.ACHIEVEMENTS = "ACHIEVEMENTS"

local function v2(p1, p2) -- line: 48
    -- upvalues: Flamework (copy), AutoCanvasScrollingFrame (copy), CircularSpinner (copy), DarkBackground (copy), DeviceUtil (copy), EmptyButton (copy), IconButton (copy), ScaleComponent (copy), SlideIn (copy), src (copy), Workspace (copy), BedwarsImageId (copy), Theme (copy), PlayerProfileAchievements (copy), PlayerProfileEquipped (copy), PlayerProfileHeader (copy), PlayerProfileKits (copy), PlayerProfileLocker (copy), PlayerProfileMatchHistory (copy), PlayerProfileStats (copy), PlayerProfileTabButton (copy), self (copy)
    local useState, _ = p2.useState, p2.useEffect
    local v3, v4 = useState(p1.DefaultTab or self.STATS)
    local v5 = if DeviceUtil.isSmallScreen() then 0.08 else 0.05
    local v6 = 1 - (v5 + 0.2)
    local v7 = p1.ProfileData or p1.store.Lobby.currentlyViewingProfileData
    local CurrentCamera = Workspace.CurrentCamera

    if CurrentCamera ~= nil then
        CurrentCamera = CurrentCamera.ViewportSize
    end

    local t4 = {
        DisplayOrder = 20,
        IgnoreGuiInset = true,
        ResetOnSpawn = false
    }
    local t5 = {
        src.createElement(DarkBackground, {
            IgnoreClickDuration = 0.4,
            AppId = p1.AppId,
            OnClick = function() -- OnClick | line: 69
                return true
            end
        })
    }
    local v8 = #t5
    local t6 = {}
    local v9 = #t6
    local t7 = {
        Modal = true,
        Size = UDim2.fromOffset(800, 700),
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.fromScale(0.5, 0.05)
    }
    local t8 = {}
    local v10 = #t8
    local _math = math
    local v11 = if CurrentCamera == nil then CurrentCamera else CurrentCamera.X
    local v12 = if v11 ~= 0 and v11 == v11 and v11 then (if CurrentCamera == nil then CurrentCamera else CurrentCamera.X) * 0.9 else 1e999
    local v13 = _math.min(1600, v12)
    local _math2 = math
    local v14 = if CurrentCamera == nil then CurrentCamera else CurrentCamera.Y
    local v15 = 1e999

    if v14 ~= 0 and v14 == v14 and v14 then
        if CurrentCamera ~= nil then
            CurrentCamera = CurrentCamera.Y
        end

        v15 = CurrentCamera * 0.9
    end

    local t9 = {
        MaximumSize = Vector2.new(v13, (_math2.min(1400, v15)))
    }

    t8[v10 + 1] = src.createElement(ScaleComponent, t9)
    t8[v10 + 2] = src.createElement("UIAspectRatioConstraint", {
        AspectRatio = 1.1428571428571428
    })
    t8[v10 + 3] = src.createElement(IconButton, {
        Size = UDim2.new(0, 40, 0, 40),
        Image = BedwarsImageId.X,
        Position = UDim2.new(1, -4, 0, 4),
        AnchorPoint = Vector2.new(1, 0),
        OnClick = function() -- OnClick | line: 130
            -- upvalues: p1 (copy), Flamework (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(p1.AppId)
        end,
        IconProps = {
            ZIndex = 100,
            ImageTransparency = 0.2
        },
        ImageColor3 = Color3.fromRGB(255, 255, 255)
    })

    local t11 = {
        BorderSizePixel = 0,
        ClipsDescendants = false,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Theme.backgroundPrimary
    }
    local t12 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.05, 0)
        }),
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            SortOrder = Enum.SortOrder.LayoutOrder
        }),
        src.createElement(PlayerProfileHeader, {
            ProfileData = v7,
            FrameProps = {
                LayoutOrder = 0,
                Size = UDim2.fromScale(1, 0.2)
            }
        })
    }
    local v17 = #t12
    local t13 = {
        LayoutOrder = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, v5),
        BackgroundColor3 = Theme.backgroundTertiary
    }
    local t14 = {}
    local v18 = #t14
    local t15 = {
        ScrollingFrameProps = {
            ScrollingDirection = Enum.ScrollingDirection.X
        }
    }
    local t16 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            SortOrder = Enum.SortOrder.LayoutOrder
        }),
        StatsTab = src.createElement(PlayerProfileTabButton, {
            LayoutOrder = 0,
            Text = "STATS",
            OnClick = function() -- OnClick | line: 182
                -- upvalues: v4 (copy), self (copy)
                v4(self.STATS)
            end,
            Tab = self.STATS,
            ActiveTab = v3
        }),
        KitsTab = src.createElement(PlayerProfileTabButton, {
            LayoutOrder = 2,
            Text = "KITS",
            OnClick = function() -- OnClick | line: 191
                -- upvalues: v4 (copy), self (copy)
                v4(self.KITS)
            end,
            Tab = self.KITS,
            ActiveTab = v3
        }),
        LockerTab = src.createElement(PlayerProfileTabButton, {
            LayoutOrder = 3,
            Text = "LOCKER",
            OnClick = function() -- OnClick | line: 200
                -- upvalues: v4 (copy), self (copy)
                v4(self.LOCKER)
            end,
            Tab = self.LOCKER,
            ActiveTab = v3
        }),
        AchievementsTab = src.createElement(PlayerProfileTabButton, {
            LayoutOrder = 4,
            Text = "ACHIEVEMENTS",
            Size = UDim2.fromScale(DeviceUtil.isSmallScreen() and 0.2 or 0.15, 1),
            OnClick = function() -- OnClick | line: 210
                -- upvalues: v4 (copy), self (copy)
                v4(self.ACHIEVEMENTS)
            end,
            Tab = self.ACHIEVEMENTS,
            ActiveTab = v3
        }),
        MatchHistoryTab = src.createElement(PlayerProfileTabButton, {
            LayoutOrder = 5,
            Size = UDim2.fromScale(DeviceUtil.isSmallScreen() and 0.2 or 0.18, 1),
            OnClick = function() -- OnClick | line: 220
                -- upvalues: v4 (copy), self (copy)
                v4(self.MATCH_HISTORY)
            end,
            Tab = self.MATCH_HISTORY,
            Text = DeviceUtil.isSmallScreen() and "MATCHES" or "MATCH HISTORY",
            ActiveTab = v3
        })
    }
    local v19 = #t16
    local v20 = DeviceUtil.isSmallScreen()

    v20 = v20 and src.createFragment({
        EquippedTab = src.createElement(PlayerProfileTabButton, {
            LayoutOrder = 1,
            Text = "EQUIPPED",
            OnClick = function() -- OnClick | line: 232
                -- upvalues: v4 (copy), self (copy)
                v4(self.EQUIPPED)
            end,
            Tab = self.EQUIPPED,
            ActiveTab = v3
        })
    })

    if v20 then
        t16[v19 + 1] = v20
    end

    t14[v18 + 1] = src.createElement(AutoCanvasScrollingFrame, t15, t16)
    t12.PlayerProfileTabList = src.createElement("Frame", t13, t14)

    local v21

    if v7 then
        local t24 = {
            LayoutOrder = 2,
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, v6),
            BackgroundColor3 = Theme.backgroundPrimary
        }
        local t25 = {}
        local v22 = #t25
        local v23 = v3 == self.STATS and src.createElement(PlayerProfileStats, {
            ProfileData = v7,
            store = p1.store
        })

        if v23 then
            t25[v22 + 1] = v23
        end

        local v24 = #t25
        local v25 = v3 == self.KITS and src.createElement(PlayerProfileKits, {
            store = p1.store,
            ProfileData = v7
        })

        if v25 then
            t25[v24 + 1] = v25
        end

        local v26 = #t25
        local v27 = v3 == self.LOCKER and src.createElement(PlayerProfileLocker, {
            ProfileData = v7
        })

        if v27 then
            t25[v26 + 1] = v27
        end

        local v28 = #t25
        local v29 = v3 == self.EQUIPPED and src.createElement(PlayerProfileEquipped, {
            ProfileData = v7,
            store = p1.store
        })

        if v29 then
            t25[v28 + 1] = v29
        end

        local v30 = #t25
        local v31 = v3 == self.MATCH_HISTORY and src.createElement(PlayerProfileMatchHistory, {
            ProfileData = v7,
            store = p1.store
        })

        if v31 then
            t25[v30 + 1] = v31
        end

        local v32 = #t25
        local v33 = v3 == self.ACHIEVEMENTS and src.createElement(PlayerProfileAchievements, {
            ProfileData = v7,
            store = p1.store
        })

        if v33 then
            t25[v32 + 1] = v33
        end

        v21 = src.createFragment({
            PlayerProfileContent = src.createElement("Frame", t24, t25)
        })
    else
        v21 = v7
    end

    if v21 then
        t12[v17 + 1] = v21
    end

    local v34 = #t12
    local v35 = not v7 and src.createFragment({
        PlayerProfileLoading = src.createElement("Frame", {
            LayoutOrder = 2,
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, v6),
            BackgroundColor3 = Theme.backgroundPrimary
        }, {
            src.createElement("Frame", {
                BorderSizePixel = 0,
                Size = UDim2.fromScale(0.9, 0.9),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                BackgroundColor3 = Theme.backgroundSecondary
            }, {
                src.createElement("UIListLayout", {
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder
                }),
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0.05, 0)
                }),
                src.createElement("TextLabel", {
                    Text = "Loading...",
                    TextSize = 18,
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    Size = UDim2.fromScale(1, 0.2),
                    TextColor3 = Theme.textPrimary,
                    FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                    TextXAlignment = Enum.TextXAlignment.Center,
                    TextYAlignment = Enum.TextYAlignment.Center
                }),
                src.createElement(CircularSpinner, {
                    Size = UDim2.fromScale(1, 0.2)
                }, {
                    src.createElement("UIAspectRatioConstraint", {
                        AspectRatio = 1
                    })
                })
            })
        })
    })

    if v35 then
        t12[v34 + 1] = v35
    end

    t8[v10 + 4] = src.createElement("Frame", t11, t12)
    t6[v9 + 1] = src.createElement(EmptyButton, t7, t8)
    t5[v8 + 1] = src.createElement(SlideIn, {}, t6)

    return src.createElement("ScreenGui", t4, t5)
end

local v36 = src2.new(src)(v2)

return {
    PlayerProfileTab = self,
    PlayerProfileApp = src3.connect(function(p3, p4) -- line: 362
        local t26 = {}

        for v38, v39 in p4 do
            t26[v38] = v39
        end

        t26.store = p3

        return t26
    end)(v36)
}
