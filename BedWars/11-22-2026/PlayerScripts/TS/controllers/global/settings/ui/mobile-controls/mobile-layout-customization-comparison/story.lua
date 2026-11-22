-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, MobileButton = out.DeviceUtil, out.MobileButton
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local StoreProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src").StoreProvider
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "rodux", "src")
local signal = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "signal")
local HotbarApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "hotbar", "ui", "hotbar-app").HotbarApp
local MobileUI = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "mobile-ui", "ui", "mobile-ui").MobileUI
local BedwarsUI = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "bedwars-ui").BedwarsUI
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local GameReducer = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "reducers", "games", "game-reducer").GameReducer
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local MobileLayoutCustomizationApp = RuntimeLib.import(script, script.Parent, "mobile-layout-customization-app").MobileLayoutCustomizationApp
local t1 = {
    if DeviceUtil.isSmallScreen() then UDim2.fromScale(0.85, 0.51) else UDim2.fromScale(0.835, 0.53),
    if DeviceUtil.isSmallScreen() then UDim2.fromScale(0.79, 0.51) else UDim2.fromScale(0.755, 0.53),
    if DeviceUtil.isSmallScreen() then UDim2.fromScale(0.745, 0.61) else UDim2.fromScale(0.69, 0.6),
    if DeviceUtil.isSmallScreen() then UDim2.fromScale(0.745, 0.73) else UDim2.fromScale(0.69, 0.705),
    if DeviceUtil.isSmallScreen() then UDim2.fromScale(0.685, 0.665) else UDim2.fromScale(0.615, 0.6),
    if DeviceUtil.isSmallScreen() then UDim2.fromScale(0.69, 0.545) else UDim2.fromScale(0.615, 0.705)
}

return function(p1) -- line: 20
    -- upvalues: DeviceUtil (copy), MobileButton (copy), src (copy), StoreProvider (copy), src2 (copy), signal (copy), HotbarApp (copy), MobileUI (copy), BedwarsUI (copy), CreateRoduxApp (copy), GameReducer (copy), ClientStore (copy), QueueType (copy), BedwarsImageId (copy), MobileLayoutCustomizationApp (copy), t1 (copy)
    local v7 = src2.Store.new(src2.combineReducers({
        Game = GameReducer
    }), {})
    local v8 = src.mount(src.createElement(StoreProvider, {
        store = v7
    }, {
        src.createElement(MobileLayoutCustomizationApp, {
            AppId = "MobileLayoutCustomizationApp"
        })
    }), p1)
    local t2 = {
        isMoveMountEnabledSignal = signal.new()
    }
    local t3 = {
        src.createElement("ScreenGui", {
            ResetOnSpawn = false
        }, {
            src.createElement(MobileButton, {
                Image = BedwarsImageId.UP_MOBILE,
                Position = BedwarsUI:getActionMobileButtonPosition(),
                OnClick = function() -- OnClick | line: 42
                end
            })
        })
    }
    local v9 = #t3
    local t4 = {
        Image = BedwarsImageId.DOWN_MOBILE
    }

    t4.Position = BedwarsUI:getActionMobileButtonPosition() - UDim2.fromScale(0.08, 0)

    t4.OnClick = function() -- line: 53
    end

    t3[v9 + 1] = src.createElement(MobileButton, t4)

    local t5 = {
        Image = BedwarsImageId.EXPLODE_MOBILE
    }

    t5.Position = BedwarsUI:getActionMobileButtonPosition() - UDim2.fromScale(0.04, DeviceUtil.isSmallScreen() and 0.14 or 0.11)

    t5.OnClick = function() -- line: 61
    end

    t3[v9 + 2] = src.createElement(MobileButton, t5)
    t3[v9 + 3] = src.createElement(MobileButton, {
        GenerateCircleBackground = true,
        Image = BedwarsImageId.HOME,
        Size = if DeviceUtil.isSmallScreen() then UDim2.fromScale(0.11, 0.11) else UDim2.fromScale(0.09, 0.09),
        Position = t1[1],
        OnClick = function() -- OnClick | line: 68
        end
    })
    t3[v9 + 4] = src.createElement(MobileButton, {
        GenerateCircleBackground = true,
        Image = BedwarsImageId.JUGG_BARB_LEAP,
        Size = if DeviceUtil.isSmallScreen() then UDim2.fromScale(0.11, 0.11) else UDim2.fromScale(0.09, 0.09),
        Position = t1[2],
        OnClick = function() -- OnClick | line: 75
        end
    })
    t3[v9 + 5] = src.createElement(MobileButton, {
        GenerateCircleBackground = true,
        Image = BedwarsImageId.JUGG_BARB_SPIN,
        Size = if DeviceUtil.isSmallScreen() then UDim2.fromScale(0.11, 0.11) else UDim2.fromScale(0.09, 0.09),
        Position = t1[3],
        OnClick = function() -- OnClick | line: 82
        end
    })
    t3[v9 + 6] = src.createElement(MobileButton, {
        GenerateCircleBackground = true,
        Image = BedwarsImageId.JUGG_BARB_ULT,
        Size = if DeviceUtil.isSmallScreen() then UDim2.fromScale(0.11, 0.11) else UDim2.fromScale(0.09, 0.09),
        Position = t1[4],
        OnClick = function() -- OnClick | line: 89
        end
    })

    local v14 = src.mount(src.createElement(MobileUI, t2, t3), p1)
    local v15 = CreateRoduxApp("hotbar", HotbarApp, {}, {}, {
        Parent = p1
    })

    ClientStore:dispatch({
        type = "SetShowHotbarPartyControls",
        value = false
    })
    ClientStore:dispatch({
        type = "GameSetQueueType",
        queueType = QueueType.BEDWARS_TEST
    })

    return function() -- line: 103
        -- upvalues: v8 (copy), v14 (copy), v15 (copy), src (copy)
        src.unmount(v8)
        src.unmount(v14)
        src.unmount(v15)
    end
end
