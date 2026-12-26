-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioManager, WatchCollectionTag = out.AudioManager, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ContentProvider, Players = services.ContentProvider, services.Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local VendingMachineAppWrapper = RuntimeLib.import(script, script.Parent, "ui", "vending-machine-app-wrapper").VendingMachineAppWrapper
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 22
        return "VendingMachineUiController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 28
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 32
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "VendingMachineUiController"
    p1.hasPreloaded = false
end

function self.KnitStart(p2) -- line: 37
    -- upvalues: default (copy), AudioManager (copy), WatchCollectionTag (copy), Maid (copy), make (copy), src (copy), ContentProvider (copy), Players (copy), KnitController (copy), BedwarsImageId (copy), GameSound (copy), VendingMachineAppWrapper (copy)
    KnitController.KnitStart(p2)
    WatchCollectionTag("VendingMachine", function(_) -- line: 40
        -- upvalues: p2 (copy), AudioManager (copy), make (copy), ContentProvider (copy), BedwarsImageId (copy), GameSound (copy)
        if p2.hasPreloaded then
            return nil
        end

        p2.hasPreloaded = true
        ContentProvider:PreloadAsync({
            AudioManager:createAudioPlayer(GameSound.VENDING_ROLL_TICK),
            AudioManager:createAudioPlayer(GameSound.VENDING_ROLL_PRIZE),
            make("ImageLabel", {
                Image = BedwarsImageId.VENDING_RING
            })
        })
    end)
    WatchCollectionTag("VendingMachine", function(p4) -- line: 49
        -- upvalues: default (copy), Maid (copy), src (copy), Players (copy), VendingMachineAppWrapper (copy)
        local v3 = p4:WaitForChild("Screen", 3)

        if not v3 then
            default.Warn("VendingMachineUiController: \"Screen\" did not appear under " .. p4:GetFullName())

            return nil
        end

        local v4 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

        if v4 then
            local v5 = Maid.new()

            v3.AncestryChanged:Connect(function(_, p6) -- line: 61
                -- upvalues: v5 (copy)
                if p6 == nil then
                    v5:DoCleaning()
                end
            end)

            local VendingMachine = src.mount(src.createElement("SurfaceGui", {
                ResetOnSpawn = false,
                Adornee = v3
            }, {
                src.createElement(VendingMachineAppWrapper, {
                    vendingMachine = p4
                })
            }), v4, "VendingMachine")

            v5:GiveTask(function() -- line: 74
                -- upvalues: VendingMachine (copy), src (copy)
                src.unmount(VendingMachine)
            end)

            return
        end

        default.Warn("VendingMachineUiController: \"PlayerGui\" did not appear under " .. Players.LocalPlayer:GetFullName())

        return nil
    end)
end

KnitClient.CreateController(self.new())

return nil
