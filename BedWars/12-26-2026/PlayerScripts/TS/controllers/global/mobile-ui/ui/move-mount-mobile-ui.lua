-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, GameCoreClientSyncEvents, getLegacyMobileLayoutDimensions, MobileButton = out.DeviceUtil, out.GameCoreClientSyncEvents, out.getLegacyMobileLayoutDimensions, out.MobileButton
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local v1 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "game", "movement", "event", "move-mount-event")
local InputActionType, MoveMountDirection = v1.InputActionType, v1.MoveMountDirection
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId

local function v2(_, p2) -- line: 17
    -- upvalues: Flamework (copy), DeviceUtil (copy), GameCoreClientSyncEvents (copy), getLegacyMobileLayoutDimensions (copy), MobileButton (copy), KnitClient (copy), src (copy), ClientSyncEvents (copy), InputActionType (copy), MoveMountDirection (copy), BedwarsImageId (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v3, v4 = useState(if DeviceUtil.isHoarceKat() then getLegacyMobileLayoutDimensions().MoveMountUp else Flamework.resolveDependency("@easy-games/game-core:client/controllers/mobile-layout/mobile-layout-controller@MobileLayoutController"):getLayoutDimensions("MoveMountUp"))
    local v5, v6 = useState(if DeviceUtil.isHoarceKat() then getLegacyMobileLayoutDimensions().MoveMountDown else Flamework.resolveDependency("@easy-games/game-core:client/controllers/mobile-layout/mobile-layout-controller@MobileLayoutController"):getLayoutDimensions("MoveMountDown"))

    useEffect(function() -- line: 22
        -- upvalues: v4 (copy), v6 (copy), Flamework (copy), DeviceUtil (copy), GameCoreClientSyncEvents (copy), KnitClient (copy)
        if DeviceUtil.isHoarceKat() then
            return nil
        end

        local v7 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/mobile-layout/mobile-layout-controller@MobileLayoutController")

        KnitClient.Controllers.MobileLayoutLoadController:onMobileLayoutLoaded():andThen(function() -- line: 27
            -- upvalues: v7 (copy), v4 (copy), v6 (copy)
            v4(v7:getLayoutDimensions("MoveMountUp"))
            v6(v7:getLayoutDimensions("MoveMountDown"))
        end)
        GameCoreClientSyncEvents.MobileLayoutRegistered:connect(function() -- line: 31
            -- upvalues: v7 (copy), v4 (copy), v6 (copy)
            v4(v7:getLayoutDimensions("MoveMountUp"))
            v6(v7:getLayoutDimensions("MoveMountDown"))
        end)
    end, {})

    return src.createFragment({
        src.createElement(MobileButton, {
            Image = BedwarsImageId.UP_MOBILE,
            Position = v3.position or UDim2.fromOffset(0, 0),
            Size = v3.size,
            OnPressDown = function() -- OnPressDown | line: 41
                -- upvalues: ClientSyncEvents (copy), InputActionType (copy), MoveMountDirection (copy)
                ClientSyncEvents.MoveMountButtonChange:fire(MoveMountDirection.UP, InputActionType.PRESS)
            end,
            OnPressUp = function() -- OnPressUp | line: 44
                -- upvalues: ClientSyncEvents (copy), InputActionType (copy), MoveMountDirection (copy)
                ClientSyncEvents.MoveMountButtonChange:fire(MoveMountDirection.UP, InputActionType.RELEASE)
            end
        }),
        src.createElement(MobileButton, {
            Image = BedwarsImageId.DOWN_MOBILE,
            Position = v5.position or UDim2.fromOffset(0, 0),
            Size = v5.size,
            OnPressDown = function() -- OnPressDown | line: 52
                -- upvalues: ClientSyncEvents (copy), InputActionType (copy), MoveMountDirection (copy)
                ClientSyncEvents.MoveMountButtonChange:fire(MoveMountDirection.DOWN, InputActionType.PRESS)
            end,
            OnPressUp = function() -- OnPressUp | line: 55
                -- upvalues: ClientSyncEvents (copy), InputActionType (copy), MoveMountDirection (copy)
                ClientSyncEvents.MoveMountButtonChange:fire(MoveMountDirection.DOWN, InputActionType.RELEASE)
            end
        })
    })
end

return {
    MoveMountMobileUI = src2.new(src)(v2)
}
