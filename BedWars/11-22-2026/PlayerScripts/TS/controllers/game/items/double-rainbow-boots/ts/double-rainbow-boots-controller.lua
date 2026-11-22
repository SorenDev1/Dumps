-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, TweenService, Workspace = services.Players, services.TweenService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local t1 = {
    Color3.fromRGB(255, 255, 255),
    Color3.fromRGB(255, 115, 115),
    Color3.fromRGB(255, 188, 105),
    Color3.fromRGB(251, 255, 124),
    Color3.fromRGB(150, 255, 129),
    Color3.fromRGB(101, 201, 255),
    Color3.fromRGB(140, 120, 255),
    Color3.fromRGB(255, 139, 255)
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 25
        return "DoubleRainbowBootsController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 31
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 35
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "DoubleRainbowBootsController"
    p1.maid = Maid.new()
    p1.jumpCountMap = {}
end

function self.KnitStart(p2) -- line: 41
    -- upvalues: default (copy), AudioCategory (copy), AudioManager (copy), KnitClient2 (copy), Maid (copy), Players (copy), Workspace (copy), ClientSyncEvents (copy), KnitController (copy), ClientStore (copy), ItemType (copy), GameSound (copy), t1 (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.RainbowBootsEquipped:connect(function(p3) -- line: 43
        -- upvalues: p2 (copy), default (copy), AudioCategory (copy), AudioManager (copy), Players (copy), Workspace (copy), GameSound (copy), t1 (copy)
        task.spawn(function() -- line: 44
            -- upvalues: p3 (copy), p2 (copy), default (copy), AudioCategory (copy), AudioManager (copy), Players (copy), Workspace (copy), GameSound (copy), t1 (copy)
            local PlayerFromCharacter = Players:GetPlayerFromCharacter(p3.character)
            local v3 = p3.character == Players.LocalPlayer.Character
            local v4 = p3.character:WaitForChild("Humanoid", 1)

            if v4 then
                p2.jumpCountMap[p3.character] = 0

                local v5 = p3.character:WaitForChild("double_rainbow_boots_right", 2)
                local v6 = p3.character:WaitForChild("double_rainbow_boots_left", 2)

                if v5 and v6 then
                    local v7 = v5:WaitForChild("Handle", 5)

                    if v7 then
                        local v8 = v7:WaitForChild("Diamond", 5)

                        if v8 then
                            local v9 = v6:WaitForChild("Handle", 5)

                            if v9 then
                                local v10 = v9:WaitForChild("Diamond", 5)

                                if v10 then
                                    local t5 = {
                                        v8,
                                        v10
                                    }

                                    p3.maid:GiveTask(v4.StateChanged:Connect(function(p4, p5) -- line: 92
                                        -- upvalues: t5 (copy), v3 (copy), p3 (copy), p2 (copy), AudioCategory (copy), AudioManager (copy), GameSound (copy), t1 (copy)
                                        if p5 == Enum.HumanoidStateType.Landed then
                                            p2.jumpCountMap[p3.character] = 0
                                            p2:changeBootColor(t5, p3.character, 0, p3.maid)
                                        elseif p4 == Enum.HumanoidStateType.Freefall and p5 == Enum.HumanoidStateType.Jumping then
                                            AudioManager:playAudio(GameSound.DUCK_JUMP, {
                                                position = if v3 then nil else p3.character:GetPivot().Position,
                                                category = AudioCategory.EFFECTS
                                            })

                                            local v11 = p2.jumpCountMap[p3.character]

                                            if v11 == nil then
                                                v11 = 0
                                            end

                                            local v12 = v11 + 1

                                            if #t1 < v12 then
                                                v12 = 0
                                            end

                                            p2.jumpCountMap[p3.character] = v12
                                            p2:changeBootColor(t5, p3.character, v12, p3.maid)
                                        end
                                    end))

                                    return
                                end

                                default.Warn("DoubleRainbowBootsController: \"Diamond\" did not appear under " .. v9:GetFullName())
                            else
                                default.Warn("DoubleRainbowBootsController: \"Handle\" did not appear under " .. v6:GetFullName())
                            end
                        else
                            default.Warn("DoubleRainbowBootsController: \"Diamond\" did not appear under " .. v7:GetFullName())
                        end
                    else
                        default.Warn("DoubleRainbowBootsController: \"Handle\" did not appear under " .. v5:GetFullName())
                    end
                end
            elseif (not PlayerFromCharacter or PlayerFromCharacter.Character == p3.character) and p3.character:IsDescendantOf(Workspace) then
                default.Warn("DoubleRainbowBootsController: \"Humanoid\" did not appear under " .. p3.character:GetFullName())
                p3.maid:DoCleaning()

                return nil
            end

            p3.maid:DoCleaning()

            return nil
        end)
    end)
    ClientStore.changed:connect(function(p6, p7) -- line: 122
        -- upvalues: p2 (copy), KnitClient2 (copy), Maid (copy), Players (copy), ClientSyncEvents (copy), ItemType (copy)
        local armor = p7.Inventory.observedInventory.inventory.armor
        local armor2 = p6.Inventory.observedInventory.inventory.armor

        if armor == armor2 or not Players.LocalPlayer.Character then
            return nil
        end

        local jumpModifier = p2.jumpModifier

        if jumpModifier ~= nil then
            jumpModifier:Destroy()
        end

        p2.maid:DoCleaning()

        local function v13(p8) -- line: 136
            -- upvalues: armor2 (copy)
            local v14

            for v15, v16 in armor2 do
                local _ = v15 - 1

                if (v16 ~= "empty" and v16.itemType == p8) == true then
                    v14 = v16
                    break
                end

                v14 = nil
            end

            return v14 ~= nil
        end

        if v13(ItemType.DOUBLE_RAINBOW_BOOTS) then
            p2.jumpModifier = KnitClient2.Controllers.JumpHeightController:getJumpModifier():addModifier({
                jumpHeightMultiplier = 1.2,
                airJumps = 7
            })
            ClientSyncEvents.RainbowBootsEquipped:fire(Maid.new(), Players.LocalPlayer.Character)
        end
    end)
end

function self.changeBootColor(_, p10, p11, p12, p13) -- line: 160
    -- upvalues: TweenService (copy), t1 (copy)
    for _, v17 in p10 do
        if v17.Parent == nil or p11.Parent == nil then
            p13:DoCleaning()

            return nil
        end

        TweenService:Create(v17, TweenInfo.new(0.5), {
            Color = t1[p12 + 1]
        }):Play()
    end
end

KnitClient.CreateController(self.new())

return nil
