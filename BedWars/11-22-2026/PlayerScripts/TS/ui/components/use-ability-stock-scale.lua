-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local CalcTotalUIScale, DeviceUtil, GameCoreClientSyncEvents, GetUIScaleAncestors = out.CalcTotalUIScale, out.DeviceUtil, out.GameCoreClientSyncEvents, out.GetUIScaleAncestors
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players

return {
    useAbilityStockScale = function(p1, p2, p3) -- useAbilityStockScale | line: 11
        -- upvalues: Flamework (copy), CalcTotalUIScale (copy), DeviceUtil (copy), GameCoreClientSyncEvents (copy), GetUIScaleAncestors (copy), Maid (copy), Players (copy)
        local v1 = p3
        local useBinding, useEffect = p1.useBinding, p1.useEffect

        if p3 == nil then
            v1 = false
        end

        local v2, v3 = useBinding(1)

        useEffect(function() -- line: 18
            -- upvalues: v1 (ref), p2 (copy), v3 (copy), Flamework (copy), CalcTotalUIScale (copy), DeviceUtil (copy), GameCoreClientSyncEvents (copy), GetUIScaleAncestors (copy), Maid (copy), Players (copy)
            local v4 = p2:getValue()

            if not v4 then
                return nil
            end

            local v5 = Maid.new()
            local Frame = Instance.new("Frame")

            Frame.Name = "AbilityStockSizing"
            Frame.Visible = false
            Frame.BackgroundTransparency = 1
            Frame.Size = UDim2.fromScale(0.1, 1)
            v5:GiveTask(Frame)

            local UIAspectRatioConstraint = Instance.new("UIAspectRatioConstraint")

            UIAspectRatioConstraint.AspectRatio = 0.9767441860465116
            UIAspectRatioConstraint.Parent = Frame

            local v6 = true
            local n1 = 1

            local function v7() -- line: 35
                -- upvalues: v4 (copy), Frame (copy), n1 (ref), v3 (copy), CalcTotalUIScale (copy), GetUIScaleAncestors (copy)
                local v8 = CalcTotalUIScale(GetUIScaleAncestors(v4))

                if not Frame.Parent or Frame.AbsoluteSize.X <= 0 or v8 <= 0 then
                    return nil
                end

                local v9 = Frame.AbsoluteSize.X / 52 / v8

                if v9 == n1 then
                    return nil
                end

                n1 = v9
                v3(v9)
            end

            v5:GiveTask(Frame:GetPropertyChangedSignal("AbsoluteSize"):Connect(v7))
            v5:GiveTask(v4:GetPropertyChangedSignal("AbsoluteSize"):Connect(v7))

            if DeviceUtil.isMobileControls() then
                local v10 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/mobile-layout/mobile-layout-controller@MobileLayoutController")
                local PlayerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")

                local function v11() -- line: 52
                    -- upvalues: v4 (copy), Frame (copy), v6 (ref), n1 (ref), v10 (copy), PlayerGui (copy), v3 (copy), CalcTotalUIScale (copy), DeviceUtil (copy), GetUIScaleAncestors (copy)
                    if not v6 then
                        return nil
                    end

                    local v12 = PlayerGui

                    if PlayerGui ~= nil then
                        v12 = PlayerGui:FindFirstChild("AbilityButtons")
                    end

                    Frame.Parent = if not (if v12 == nil then v12 else v12:IsA("ScreenGui")) then v4:FindFirstAncestorOfClass("ScreenGui") else v12

                    local v13 = if DeviceUtil.isSmallScreen() then 0.11 else 0.09

                    Frame.Size = not v10:getIsLegacyMode() and v10:getMobileButtonSize("KitPrimary") or UDim2.fromScale(v13, v13)

                    local v15 = CalcTotalUIScale(GetUIScaleAncestors(v4))

                    if not Frame.Parent or Frame.AbsoluteSize.X <= 0 or v15 <= 0 then
                        return
                    end

                    local v16 = Frame.AbsoluteSize.X / 52 / v15

                    if v16 == n1 then
                        return
                    end

                    n1 = v16
                    v3(v16)
                end

                if PlayerGui then
                    v5:GiveTask(PlayerGui.ChildAdded:Connect(v11))
                    v5:GiveTask(PlayerGui.ChildRemoved:Connect(v11))
                end

                v5:GiveTask(GameCoreClientSyncEvents.MobileLayoutRegistered:connect(v11))
                v11()
            else
                local v17 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController")
                local v18 = Maid.new()

                v5:GiveTask(v18)

                local function v19() -- line: 80
                    -- upvalues: v4 (copy), Frame (copy), v6 (ref), n1 (ref), v17 (copy), v1 (ref), v3 (copy), CalcTotalUIScale (copy), GetUIScaleAncestors (copy)
                    if not v6 then
                        return nil
                    end

                    local v20 = v17.actionBarRef:getValue()

                    if v20 ~= nil then
                        v20 = v20:FindFirstChild("AbilityButtons")
                    end

                    if not (if v20 == nil then v20 else v20:IsA("GuiObject")) then
                        v20 = if v1 then v4.Parent else nil
                    end

                    Frame.Parent = v20

                    local v21 = CalcTotalUIScale(GetUIScaleAncestors(v4))

                    if not Frame.Parent or Frame.AbsoluteSize.X <= 0 or v21 <= 0 then
                        return
                    end

                    local v22 = Frame.AbsoluteSize.X / 52 / v21

                    if v22 == n1 then
                        return
                    end

                    n1 = v22
                    v3(v22)
                end

                local function v23() -- line: 96
                    -- upvalues: v17 (copy), v18 (copy), v19 (copy)
                    v18:DoCleaning()

                    local v24 = v17.actionBarRef:getValue()

                    if v24 then
                        v18:GiveTask(v24.ChildAdded:Connect(v19))
                        v18:GiveTask(v24.ChildRemoved:Connect(v19))
                    end

                    v19()
                end

                v5:GiveTask(v17.actionBarMounted:Connect(v23))
                v23()
            end

            return function() -- line: 108
                -- upvalues: v5 (copy), v6 (ref)
                v6 = false
                v5:DoCleaning()
            end
        end, { v1 })

        return v2
    end
}
