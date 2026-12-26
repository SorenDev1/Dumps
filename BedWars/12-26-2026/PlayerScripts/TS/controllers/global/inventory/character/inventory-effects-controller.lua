-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Reflect = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Reflect
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioManager, WatchCharacter, WatchPlayerCharacter = out.AudioManager, out.WatchCharacter, out.WatchPlayerCharacter
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Controller = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Controller
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, Workspace = services.Players, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 23
        return "InventoryEffectsController"
    end
})

self.__index = self

function self.new(...) -- line: 28
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 32
end

function self.onStart(p2) -- line: 34
    -- upvalues: default (copy), AudioManager (copy), WatchCharacter (copy), WatchPlayerCharacter (copy), KnitClient (copy), Players (copy), Workspace (copy), ClientSyncEvents (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), getItemMeta (copy), GameSound (copy)
    WatchCharacter(function(p3, p4) -- line: 35
        -- upvalues: default (copy), Workspace (copy), ClientSyncEvents (copy), EntityUtil (copy)
        local v3 = EntityUtil:getEntity(p4)

        if not v3 then
            return
        end

        task.spawn(function() -- line: 38
            -- upvalues: p3 (copy), p4 (copy), v3 (copy), default (copy), Workspace (copy), ClientSyncEvents (copy)
            local v4 = v3:waitForEquippedValue("HandInvItem", 3)

            if not (if v4 == nil then v4 else v4:IsA("ObjectValue")) then
                if p3.Character == p4 and p4:IsDescendantOf(Workspace) then
                    default.Warn("[InventoryEffectsController] HandInvItem was not available for " .. p4.Name .. ".")
                end

                return nil
            end

            v4.Changed:Connect(function(p5) -- line: 52
                -- upvalues: v3 (copy), ClientSyncEvents (copy)
                ClientSyncEvents.EntityChangeHeldItem:fire(v3, p5)
            end)
        end)

        local t4 = {
            "ArmorInvItem_0",
            "ArmorInvItem_1",
            "ArmorInvItem_2"
        }
        local n1 = 0
        local v5 = false

        while true do
            local v6 = n1

            if v5 then
                n1 += 1
                v6 = n1
            else
                v5 = true
            end

            if n1 < #t4 then
                local v7 = t4[n1 + 1]

                task.spawn(function() -- line: 71
                    -- upvalues: p3 (copy), p4 (copy), v3 (copy), v6 (ref), v7 (copy), default (copy), Workspace (copy), ClientSyncEvents (copy)
                    local v8 = v3:waitForEquippedValue(v7, 3)

                    if not (if v8 == nil then v8 else v8:IsA("ObjectValue")) then
                        if p3.Character == p4 and p4:IsDescendantOf(Workspace) then
                            default.Warn("[InventoryEffectsController] " .. v7 .. " was not available for " .. p4.Name .. ".")
                        end

                        return nil
                    end

                    v8.Changed:Connect(function(p6) -- line: 85
                        -- upvalues: v3 (copy), v6 (ref), ClientSyncEvents (copy)
                        ClientSyncEvents.EntityChangeArmorSlotItem:fire(v3, p6, v6)
                    end)
                end)
                n1 = v6
                continue
            end

            break
        end
    end)
    WatchPlayerCharacter(Players.LocalPlayer, function(p7) -- line: 94
        -- upvalues: p2 (copy), default (copy), AudioManager (copy), KnitClient (copy), Players (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), getItemMeta (copy), GameSound (copy)
        local v10 = EntityUtil:getLocalPlayerEntity()

        if v10 then
            local Value, v11
            local v12 = v10:getInstance():WaitForChild("HandInvItem", 3)

            if if v12 == nil then v12 else v12:IsA("ObjectValue") then
                v12.Changed:Connect(function() -- line: 114
                    -- upvalues: Value (ref), v11 (ref), v12 (copy), p2 (copy), AudioManager (copy), KnitClient (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), getItemMeta (copy), GameSound (copy)
                    local Value2 = v12.Value

                    if Value2 == nil then
                        Value = nil

                        return nil
                    end

                    if Value2 == Value then
                        return nil
                    end

                    Value = Value2

                    local EQUIP_DEFAULT = GameSound.EQUIP_DEFAULT
                    local EQUIP_1 = AnimationType.EQUIP_1
                    local v13 = getItemMeta(Value2.Name)

                    if v13.sword then
                        EQUIP_DEFAULT = GameSound.EQUIP_SWORD
                    elseif not (v13.breakBlock or v13.block) and v13.projectileSource then
                        EQUIP_DEFAULT = GameSound.EQUIP_BOW
                    end

                    if p2.activeAudioPlayback then
                        p2.activeAudioPlayback:Stop()
                    end

                    p2.activeAudioPlayback = AudioManager:playAudio(EQUIP_DEFAULT)

                    local v14 = v11

                    if v14 ~= nil then
                        v14 = v14.IsPlaying
                    end

                    if v14 then
                        v11:Stop(0)
                    end

                    v11 = GameAnimationUtil:playAnimation(Players.LocalPlayer, EQUIP_1, {
                        looped = false,
                        fadeInTime = 0
                    })

                    if KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective() == 0 then
                        p2:setHandItemEffectsVisible(false)
                    end
                end)

                return
            end

            if Players.LocalPlayer.Character == p7 and p7:IsDescendantOf(Workspace) then
                default.Warn("[InventoryEffectsController] HandInvItem was not available for " .. p7.Name .. ".")
            end
        end

        return nil
    end)
    KnitClient.Controllers.CameraPerspectiveController.PerspectiveChanged:Connect(function(p8) -- line: 156
        -- upvalues: p2 (copy)
        if p8 == 0 then
            p2:setHandItemEffectsVisible(false)
        else
            p2:setHandItemEffectsVisible(true)
        end
    end)
end

function self.setHandItemEffectsVisible(_, p10) -- line: 165
    -- upvalues: Players (copy), EntityUtil (copy)
    local v15 = EntityUtil:getEntity(Players.LocalPlayer)

    if v15 ~= nil then
        v15 = v15:getHandItemInstanceFromCharacter()
    end

    if not v15 then
        return nil
    end

    if p10 then
        local Descendants = v15:GetDescendants()

        local function v16(p11) -- line: 178
            if not p11:IsA("Beam") and not p11:IsA("ParticleEmitter") and not p11:IsA("Trail") then
                return
            end

            local CustomizedVisualMode = p11:GetAttribute("CustomizedVisualMode")

            if CustomizedVisualMode ~= 0 and CustomizedVisualMode == CustomizedVisualMode and CustomizedVisualMode ~= "" and CustomizedVisualMode then
                return nil
            end

            p11.Enabled = true
        end

        for v17, v18 in Descendants do
            v16(v18, v17 - 1, Descendants)
        end
    else
        local Descendants = v15:GetDescendants()

        local function v19(p12) -- line: 192
            if not p12:IsA("Beam") and not p12:IsA("ParticleEmitter") and not p12:IsA("Trail") then
                return
            end

            local CustomizedVisualMode = p12:GetAttribute("CustomizedVisualMode")

            if CustomizedVisualMode ~= 0 and CustomizedVisualMode == CustomizedVisualMode and CustomizedVisualMode ~= "" and CustomizedVisualMode then
                return nil
            end

            p12.Enabled = false
        end

        for v20, v21 in Descendants do
            v19(v21, v20 - 1, Descendants)
        end
    end
end

Reflect.defineMetadata(self, "identifier", "client/controllers/global/inventory/character/inventory-effects-controller@InventoryEffectsController")
Reflect.defineMetadata(self, "flamework:implements", { "$:flamework@OnStart" })
Reflect.decorate(self, "$:flamework@Controller", Controller, { {} })

return {
    InventoryEffectsController = self
}
