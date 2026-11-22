-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local MapUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "data-structure", "out").MapUtil
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, TweenService, Workspace = services.CollectionService, services.Players, services.TweenService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BalanceFile = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "balance-file").BalanceFile
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local PirateFlagStash = RuntimeLib.import(script, script.Parent, "ui", "pirate-flag-stash").PirateFlagStash
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 28
        return "PirateFlagController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 34
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 38
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "PirateFlagController"
    p1.ownedFlags = {}
    p1.flagCollectedMap = {}
    p1.flagToTree = {}
end

function self.KnitStart(p2) -- line: 45
    -- upvalues: RuntimeLib (copy), Flamework (copy), BlockEngine (copy), AudioManager (copy), Players (copy), KnitController (copy), BalanceFile (copy), default (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    RuntimeLib.Promise.defer(function() -- line: 47
        -- upvalues: p2 (copy), RuntimeLib (copy)
        while true do
            local v3 = task.wait(3)

            if v3 ~= 0 and v3 == v3 and v3 then
                RuntimeLib.Promise.defer(function() -- line: 53
                    -- upvalues: p2 (copy)
                    p2:checkForPickUp()
                end)
                continue
            end

            break
        end
    end)
    default.Client:Get("PirateFlagPlaced"):Connect(function(p3) -- line: 58
        -- upvalues: p2 (copy), Flamework (copy), BlockEngine (copy), AudioManager (copy), Players (copy), BalanceFile (copy), GameSound (copy)
        if not p3.flagPosition then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                message = "There is another pirate flag nearby!"
            })

            return nil
        end

        local v4
        local v5 = BlockEngine:getWorldPosition(p3.flagPosition)
        local v6 = BlockEngine:getStore():getBlockAt(p3.flagPosition)

        if p3.placer == Players.LocalPlayer then
            if v6 then
                v4 = p2:createBuffCircleIndicator(v6:GetPivot().Position, BalanceFile.PIRATE_FLAG_RANGE, {
                    fadeOutAfterSec = 1.25,
                    parent = v6
                })
            end

            table.insert(p2.ownedFlags, v5)
        end

        local v7

        if v6 ~= nil then
            v6 = v6.Destroying:Connect(function() -- line: 84
                -- upvalues: p3 (copy), v4 (ref), v7 (ref), p2 (copy)
                local v8 = v4

                if v8 ~= nil then
                    v8:Destroy()
                end

                if p3.flagPosition then
                    p2.flagCollectedMap[p3.flagPosition] = nil
                    p2.flagToTree[p3.flagPosition] = nil
                end

                local v9 = v7

                if v9 ~= nil then
                    v9:Disconnect()
                end
            end)
        end

        v7 = v6
        AudioManager:playAudio(GameSound.FLAG_DROP, {
            position = if p3.placer == Players.LocalPlayer then nil else p3.flagPosition
        })
    end)
end

function self.checkForPickUp(p4) -- line: 109
    -- upvalues: BlockEngine (copy), MapUtil (copy), CollectionService (copy), Players (copy), Workspace (copy), BalanceFile (copy), InventoryUtil (copy), getItemMeta (copy), default (copy)
    local n1 = 0
    local v10 = false

    while true do
        if v10 then
            n1 += 1
        else
            v10 = true
        end

        if n1 < #p4.ownedFlags then
            local v11 = p4.ownedFlags[n1 + 1]
            local v12 = BlockEngine:getBlockPosition(v11)

            if BlockEngine:getStore():getBlockAt(v12) then
                local ItemDrop = CollectionService:GetTagged("ItemDrop")
                local t5 = {}
                local n2 = 0

                for v13, v14 in ItemDrop do
                    local _ = v13 - 1

                    if (v11 - v14.Position).Magnitude <= BalanceFile.PIRATE_FLAG_RANGE == true then
                        n2 += 1
                        t5[n2] = v14
                    end
                end

                local function v15(p5) -- line: 153
                    -- upvalues: Workspace (copy)
                    return Workspace:GetServerTimeNow() > p5:GetAttribute("PickupReadyTime")
                end

                local t6 = {}
                local n3 = 0

                for v16, v17 in t5 do
                    local _ = v16 - 1

                    if Workspace:GetServerTimeNow() > v17:GetAttribute("PickupReadyTime") == true then
                        n3 += 1
                        t6[n3] = v17
                    end
                end

                local function v18(p6) -- line: 168
                    local ClientPickupAttemptTime = p6:GetAttribute("ClientPickupAttemptTime")

                    if ClientPickupAttemptTime == nil then
                        return true
                    end

                    return tick() - ClientPickupAttemptTime > 5
                end

                local t7 = {}
                local n4 = 0

                for v19, v20 in t6 do
                    local _ = v19 - 1
                    local ClientPickupAttemptTime = v20:GetAttribute("ClientPickupAttemptTime")

                    if (ClientPickupAttemptTime == nil or tick() - ClientPickupAttemptTime > 5) == true then
                        n4 += 1
                        t7[n4] = v20
                    end
                end

                local function v21(p7) -- line: 187
                    local ClientDropTime = p7:GetAttribute("ClientDropTime")

                    return not (ClientDropTime ~= 0 and ClientDropTime == ClientDropTime and ClientDropTime ~= "" and ClientDropTime)
                end

                local t8 = {}
                local n5 = 0

                for v22, v23 in t7 do
                    local _ = v22 - 1
                    local ClientDropTime = v23:GetAttribute("ClientDropTime")

                    if (ClientDropTime == 0 or ClientDropTime ~= ClientDropTime or ClientDropTime == "" or not ClientDropTime) == true then
                        n5 += 1
                        t8[n5] = v23
                    end
                end

                local function v24(p8) -- line: 207
                    -- upvalues: Players (copy), InventoryUtil (copy), getItemMeta (copy)
                    local v25 = getItemMeta(p8.Name)

                    if (if v25 == nil then v25 else v25.maxStackSize) ~= nil then
                        local v26 = InventoryUtil.getToolFromInventory(Players.LocalPlayer, p8.Name)

                        if (if v26 == nil then v26 else v26.amount) ~= nil and v26.amount >= v25.maxStackSize.amount then
                            return false
                        end
                    end

                    return true
                end

                local t9 = {}
                local n6 = 0

                for v27, v28 in t8 do
                    local _ = v27 - 1
                    local v29 = getItemMeta(v28.Name)
                    local v30 = if v29 == nil then v29 else v29.maxStackSize
                    local v31 = true

                    if v30 ~= nil then
                        local v32 = InventoryUtil.getToolFromInventory(Players.LocalPlayer, v28.Name)

                        v31 = (if v32 == nil then v32 else v32.amount) == nil or not (v32.amount >= v29.maxStackSize.amount)
                    end

                    if v31 == true then
                        n6 += 1
                        t9[n6] = v28
                    end
                end

                local v33 = false
                local n7 = 0

                while true do
                    if v33 then
                        n7 += 1
                    else
                        v33 = true
                    end

                    if not (n7 < math.min(5, #t9)) then
                        break
                    end

                    local v35 = t9[n7 + 1]

                    v35:SetAttribute("ClientPickupAttemptTime", tick())
                    default.Client:Get("PirateFlagPickUpItem"):CallServerAsync({
                        itemDrop = v35,
                        flagPosition = v11
                    })

                    local flagCollectedMap = p4.flagCollectedMap
                    local Name = v35.Name
                    local Amount = v35:GetAttribute("Amount")
                    local t10 = {}

                    t10[Name] = Amount

                    local v36 = MapUtil.getOrCreate(flagCollectedMap, v11, t10)
                    local Name2 = v35.Name
                    local v37 = v36[v35.Name]

                    if v37 == nil then
                        v37 = 0
                    end

                    v36[Name2] = v37 + v35:GetAttribute("Amount")
                end

                p4:updateBillboard(v11)
            else
                local ownedFlags = p4.ownedFlags

                table.remove(ownedFlags, n1 + 1)
            end

            continue
        end

        break
    end
end

function self.updateBillboard(p9, p10) -- line: 278
    -- upvalues: BlockEngine (copy), src (copy), PirateFlagStash (copy)
    local v38 = p9.flagToTree[p10]
    local v39 = p9.flagCollectedMap[p10]

    if not v39 then
        return nil
    end

    local v40 = BlockEngine:getStore():getBlockAt(BlockEngine:getBlockPosition(p10))

    if not v40 then
        return nil
    end

    if v38 then
        src.update(v38, src.createElement(PirateFlagStash, {
            ItemsCollected = v39,
            Flag = v40
        }))
    else
        local v41 = src.mount(src.createElement(PirateFlagStash, {
            ItemsCollected = v39,
            Flag = v40
        }), v40)

        p9.flagToTree[p10] = v41
    end
end

function self.createBuffCircleIndicator(_, p12, p13, p14) -- line: 307
    -- upvalues: make (copy), TweenService (copy), Workspace (copy), BLOCK_SIZE (copy)
    local v42 = TweenInfo.new(0.5, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut)
    local v43 = TweenInfo.new(0.75, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut)
    local t11 = {
        Name = "BuffCircle"
    }
    local v44 = if p14 == nil then p14 else p14.parent

    t11.Parent = if v44 == nil then Workspace else v44
    t11.Size = Vector3.new(0.15, 0, 0)
    t11.CFrame = CFrame.new(p12) - Vector3.new(0, BLOCK_SIZE / 2, 0)
    t11.Orientation = Vector3.new(0, 0, 90)
    t11.Shape = Enum.PartType.Cylinder

    local v47 = if p14 == nil then p14 else p14.color

    t11.Color = if v47 == nil then Color3.fromRGB(255, 255, 255) else v47

    local v48 = if p14 == nil then p14 else p14.transparency

    t11.Transparency = if v48 == nil then 0 else v48
    t11.CastShadow = false
    t11.Material = Enum.Material.ForceField
    t11.Reflectance = 0
    t11.Anchored = true
    t11.CanCollide = false
    t11.CanTouch = false
    t11.CanQuery = false

    local v49 = make("Part", t11)
    local v52 = TweenService:Create(v49, v42, {
        Size = Vector3.new(0, p13 * 2, p13 * 2)
    })

    v52:Play()

    local connection

    connection = v52.Completed:Connect(function() -- line: 371
        -- upvalues: p13 (copy), v43 (copy), v49 (copy), connection (ref), TweenService (copy)
        TweenService:Create(v49, v43, {
            Size = Vector3.new(0.25, p13 * 2, p13 * 2),
            Position = Vector3.new(v49.Position.X, v49.Position.Y + 0.125 + 0.1, v49.Position.Z)
        }):Play()
        connection:Disconnect()
    end)

    if (if p14 == nil then p14 else p14.fadeOutAfterSec) ~= nil then
        local _task = task
        local v56 = if p14 == nil then p14 else p14.fadeOutAfterSec

        _task.delay(v56, function() -- line: 388
            -- upvalues: v49 (copy), TweenService (copy)
            local v57 = TweenService:Create(v49, TweenInfo.new(1), {
                Transparency = 1
            })

            v57:Play()

            local connection

            connection = v57.Completed:Connect(function() -- line: 395
                -- upvalues: connection (ref), v49 (copy)
                v49:Destroy()
                connection:Disconnect()
            end)
        end)
    end

    return v49
end

KnitClient.CreateController(self.new())

return nil
