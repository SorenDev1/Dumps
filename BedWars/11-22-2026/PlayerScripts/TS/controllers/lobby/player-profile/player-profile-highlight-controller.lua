-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, GameQueryUtil, UILayers = out.DeviceUtil, out.GameQueryUtil, out.UILayers
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local PlayerInfoBillboard = RuntimeLib.import(script, script.Parent, "ui", "player-info-billboard").PlayerInfoBillboard
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 23
        return "PlayerProfileHighlightController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 29
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 33
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "PlayerProfileHighlightController"
    p1.highlightMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 38
    -- upvalues: Flamework (copy), DeviceUtil (copy), GameQueryUtil (copy), UILayers (copy), KnitClient (copy), KnitClient2 (copy), make (copy), Players (copy), KnitController (copy), PlaceUtil (copy)
    KnitController.KnitStart(p2)
    KnitClient.Controllers.EntityHoverController:enable()
    KnitClient.Controllers.EntityHoverController:watchEntityMouseHover(function(p3) -- line: 42
        -- upvalues: p2 (copy), Flamework (copy), UILayers (copy), KnitClient (copy), make (copy)
        if Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):isLayerOpen(UILayers.MAIN) then
            return nil
        end

        local v3 = p3:getInstance()

        if v3:FindFirstChild("PlayerProfileHighlight") then
            return nil
        end

        local v4 = p3:getPlayer()

        if not v4 then
            return
        end

        p2.highlightMaid:GiveTask(make("Highlight", {
            Name = "PlayerProfileHighlight",
            FillTransparency = 1,
            OutlineTransparency = 0,
            Parent = v3,
            OutlineColor = Color3.fromRGB(255, 255, 255),
            FillColor = Color3.fromRGB(255, 255, 255),
            DepthMode = Enum.HighlightDepthMode.Occluded
        }))
        p2.highlightMaid:GiveTask(KnitClient.Controllers.MouseController:hookToMouseMovement(function(p4) -- line: 61
            -- upvalues: v4 (copy), p2 (copy)
            p2:mountPlayerInfoBillboard(v4, (Vector3.new(p4.X * 1.02, p4.Y * 1.02, 0)))
        end))
    end)
    KnitClient.Controllers.EntityHoverController:watchEntityMouseUnHover(function(_) -- line: 68
        -- upvalues: p2 (copy)
        p2.highlightMaid:DoCleaning()
        p2:unmountPlayerInfoBillboard()
    end)

    if PlaceUtil.isLobbyServer() then
        KnitClient.Controllers.MouseController:hookToMouseClick(function(p6, p7) -- line: 75
            -- upvalues: p2 (copy), DeviceUtil (copy), GameQueryUtil (copy), KnitClient2 (copy), Players (copy)
            local UnitRay = p6.UnitRay
            local v8 = RaycastParams.new()
            local v9 = GameQueryUtil:raycast(UnitRay.Origin, UnitRay.Direction.Unit * 1000, v8)
            local Players2 = Players:GetPlayers()
            local v10 = false

            local function v11(p8) -- line: 81
                -- upvalues: p6 (copy), p7 (copy), v9 (copy), v10 (ref), p2 (copy), DeviceUtil (copy), KnitClient2 (copy), Players (copy)
                local Character = p8.Character

                if Character then
                    local v12 = v9

                    if v9 ~= nil then
                        v12 = v9.Instance

                        if v12 ~= nil then
                            v12 = v12:IsDescendantOf(Character)
                        end
                    end

                    Character = v12
                end

                if Character then
                    if p8 ~= Players.LocalPlayer then
                        if not DeviceUtil.isMobileControls() or p7 then
                            KnitClient2.Controllers.PlayerProfileUIController:openPlayerProfile(p8)
                        else
                            p2:mountPlayerInfoBillboard(p8, (Vector3.new(p6.X * 1.02, p6.Y * 1.02, 0)))
                        end

                        v10 = true
                    end

                    return nil
                end
            end

            for v16, player in Players2 do
                v11(player, v16 - 1, Players2)
            end

            if not v10 then
                p2:unmountPlayerInfoBillboard()
            end
        end)
    end
end

function self.mountPlayerInfoBillboard(p9, p10, p11) -- line: 122
    -- upvalues: default (copy), DeviceUtil (copy), src2 (copy), Players (copy), PlayerInfoBillboard (copy)
    local Character = p10.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    local v17 = if DeviceUtil.isMobileControls() then "Double Tap" else "Click"

    if p9.playerInfoBillboard then
        p9.playerInfoBillboard = src2.update(p9.playerInfoBillboard, src2.createElement(PlayerInfoBillboard, {
            UserId = p10.UserId,
            HelperText = v17,
            ScreenPosition = p11
        }))
    else
        local v18 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

        if not v18 then
            default.Warn("[PlayerProfileHighlightController] Timed out waiting for LocalPlayer.PlayerGui")

            return nil
        end

        p9.playerInfoBillboard = src2.mount(src2.createElement(PlayerInfoBillboard, {
            UserId = p10.UserId,
            HelperText = v17,
            ScreenPosition = p11
        }), v18)
    end
end

function self.unmountPlayerInfoBillboard(p12) -- line: 153
    -- upvalues: src2 (copy)
    if p12.playerInfoBillboard then
        src2.unmount(p12.playerInfoBillboard)
        p12.playerInfoBillboard = nil
    end
end

KnitClient.CreateController(self.new())

return nil
