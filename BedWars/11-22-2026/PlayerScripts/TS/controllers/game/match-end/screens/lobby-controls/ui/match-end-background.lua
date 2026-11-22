-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil = out.ColorUtil, out.DeviceUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src", "Knit", "KnitClient")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Lighting, TweenService = services.Lighting, services.TweenService
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local MatchEndScreensMeta = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "match-end-screen-meta").MatchEndScreensMeta

local function v1(_, p2) -- line: 16
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), KnitClient (copy), make (copy), src (copy), Lighting (copy), TweenService (copy), ClientSyncEvents (copy), ClientStore (copy), MatchEndScreensMeta (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v2 = src.createRef()

    useEffect(function() -- line: 21
        -- upvalues: v2 (copy), DeviceUtil (copy), KnitClient (copy), make (copy), Lighting (copy), TweenService (copy), ClientSyncEvents (copy), ClientStore (copy), MatchEndScreensMeta (copy)
        local v3 = v2:getValue()
        local v4
        local v5 = false

        local function enableBlur() -- line: 25
            -- upvalues: v4 (ref), DeviceUtil (copy), make (copy), Lighting (copy)
            if DeviceUtil.isHoarceKat() then
                return nil
            end

            local v6 = v4

            if v6 ~= nil then
                v6:Destroy()
            end

            v4 = make("BlurEffect", {
                Parent = Lighting
            })
            v4.Size = 12
        end

        local function disableBlur() -- line: 38
            -- upvalues: v4 (ref)
            local v7 = v4

            if v7 ~= nil then
                v7:Destroy()
            end

            v4 = nil
        end

        local function mountTopBar() -- line: 45
            -- upvalues: DeviceUtil (copy), KnitClient (copy)
            if not DeviceUtil.isHoarceKat() then
                KnitClient.Controllers.TopBarController:mountHud()
            end
        end

        local function unmountTopBar() -- line: 50
            -- upvalues: DeviceUtil (copy), KnitClient (copy)
            if not DeviceUtil.isHoarceKat() then
                KnitClient.Controllers.TopBarController:unmountHud()
            end
        end

        ClientSyncEvents.MatchEndScreenEnd:connect(function(p3) -- line: 56
            -- upvalues: v3 (copy), v4 (ref), v5 (ref), DeviceUtil (copy), KnitClient (copy)
            if p3.matchEndScreenType ~= 6 then
                return nil
            end

            v5 = true
            v3.Transparency = 1

            local v8 = v4

            if v8 ~= nil then
                v8:Destroy()
            end

            v4 = nil

            if not DeviceUtil.isHoarceKat() then
                KnitClient.Controllers.TopBarController:mountHud()
            end
        end)
        ClientSyncEvents.MatchEndScreenStart:connect(function(p4) -- line: 66
            -- upvalues: v3 (copy), v4 (ref), v5 (ref), DeviceUtil (copy), KnitClient (copy), make (copy), Lighting (copy), TweenService (copy)
            if p4.matchEndScreenType ~= 2 or v5 then
                return nil
            end

            TweenService:Create(v3, TweenInfo.new(0.4, Enum.EasingStyle.Linear), {
                BackgroundTransparency = 0.4
            }):Play()

            if not DeviceUtil.isHoarceKat() then
                local v9 = v4

                if v9 ~= nil then
                    v9:Destroy()
                end

                v4 = make("BlurEffect", {
                    Parent = Lighting
                })
                v4.Size = 12
            end

            if not DeviceUtil.isHoarceKat() then
                KnitClient.Controllers.TopBarController:unmountHud()
            end
        end)
        ClientSyncEvents.MatchEndScreenStart:connect(function(p5) -- line: 80
            -- upvalues: v3 (copy), v5 (ref), DeviceUtil (copy), KnitClient (copy), TweenService (copy), MatchEndScreensMeta (copy)
            if p5.matchEndScreenType ~= 6 or v5 then
                return nil
            end

            local displaySecs = MatchEndScreensMeta[6].displaySecs

            if displaySecs == nil then
                displaySecs = 1
            end

            local v10 = displaySecs - 0.4

            task.delay(v10, function() -- line: 93
                -- upvalues: v3 (copy), v5 (ref), DeviceUtil (copy), KnitClient (copy), TweenService (copy)
                if not v5 then
                    TweenService:Create(v3, TweenInfo.new(0.4, Enum.EasingStyle.Linear), {
                        BackgroundTransparency = 1
                    }):Play()

                    if not DeviceUtil.isHoarceKat() then
                        KnitClient.Controllers.TopBarController:mountHud()
                    end
                end
            end)
        end)
        ClientStore.changed:connect(function(p6, p7) -- line: 103
            -- upvalues: v3 (copy), v4 (ref), DeviceUtil (copy), KnitClient (copy), make (copy), Lighting (copy)
            if p6.Game.matchEndSummaryVisible == p7.Game.matchEndSummaryVisible then
                return nil
            end

            if p6.Game.matchEndSummaryVisible then
                v3.Transparency = 0.4

                if not DeviceUtil.isHoarceKat() then
                    local v11 = v4

                    if v11 ~= nil then
                        v11:Destroy()
                    end

                    v4 = make("BlurEffect", {
                        Parent = Lighting
                    })
                    v4.Size = 12
                end

                if not DeviceUtil.isHoarceKat() then
                    KnitClient.Controllers.TopBarController:unmountHud()
                end
            else
                v3.Transparency = 1

                local v12 = v4

                if v12 ~= nil then
                    v12:Destroy()
                end

                v4 = nil

                if not DeviceUtil.isHoarceKat() then
                    KnitClient.Controllers.TopBarController:mountHud()
                end
            end
        end)
    end, {})

    return src.createFragment({
        DarkBackground = src.createElement("Frame", {
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            BackgroundColor3 = ColorUtil.BLACK,
            ZIndex = -100,
            [src.Ref] = v2
        })
    })
end

local v13

local function MatchEndBackgroundWrapper(p8) -- line: 129
    -- upvalues: src (copy), v13 (ref)
    return src.createElement("ScreenGui", {
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        DisplayOrder = 90,
        ScreenInsets = Enum.ScreenInsets.None
    }, {
        src.createElement(v13, {
            store = p8.store
        })
    })
end

v13 = src2.new(src)(v1)

return {
    MatchEndBackgroundWrapper = MatchEndBackgroundWrapper,
    MatchEndBackground = v13
}
