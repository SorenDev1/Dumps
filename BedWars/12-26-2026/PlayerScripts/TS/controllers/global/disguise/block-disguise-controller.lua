-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local GreedyBlockHandler = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out", "shared", "handler", "handlers", "greedy", "greedy-block-handler").GreedyBlockHandler
local MapUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "data-structure", "out").MapUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local scaleModel = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "scale-model", "out").scaleModel
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, Workspace = services.CollectionService, services.Players, services.ReplicatedStorage, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local MimicBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "mimic-balance-file").MimicBalance
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local ItemUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-util").ItemUtil
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local StatusEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-util").StatusEffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 29
        return "BlockDisguiseController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 35
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 39
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "BlockDisguiseController"
    p1.disguisedPlayerMap = {}
end

function self.KnitStart(p2) -- line: 44
    -- upvalues: Players (copy), ClientSyncEvents (copy), KnitController (copy), StatusEffectType (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.StatusEffectAdded:connect(function(p3) -- line: 46
        -- upvalues: p2 (copy), Players (copy), StatusEffectType (copy)
        if p3.statusEffect ~= StatusEffectType.INVISIBILITY then
            return nil
        end

        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p3.entityInstance)

        if not PlayerFromCharacter then
            return nil
        end

        local v4 = p2:getPlayerBlockModel(PlayerFromCharacter)

        if v4 then
            p2:setTransparencyOfModel(v4, 1)
        end
    end)
    ClientSyncEvents.StatusEffectRemoved:connect(function(p4) -- line: 59
        -- upvalues: p2 (copy), Players (copy), StatusEffectType (copy)
        if p4.statusEffect ~= StatusEffectType.INVISIBILITY then
            return nil
        end

        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p4.entityInstance)

        if not PlayerFromCharacter then
            return nil
        end

        local v5 = p2:getPlayerBlockModel(PlayerFromCharacter)

        if v5 then
            p2:setTransparencyOfModel(v5, 0)
        elseif PlayerFromCharacter.Character then
            p2:setTransparencyOfModel(PlayerFromCharacter.Character, 0)
        end
    end)
end

function self.getPlayerBlockModel(_, p6) -- line: 75
    -- upvalues: Workspace (copy)
    return Workspace:FindFirstChild("DisguisedPlayerBlock_" .. tostring(p6.UserId))
end

function self.anchorBlockModel(_, p8) -- line: 78
    -- upvalues: Workspace (copy)
    local v6 = Workspace:FindFirstChild("DisguisedPlayerBlock_" .. tostring(p8.UserId))

    if not v6 then
        return false
    end

    local Descendants = v6:GetDescendants()

    local function v7(p9) -- line: 84
        if p9:IsA("BasePart") then
            p9.Anchored = true
            p9.CanCollide = false
        elseif p9:IsA("WeldConstraint") then
        end
    end

    for v8, v9 in Descendants do
        local _ = v8 - 1

        if v9:IsA("BasePart") then
            v9.Anchored = true
            v9.CanCollide = false
        elseif v9:IsA("WeldConstraint") then
        end
    end

    return true
end

function self.disguisePlayerAsBlock(p10, p11, p12, p13) -- line: 96
    -- upvalues: RuntimeLib (copy), default (copy), BlockEngine (copy), GreedyBlockHandler (copy), MapUtil (copy), Maid (copy), make (copy), scaleModel (copy), CollectionService (copy), ReplicatedStorage (copy), Workspace (copy), BLOCK_SIZE (copy), MimicBalance (copy), EntityUtil (copy), ItemUtil (copy), StatusEffectType (copy), StatusEffectUtil (copy)
    local Model

    if p13 then
        local v10 = BlockEngine:getHandlerRegistry():getHandler(p12)

        if not RuntimeLib.instanceof(v10, GreedyBlockHandler) then
            return nil
        end

        local v11 = v10:createNewInstance(p13.data)

        v11.Color = p13.color
        v11.Material = p13.material
        v11.MaterialVariant = p13.materialVariant
        v11.Transparency = p13.transparency
        v11.Reflectance = p13.reflectance

        local v12 = Color3.fromRGB(0, 0, 0)
        local t4 = {
            v11
        }
        local v13 = #t4
        local Descendants = v11:GetDescendants()

        table.move(Descendants, 1, #Descendants, v13 + 1, t4)

        for _, v14 in t4 do
            if v14:IsA("BasePart") then
                v14.Color = v14.Color:Lerp(v12, MimicBalance.MIMIC_BLOCK_TINT_STRENGTH)
            end
        end

        v11.Name = "Handle"
        Model = Instance.new("Model")
        v11.Parent = Model
        Model.PrimaryPart = v11
    else
        local v15 = ReplicatedStorage:WaitForChild("Items", 10)

        if v15 ~= nil then
            v15 = v15:WaitForChild(p12, 3)
        end

        if not v15 then
            default.Warn("[BlockDisguiseController] Item " .. p12 .. " was not available after waiting for it.")

            return nil
        end

        Model = ItemUtil.cloneItemIntoModel(v15)
    end

    local BasePart = Model:FindFirstChildWhichIsA("BasePart")
    local Character = p11.Character
    local v16 = if Character == nil then Character else Character:FindFirstChildWhichIsA("Humanoid")
    local v17 = if Character == nil then Character else Character.PrimaryPart

    if not (BasePart and Character and v16 and v17) then
        Model:Destroy()

        return nil
    end

    Model.Parent = Workspace
    Model.Name = "DisguisedPlayerBlock_" .. tostring(p11.UserId)

    local Descendants = Model:GetDescendants()

    local function v18(p14) -- line: 155
        -- upvalues: p13 (copy), BasePart (copy), make (copy)
        if p13 and (p14:IsA("BasePart") or p14:IsA("Decal")) then
            p14:SetAttribute("DisguiseTransparency", p14.Transparency)
        end

        if not p14:IsA("BasePart") then
            return
        end

        p14.CanCollide = false
        p14.Anchored = false

        if not p13 then
            return
        end

        p14.Massless = true
        p14.CanTouch = false
        p14.CanQuery = false

        if p14 ~= BasePart then
            make("WeldConstraint", {
                Part0 = BasePart,
                Part1 = p14,
                Parent = p14
            })
        end
    end

    for v19, v20 in Descendants do
        v18(v20, v19 - 1, Descendants)
    end

    CollectionService:AddTag(Model, "DontBlockSwordRaycast")

    if not p13 then
        scaleModel(Model, BLOCK_SIZE / 2.8 * 2)
    end

    local v21 = Maid.new()

    v21:GiveTask(Model)

    local v22 = v17.Size.Y / 2 + v16.HipHeight - BLOCK_SIZE / 2

    Model:PivotTo(v17.CFrame - Vector3.new(0, v22, 0))
    v21:GiveTask((make("WeldConstraint", {
        Part0 = BasePart,
        Part1 = v17,
        Parent = Model
    })))

    local v23 = MapUtil.getOrCreate(p10.disguisedPlayerMap, p11, {
        hiddenPlayerMaid = nil,
        blockMaid = nil,
        heldItemMaid = nil
    })
    local blockMaid = v23.blockMaid

    if blockMaid ~= nil then
        blockMaid:Destroy()
    end

    v23.blockMaid = v21
    v23.blockType = p12

    local v24 = EntityUtil:getEntity(p11)

    if v24 ~= nil then
        v24 = v24:getInstance()
    end

    if v24 and StatusEffectUtil:isActive(v24, StatusEffectType.INVISIBILITY) then
        p10:setTransparencyOfModel(Model, 1)
    end
end

function self.undisguisePlayer(p15, p16) -- line: 216
    -- upvalues: EntityUtil (copy), StatusEffectType (copy), StatusEffectUtil (copy)
    local v25 = p15.disguisedPlayerMap[p16]

    if v25 ~= nil then
        local blockMaid = v25.blockMaid

        if blockMaid ~= nil then
            blockMaid:Destroy()
        end
    end

    p15:unhidePlayer(p16)

    if v25 ~= nil then
        local heldItemMaid = v25.heldItemMaid

        if heldItemMaid ~= nil then
            heldItemMaid:Destroy()
        end
    end

    p15.disguisedPlayerMap[p16] = nil

    local v26 = EntityUtil:getEntity(p16)

    if v26 ~= nil then
        v26 = v26:getInstance()
    end

    if v26 and StatusEffectUtil:isActive(v26, StatusEffectType.INVISIBILITY) then
        p15:setTransparencyOfModel(p16.Character, 1)
    end
end

function self.unhidePlayer(p17, p18) -- line: 247
    local v27 = p17.disguisedPlayerMap[p18]

    if v27 ~= nil then
        local hiddenPlayerMaid = v27.hiddenPlayerMaid

        if hiddenPlayerMaid ~= nil then
            hiddenPlayerMaid:Destroy()
        end
    end
end

function self.hidePlayer(p19, p20, p21) -- line: 259
    -- upvalues: MapUtil (copy), KnitClient (copy), Maid (copy), Players (copy), EntityUtil (copy)
    local v28 = MapUtil.getOrCreate(p19.disguisedPlayerMap, p20, {
        hiddenPlayerMaid = nil,
        blockMaid = nil,
        heldItemMaid = nil
    })
    local hiddenPlayerMaid = v28.hiddenPlayerMaid

    if hiddenPlayerMaid ~= nil then
        hiddenPlayerMaid:Destroy()
    end

    local heldItemMaid = v28.heldItemMaid

    if heldItemMaid ~= nil then
        heldItemMaid:Destroy()
    end

    local Character = p20.Character

    if not Character then
        return nil
    end

    local v29 = EntityUtil:getEntity(p20)

    if not v29 then
        return nil
    end

    if p20.Team ~= Players.LocalPlayer.Team or p20 == Players.LocalPlayer or p21 then
        v29:hideNametag()
    end

    local t5 = {
        transparency = 1
    }

    KnitClient.Controllers.CharacterTransparencyController:getTransparencyModifier(Character):addModifier(t5)

    local function v30(p22, p23) -- line: 288
        if p22:IsA("BasePart") or p22:IsA("Decal") then
            p22.LocalTransparencyModifier = p23
        end
    end

    local Descendants = Character:GetDescendants()

    local function v31(p24) -- line: 296
        if p24:IsA("BasePart") or p24:IsA("Decal") then
            p24.LocalTransparencyModifier = 1
        end
    end

    for v32, v33 in Descendants do
        local _ = v32 - 1

        if v33:IsA("BasePart") or v33:IsA("Decal") then
            v33.LocalTransparencyModifier = 1
        end
    end

    local connection = Character.ChildAdded:Connect(function(p25) -- line: 302
        if p25:IsA("BasePart") or p25:IsA("Decal") then
            p25.LocalTransparencyModifier = 1
        end
    end)
    local v34 = Maid.new()

    v34:GiveTask(function() -- line: 306
        -- upvalues: Character (copy), v29 (copy), t5 (copy), connection (copy), KnitClient (copy)
        connection:Disconnect()

        local Descendants = Character:GetDescendants()

        local function v35(p26) -- line: 309
            if p26:IsA("BasePart") or p26:IsA("Decal") then
                p26.LocalTransparencyModifier = 0
            end
        end

        for v36, v37 in Descendants do
            local _ = v36 - 1

            if v37:IsA("BasePart") or v37:IsA("Decal") then
                v37.LocalTransparencyModifier = 0
            end
        end

        KnitClient.Controllers.CharacterTransparencyController:getTransparencyModifier(Character):removeModifier(t5)
        v29:showNametag()
    end)

    local v38

    if Players.LocalPlayer == p20 then
        KnitClient.Controllers.ViewmodelController:setHeldItem(nil)
        v38 = Maid.new()
        v38:GiveTask(function() -- line: 322
            -- upvalues: KnitClient (copy), Players (copy), EntityUtil (copy)
            local v39 = EntityUtil:getEntity(Players.LocalPlayer)

            if v39 ~= nil then
                v39 = v39:getHandItemInstanceFromCharacter()
            end

            local ViewmodelController = KnitClient.Controllers.ViewmodelController

            if v39 ~= nil then
                v39 = v39:Clone()
            end

            ViewmodelController:setHeldItem(v39)
        end)
    end

    v28.hiddenPlayerMaid = v34
    v28.heldItemMaid = v38
end

function self.getDisguisedPlayer(p27, p28) -- line: 339
    return p27.disguisedPlayerMap[p28]
end

function self.getDisguisedPlayers(p29) -- line: 344
    -- upvalues: v1 (copy)
    return v1.keys(p29.disguisedPlayerMap)
end

function self.setTransparencyOfModel(_, p31, p32) -- line: 347
    for _, descendant in p31:GetDescendants() do
        if (descendant:IsA("BasePart") or descendant:IsA("Decal") or descendant:IsA("Texture")) and descendant.Name ~= "HumanoidRootPart" then
            local DisguiseTransparency = p32

            if p32 == 0 then
                DisguiseTransparency = descendant:GetAttribute("DisguiseTransparency")

                if DisguiseTransparency == nil then
                    DisguiseTransparency = 0
                end
            end

            descendant.Transparency = DisguiseTransparency
        end
    end
end

KnitClient.CreateController(self.new())

return nil
