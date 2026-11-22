-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local WatchCollectionTag = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local BedHealthBarUi = RuntimeLib.import(script, script.Parent, "ui", "bed-health-bar-ui").BedHealthBarUi
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 22
        return "BedHealthDisplayController"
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
    p1.Name = "BedHealthDisplayController"
    p1.bedHealthBillboardsDisabled = false
end

function self.KnitStart(p2) -- line: 37
    -- upvalues: BlockEngine (copy), WatchCollectionTag (copy), KnitClient (copy), ClientSyncEvents (copy), KnitController (copy), ClientStore (copy), getItemMeta (copy), ItemType (copy), default2 (copy), GameSound (copy)
    KnitController.KnitStart(p2)

    if p2.bedHealthBillboardsDisabled then
        return nil
    end

    KnitClient.Controllers.PreloadController:runPreload({
        sounds = {
            GameSound.BED_DAMAGED_ALERT_OVERLAY,
            GameSound.BED_DAMAGED_ALERT_OVERLAY
        }
    })
    WatchCollectionTag("bed", function(p3) -- line: 45
        -- upvalues: p2 (copy), BlockEngine (copy), ClientSyncEvents (copy), ClientStore (copy), getItemMeta (copy), ItemType (copy)
        p2:mountBedHealthBarDisplay(p3)

        local v3 = BlockEngine:getStore():getBlockData(BlockEngine:getBlockPosition(p3.Position))
        local TeamId = p3:GetAttribute("TeamId")

        if not v3 then
            return nil
        end

        local Health = v3:GetAttribute("Health")
        local block, v4

        if Health ~= nil then
            v4 = Health
        else
            local MaxHealth = p3:GetAttribute("MaxHealth")

            if MaxHealth ~= nil then
                v4 = MaxHealth
            else
                block = getItemMeta(ItemType.BED).block

                if block ~= nil then
                    block = block.health
                end

                v4 = if block ~= nil then block else 24
            end
        end

        local v5 = v4

        ClientStore:dispatch({
            type = "SetBedHealth",
            teamId = TeamId,
            bedHealth = v4,
            maxBedHealth = v4
        })

        local BedPlatingAmount = p3:GetAttribute("BedPlatingAmount")

        if BedPlatingAmount == nil then
            BedPlatingAmount = 0
        end

        local BedPlatingAmount2 = BedPlatingAmount
        local BedPlatingAmount3 = BedPlatingAmount

        v3:GetAttributeChangedSignal("Health"):Connect(function() -- line: 81
            -- upvalues: v3 (copy), TeamId (copy), v4 (ref), v5 (ref), BedPlatingAmount3 (ref), ClientSyncEvents (copy), ClientStore (copy)
            local Health = v3:GetAttribute("Health")
            local v6 = if Health == 0 then Health elseif Health == Health then Health and Health < v5 else Health

            if v6 ~= 0 and v6 == v6 and v6 then
                v5 = Health
                ClientSyncEvents.BedDamaged:fire(TeamId, v5, BedPlatingAmount3, false)
                ClientStore:dispatch({
                    type = "SetBedHealth",
                    teamId = TeamId,
                    bedHealth = v5,
                    maxBedHealth = v4
                })
            end
        end)
        p3:GetAttributeChangedSignal("BedPlatingAmount"):Connect(function() -- line: 98
            -- upvalues: p3 (copy), TeamId (copy), v5 (ref), BedPlatingAmount2 (ref), BedPlatingAmount3 (ref), ClientSyncEvents (copy), ClientStore (copy)
            local BedPlatingAmount = p3:GetAttribute("BedPlatingAmount")

            if BedPlatingAmount == nil then
                BedPlatingAmount = 0
            end

            if BedPlatingAmount2 < BedPlatingAmount then
                BedPlatingAmount2 = BedPlatingAmount
            end

            local v8 = if BedPlatingAmount == 0 then BedPlatingAmount elseif BedPlatingAmount == BedPlatingAmount then BedPlatingAmount and BedPlatingAmount < BedPlatingAmount3 else BedPlatingAmount

            if v8 ~= 0 and v8 == v8 and v8 then
                BedPlatingAmount3 = BedPlatingAmount
                ClientSyncEvents.BedDamaged:fire(TeamId, v5, BedPlatingAmount3, true)
                ClientStore:dispatch({
                    type = "SetBedPlatingHealth",
                    teamId = TeamId,
                    platingHealth = BedPlatingAmount3,
                    maxPlatingHealth = BedPlatingAmount2
                })
            end
        end)
    end)
    WatchCollectionTag("InflatableBed", function(p4) -- line: 123
        -- upvalues: p2 (copy), BlockEngine (copy), ClientSyncEvents (copy), ClientStore (copy), getItemMeta (copy), ItemType (copy)
        p2:mountBedHealthBarDisplay(p4)

        local TeamId = p4:GetAttribute("TeamId")
        local v10 = BlockEngine:getStore():getBlockData(BlockEngine:getBlockPosition(p4.Position))

        if not v10 then
            return nil
        end

        local Health = v10:GetAttribute("Health")
        local block, v11

        if Health ~= nil then
            v11 = Health
        else
            local MaxHealth = p4:GetAttribute("MaxHealth")

            if MaxHealth ~= nil then
                v11 = MaxHealth
            else
                block = getItemMeta(ItemType.INFLATABLE_BED).block

                if block ~= nil then
                    block = block.health
                end

                v11 = if block ~= nil then block else 24
            end
        end

        local v12 = v11

        ClientStore:dispatch({
            type = "SetBedHealth",
            teamId = TeamId,
            bedHealth = v11,
            maxBedHealth = v11
        })

        local BedPlatingAmount = p4:GetAttribute("BedPlatingAmount")

        if BedPlatingAmount == nil then
            BedPlatingAmount = 0
        end

        local BedPlatingAmount2 = BedPlatingAmount
        local BedPlatingAmount3 = BedPlatingAmount

        v10:GetAttributeChangedSignal("Health"):Connect(function() -- line: 158
            -- upvalues: p4 (copy), TeamId (copy), v11 (ref), v12 (ref), BedPlatingAmount3 (ref), ClientSyncEvents (copy), ClientStore (copy)
            local Health = p4:GetAttribute("Health")
            local v13 = if Health == 0 then Health elseif Health == Health then Health and Health < v12 else Health

            if v13 ~= 0 and v13 == v13 and v13 then
                v12 = Health
                ClientSyncEvents.BedDamaged:fire(TeamId, v12, BedPlatingAmount3, false)
                ClientStore:dispatch({
                    type = "SetBedHealth",
                    teamId = TeamId,
                    bedHealth = v12,
                    maxBedHealth = v11
                })
            end
        end)
        p4:GetAttributeChangedSignal("BedPlatingAmount"):Connect(function() -- line: 175
            -- upvalues: p4 (copy), TeamId (copy), v12 (ref), BedPlatingAmount2 (ref), BedPlatingAmount3 (ref), ClientSyncEvents (copy), ClientStore (copy)
            local BedPlatingAmount = p4:GetAttribute("BedPlatingAmount")

            if BedPlatingAmount == nil then
                BedPlatingAmount = 0
            end

            if BedPlatingAmount2 < BedPlatingAmount then
                BedPlatingAmount2 = BedPlatingAmount
            end

            local v15 = if BedPlatingAmount == 0 then BedPlatingAmount elseif BedPlatingAmount == BedPlatingAmount then BedPlatingAmount and BedPlatingAmount < BedPlatingAmount3 else BedPlatingAmount

            if v15 ~= 0 and v15 == v15 and v15 then
                BedPlatingAmount3 = BedPlatingAmount
                ClientSyncEvents.BedDamaged:fire(TeamId, v12, BedPlatingAmount3, true)
                ClientStore:dispatch({
                    type = "SetBedPlatingHealth",
                    teamId = TeamId,
                    platingHealth = BedPlatingAmount3,
                    maxPlatingHealth = BedPlatingAmount2
                })
            end
        end)
    end)
    default2.Client:Get("AddBedPlating"):Connect(function(p5) -- line: 201
        -- upvalues: ClientStore (copy)
        local TeamId = p5:GetAttribute("TeamId")
        local BedPlatingAmount = p5:GetAttribute("BedPlatingAmount")

        if BedPlatingAmount == nil then
            BedPlatingAmount = 0
        end

        ClientStore:dispatch({
            type = "SetBedPlatingHealth",
            teamId = TeamId,
            platingHealth = BedPlatingAmount,
            maxPlatingHealth = BedPlatingAmount
        })
    end)
end

function self.mountBedHealthBarDisplay(p6, p7) -- line: 217
    -- upvalues: default (copy), Maid (copy), src (copy), Players (copy), BedHealthBarUi (copy)
    if p6.bedHealthBillboardsDisabled then
        return nil
    end

    local v17 = Maid.new()
    local v18 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

    if v18 then
        local v19 = src.mount(src.createElement(BedHealthBarUi, {
            BedBlock = p7,
            PlatingExpireTime = p7:GetAttribute("BedPlatingExpireTime"),
            ShieldExpireTime = p7:GetAttribute("BedShieldEndTime")
        }), v18, "BedHealthBarDisplay")

        local function v20() -- line: 233
            -- upvalues: p7 (copy), v19 (ref), src (copy), BedHealthBarUi (copy)
            v19 = src.update(v19, src.createElement(BedHealthBarUi, {
                BedBlock = p7,
                PlatingExpireTime = p7:GetAttribute("BedPlatingExpireTime"),
                ShieldExpireTime = p7:GetAttribute("BedShieldEndTime")
            }))
        end

        v17:GiveTask(p7:GetAttributeChangedSignal("BedPlatingExpireTime"):Connect(function() -- line: 240
            -- upvalues: v20 (copy)
            v20()
        end))
        v17:GiveTask(p7:GetAttributeChangedSignal("BedShieldEndTime"):Connect(function() -- line: 243
            -- upvalues: v20 (copy)
            v20()
        end))
        p7.Destroying:Connect(function() -- line: 246
            -- upvalues: v17 (copy), v19 (ref), src (copy)
            src.unmount(v19)
            v17:DoCleaning()
        end)

        return
    end

    default.Warn("BedHealthDisplayController: \"PlayerGui\" did not appear under " .. Players.LocalPlayer:GetFullName())

    return nil
end

function self.removeBedHealthBillboards(_) -- line: 251
    -- upvalues: default (copy), Players (copy)
    local v21 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

    if not v21 then
        default.Warn("BedHealthDisplayController: \"PlayerGui\" did not appear under " .. Players.LocalPlayer:GetFullName())

        return nil
    end

    local Children = v21:GetChildren()

    local function v22(p9) -- line: 258
        if p9.Name == "BedHealthBillboard" then
            p9:Destroy()
        end
    end

    for v23, v24 in Children do
        local _ = v23 - 1

        if v24.Name == "BedHealthBillboard" then
            v24:Destroy()
        end
    end
end

function self.disableBedHealthBillboards(p10) -- line: 267
    p10.bedHealthBillboardsDisabled = true
end

KnitClient.CreateController(self.new())

return nil
