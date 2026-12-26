-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local CollectionTagAdded, Empty, AudioManager = out.CollectionTagAdded, out.Empty, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players = services.CollectionService, services.Players
local ItemViewport = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "global", "inventory", "ui", "item-viewport").ItemViewport
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local CauldronWrapper = RuntimeLib.import(script, script.Parent, "ui", "cauldron-app").CauldronWrapper
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 27
        return "CauldronController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 33
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 37
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "CauldronController"
    p1.cauldronToMaid = {}
end

function self.KnitStart(p2) -- line: 42
    -- upvalues: CollectionTagAdded (copy), Empty (copy), AudioManager (copy), KnitClient2 (copy), Maid (copy), src2 (copy), default (copy), CollectionService (copy), Players (copy), ItemViewport (copy), KnitController (copy), ItemType (copy), default2 (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    CollectionTagAdded("cauldron", function(p3) -- line: 44
        -- upvalues: p2 (copy), Empty (copy), AudioManager (copy), KnitClient2 (copy), Maid (copy), src2 (copy), default (copy), Players (copy), ItemViewport (copy), ItemType (copy), default2 (copy), GameSound (copy)
        local v3 = p3:WaitForChild("Root", 5)

        if not v3 then
            default.Warn("Timed out waiting for " .. p3:GetFullName() .. ".Root")

            return nil
        end

        local v4 = Maid.new()

        p2.cauldronToMaid[p3] = v4

        local v5 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

        if v5 then
            local v6 = src2.mount(src2.createElement("BillboardGui", {
                LightInfluence = 0,
                StudsOffsetWorldSpace = Vector3.new(0, 5, 0),
                Adornee = v3,
                Size = UDim2.fromScale(2.5, 2.5)
            }, {
                src2.createElement(Empty, {
                    Size = UDim2.fromScale(1, 1),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5)
                }, {
                    src2.createElement(ItemViewport, {
                        ItemType = ItemType.DIAMOND
                    })
                })
            }), v5)

            v4:GiveTask(function() -- line: 76
                -- upvalues: v6 (copy), src2 (copy)
                src2.unmount(v6)
            end)

            local v7 = KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
                Enabled = true,
                ActionText = "Repair (8 diamonds)",
                ObjectText = "Cauldron",
                HoldDuration = 0.3,
                RequiresLineOfSight = false,
                Parent = p3
            })

            v7.Triggered:Connect(function(p4) -- line: 87
                -- upvalues: p3 (copy), v7 (copy), p2 (copy), AudioManager (copy), Players (copy), default2 (copy), GameSound (copy)
                if p4 ~= Players.LocalPlayer or v7.Enabled ~= true then
                    return
                end

                if p3:GetAttribute("Enabled") ~= true then
                    AudioManager:playAudio(GameSound.DEPOSIT_BEE)
                    default2.Client:WaitFor("RepairCauldron"):expect():SendToServer({
                        cauldron = p3
                    })

                    return
                end

                AudioManager:playAudio(GameSound.UI_OPEN)
                p2:disableui()
                p2:enableui(p3)
            end)
            p3:GetAttributeChangedSignal("Enabled"):Connect(function() -- line: 101
                -- upvalues: p3 (copy), v7 (copy)
                if p3:GetAttribute("Enabled") == true then
                    v7.ActionText = "Open"
                else
                    v7.ActionText = "Repair (8 diamonds)"
                end
            end)

            return
        end

        default.Warn("Timed out waiting for " .. Players.LocalPlayer:GetFullName() .. ".PlayerGui")

        return nil
    end)
    CollectionService:GetInstanceRemovedSignal("cauldron"):Connect(function(p5) -- line: 109
        -- upvalues: p2 (copy)
        local v8 = p2.cauldronToMaid[p5]

        if v8 ~= nil then
            v8:DoCleaning()
        end

        p2.cauldronToMaid[p5] = nil
    end)
    task.spawn(function() -- line: 117
        -- upvalues: p2 (copy), Players (copy)
        while true do
            local v9 = task.wait(0.2)

            if v9 ~= 0 and v9 == v9 and v9 then
                task.spawn(function() -- line: 123
                    -- upvalues: p2 (copy), Players (copy)
                    if p2.active and Players.LocalPlayer:DistanceFromCharacter(p2.active.cauldron:GetPrimaryPartCFrame().Position) > p2.active.cauldron.ProximityPrompt.MaxActivationDistance then
                        p2:disableui()
                    end
                end)
                continue
            end

            break
        end
    end)
end

function self.enableui(p6, p7) -- line: 134
    -- upvalues: CreateRoduxApp (copy), CauldronWrapper (copy)
    p7.ProximityPrompt.Enabled = false
    p6.active = {
        tree = CreateRoduxApp("cauldron", CauldronWrapper, {
            cauldron = p7
        }),
        cauldron = p7
    }
end

function self.disableui(p8) -- line: 143
    -- upvalues: src2 (copy)
    if p8.active then
        p8.active.cauldron.ProximityPrompt.Enabled = true
        src2.unmount(p8.active.tree)
        p8.active = nil
    end
end

KnitClient.CreateController(self.new())

return nil
