-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Queue = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "datastructures", "out").Queue
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService = services.Players, services.RunService
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local MerchantDiscount = RuntimeLib.import(script, script.Parent, "ui", "merchant-discount").MerchantDiscount
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 26
        return "MerchantKitController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 32
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 36
    -- upvalues: Queue (copy), src (copy), BedwarsKit (copy), default2 (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.MERCHANT)
    p1.Name = "MerchantKitController"
    p1.discountedItems = {}
    p1.discountedItemsEvent = default2.Client:Get("MerchantItems")
    p1.discountAppliedEvent = default2.Client:Get("MerchantDiscountApplied")
    p1.purchaseQueue = Queue.new()
    p1.queueAccumulator = 0
    p1.frameRef = src.createRef()
end

function self.onKitLocalActivated(_, _) -- line: 46
end

function self.onKitLocalDeactivated(_) -- line: 48
end

function self.onKitReplicationActivated(p5, p6) -- line: 50
    -- upvalues: src (copy), RunService (copy), ClientStore (copy), MerchantDiscount (copy)
    p5:createUIContainer()
    p6:GiveTask(p5.discountedItemsEvent:Connect(function(p7) -- line: 52
        -- upvalues: p5 (copy), ClientStore (copy)
        p5.discountedItems = p7.items
        ClientStore:dispatch({
            type = "IncrementTaxState"
        })
    end))
    p6:GiveTask(p5.discountAppliedEvent:Connect(function(p8) -- line: 58
        -- upvalues: p5 (copy)
        p5.purchaseQueue:Push(p8)
    end))
    RunService.Heartbeat:Connect(function(p9) -- line: 61
        -- upvalues: p5 (copy), src (copy), MerchantDiscount (copy)
        if not p5.purchaseQueue:IsEmpty() then
            p5.queueAccumulator += p9
        end

        if not (p5.queueAccumulator >= 0.5) then
            return
        end

        local v3 = p5.purchaseQueue:Pop()

        if v3 then
            local v4 = p5.frameRef:getValue()

            if v4 then
                p5:scheduleForDeletion((src.mount(src.createElement(MerchantDiscount, {
                    item = v3.item,
                    refund = v3.refund
                }), v4)))
            end
        end

        p5.queueAccumulator = 0
    end)
end

function self.onKitReplicationDeactivated(_) -- line: 81
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 83
end

function self.onAbilityUsed(_, _, p16) -- line: 85
    -- upvalues: AudioManager (copy), AbilityId (copy), GameSound (copy)
    if p16.ability ~= AbilityId.MERCHANT_REROLL then
        return nil
    end

    AudioManager:playAudio(GameSound.BOUNTY_CLAIMED)
end

function self.createUIContainer(p17) -- line: 91
    -- upvalues: src (copy), default (copy), Players (copy)
    local v6 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

    if not v6 then
        default.Warn("Timed out waiting for " .. Players.LocalPlayer:GetFullName() .. ".PlayerGui")

        return nil
    end

    src.mount(src.createElement("ScreenGui", {
        ResetOnSpawn = false
    }, {
        DiscountContainer = src.createElement("Frame", {
            [src.Ref] = p17.frameRef,
            Size = UDim2.fromScale(0.9, 0.9),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundTransparency = 1,
            Active = false
        }, {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                HorizontalAlignment = Enum.HorizontalAlignment.Right,
                Padding = UDim.new(0, 15)
            })
        })
    }), v6)
end

function self.scheduleForDeletion(_, p19) -- line: 117
    -- upvalues: src (copy)
    task.delay(2, function() -- line: 118
        -- upvalues: p19 (copy), src (copy)
        src.unmount(p19)
    end)
end

KnitClient.CreateController(self.new())

return nil
