-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local GameQueryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").GameQueryUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local HttpService, Players, UserInputService = services.HttpService, services.Players, services.UserInputService
local ProjectileHandler = RuntimeLib.import(script, script.Parent.Parent.Parent, "combat", "projectile", "projectile-handler").ProjectileHandler
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 21
        return "BlunderbussController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 27
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 31
    -- upvalues: Maid (copy), HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "BlunderbussController"
    p1.maid = Maid.new()
end

function self.KnitStart(p2) -- line: 36
    -- upvalues: HandKnitController (copy)
    HandKnitController.KnitStart(p2)
end

function self.isRelevantItem(_, p4) -- line: 39
    -- upvalues: ItemType (copy)
    return p4.itemType == ItemType.BLUNDERBUSS
end

function self.onEnable(p5, _, _) -- line: 42
    -- upvalues: Flamework (copy), HttpService (copy), UserInputService (copy)
    if UserInputService.TouchEnabled then
        p5.maid:GiveTask(UserInputService.TouchTapInWorld:Connect(function(_, p9) -- line: 45
            -- upvalues: p5 (copy)
            if not p9 then
                p5:fire()
            end
        end))
    end

    local v3 = "shoot-blunderbuss:" .. HttpService:GenerateGUID(false)
    local v5 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        action = "Attack",
        actionId = v3,
        boundFunction = function(_, p11, _) -- boundFunction | line: 56
            -- upvalues: p5 (copy)
            if p11 == Enum.UserInputState.Begin then
                p5:fire()
            end
        end
    })

    p5.maid:GiveTask(v5)
end

function self.onDisable(p13) -- line: 64
    p13.maid:DoCleaning()
end

function self.fire(p14) -- line: 67
    -- upvalues: Flamework (copy), GameQueryUtil (copy), KnitClient2 (copy), Players (copy), ProjectileHandler (copy), getItemMeta (copy), ItemType (copy)
    if Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):isOnCooldown("blunderbuss-shot") then
        if Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):getRemainingCooldown("blunderbuss-shot") < 0.2 then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):registerBufferedCallback("blunderbuss-shot", "callback", function() -- line: 70
                -- upvalues: p14 (copy)
                p14:fire()
            end)
        end

        return nil
    end

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):setOnCooldown("blunderbuss-shot", getItemMeta(ItemType.BLUNDERBUSS).projectileSource.fireDelaySec)

    local UnitRay = Players.LocalPlayer:GetMouse().UnitRay
    local v6 = GameQueryUtil:raycast(UnitRay.Origin, UnitRay.Direction * 600)
    local v7 = UnitRay.Origin + UnitRay.Direction * 100

    if v6 then
        v7 = v6.Position
    end

    local v8 = ProjectileHandler.new(1, 1, "blunderbuss_bullet", nil, v7, (Vector3.new(0, 2, 0)))
    local v9 = p14:getHandItem()

    if not v9 then
        return nil
    end

    local v10 = getItemMeta(v9.itemType)

    if v10.projectileSource then
        KnitClient2.Controllers.ProjectileController:launchProjectile(v9.tool.Name, nil, v8, v9.tool, v10.projectileSource, nil, ItemType.BLUNDERBUSS_BULLET)
    end
end

KnitClient.CreateController(self.new())

return nil
