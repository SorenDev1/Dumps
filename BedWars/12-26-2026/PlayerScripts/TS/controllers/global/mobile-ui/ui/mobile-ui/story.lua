-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, MobileButton = out.DeviceUtil, out.MobileButton
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local signal = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "signal")
local BedwarsUI = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "bedwars-ui").BedwarsUI
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local MobileUI = RuntimeLib.import(script, script.Parent, "mobile-ui").MobileUI
local t1 = {
    if DeviceUtil.isSmallScreen() then UDim2.fromScale(0.85, 0.51) else UDim2.fromScale(0.835, 0.53),
    if DeviceUtil.isSmallScreen() then UDim2.fromScale(0.79, 0.51) else UDim2.fromScale(0.755, 0.53),
    if DeviceUtil.isSmallScreen() then UDim2.fromScale(0.745, 0.61) else UDim2.fromScale(0.69, 0.6),
    if DeviceUtil.isSmallScreen() then UDim2.fromScale(0.745, 0.73) else UDim2.fromScale(0.69, 0.705),
    if DeviceUtil.isSmallScreen() then UDim2.fromScale(0.685, 0.665) else UDim2.fromScale(0.615, 0.6),
    if DeviceUtil.isSmallScreen() then UDim2.fromScale(0.69, 0.545) else UDim2.fromScale(0.615, 0.705)
}

return function(p1) -- line: 12
    -- upvalues: DeviceUtil (copy), MobileButton (copy), src (copy), signal (copy), BedwarsUI (copy), BedwarsImageId (copy), MobileUI (copy), t1 (copy)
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
                OnClick = function() -- OnClick | line: 25
                end
            })
        })
    }
    local v7 = #t3
    local t4 = {
        Image = BedwarsImageId.DOWN_MOBILE
    }

    t4.Position = BedwarsUI:getActionMobileButtonPosition() - UDim2.fromScale(0.08, 0)

    t4.OnClick = function() -- line: 36
    end

    t3[v7 + 1] = src.createElement(MobileButton, t4)

    local t5 = {
        Image = BedwarsImageId.EXPLODE_MOBILE
    }

    t5.Position = BedwarsUI:getActionMobileButtonPosition() - UDim2.fromScale(0.04, DeviceUtil.isSmallScreen() and 0.14 or 0.11)

    t5.OnClick = function() -- line: 44
    end

    t3[v7 + 2] = src.createElement(MobileButton, t5)
    t3[v7 + 3] = src.createElement(MobileButton, {
        GenerateCircleBackground = true,
        Image = BedwarsImageId.HOME,
        Size = if DeviceUtil.isSmallScreen() then UDim2.fromScale(0.11, 0.11) else UDim2.fromScale(0.09, 0.09),
        Position = t1[1],
        OnClick = function() -- OnClick | line: 51
        end
    })
    t3[v7 + 4] = src.createElement(MobileButton, {
        GenerateCircleBackground = true,
        Image = BedwarsImageId.JUGG_BARB_LEAP,
        Size = if DeviceUtil.isSmallScreen() then UDim2.fromScale(0.11, 0.11) else UDim2.fromScale(0.09, 0.09),
        Position = t1[2],
        OnClick = function() -- OnClick | line: 58
        end
    })
    t3[v7 + 5] = src.createElement(MobileButton, {
        GenerateCircleBackground = true,
        Image = BedwarsImageId.JUGG_BARB_SPIN,
        Size = if DeviceUtil.isSmallScreen() then UDim2.fromScale(0.11, 0.11) else UDim2.fromScale(0.09, 0.09),
        Position = t1[3],
        OnClick = function() -- OnClick | line: 65
        end
    })
    t3[v7 + 6] = src.createElement(MobileButton, {
        GenerateCircleBackground = true,
        Image = BedwarsImageId.JUGG_BARB_ULT,
        Size = if DeviceUtil.isSmallScreen() then UDim2.fromScale(0.11, 0.11) else UDim2.fromScale(0.09, 0.09),
        Position = t1[4],
        OnClick = function() -- OnClick | line: 72
        end
    })
    t3[v7 + 7] = src.createElement(MobileButton, {
        GenerateCircleBackground = true,
        Image = BedwarsImageId.JUGG_BARB_ULT,
        Size = if DeviceUtil.isSmallScreen() then UDim2.fromScale(0.11, 0.11) else UDim2.fromScale(0.09, 0.09),
        Position = t1[5],
        OnClick = function() -- OnClick | line: 79
        end
    })
    t3[v7 + 8] = src.createElement(MobileButton, {
        GenerateCircleBackground = true,
        Image = BedwarsImageId.JUGG_BARB_ULT,
        Size = if DeviceUtil.isSmallScreen() then UDim2.fromScale(0.11, 0.11) else UDim2.fromScale(0.09, 0.09),
        Position = t1[6],
        OnClick = function() -- OnClick | line: 86
        end
    })

    local v14 = src.mount(src.createElement(MobileUI, t2, t3), p1)

    return function() -- line: 89
        -- upvalues: v14 (copy), src (copy)
        return src.unmount(v14)
    end
end
